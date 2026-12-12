"""Replay reference proofs and inventory controls; save source-matched runtime evidence."""
import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import platform
import re
import subprocess
import textwrap
from urllib.request import Request, urlopen

from release_config import ROOT, GAME, WORLDS, TOOLCHAIN, source_hashes

spec = importlib.util.spec_from_file_location('check_game', Path(__file__).with_name('check-game.py'))
course = importlib.util.module_from_spec(spec)
spec.loader.exec_module(course)


def reference_proof(source):
    text = source.read_text()
    start = re.search(r'^Statement\b', text, re.M).start()
    body = text[start:].split(':= by\n', 1)[1].split('\nConclusion ', 1)[0]
    # Hint strings may span lines and contain escaped quotes. Remove only those
    # author annotations, keeping the exact tactic indentation and any bullet.
    pattern = re.compile(r'(?m)^([ \t]*(?:·[ \t]*)?)Hint(?:\s*\([^"\n]*\))?\s*"')
    while match := pattern.search(body):
        end = match.end()
        while end < len(body):
            if body[end] == '\\':
                end += 2
            elif body[end] == '"':
                end += 1
                break
            else:
                end += 1
        prefix = match.group(1).rstrip()
        body = body[:match.start()] + (prefix if '·' in prefix else '') + body[end:]
    return textwrap.dedent(body).strip('\n')


def errors(result):
    return [d['message'] for step in result['steps'] for d in step['diagnostics'] if d['severity'] == 1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--server', default='http://127.0.0.1:8000')
    parser.add_argument('--game', default='local/game')
    parser.add_argument('--world', choices=WORLDS, action='append')
    parser.add_argument('--stdio', action='store_true')
    parser.add_argument('--report', type=Path, default=ROOT / 'docs/release-runtime-validation.json')
    args = parser.parse_args()
    stamp = lambda: datetime.now(timezone.utc).isoformat()
    report = dict(started_at=stamp(), complete=False, mode='stdio' if args.stdio else 'HTTP',
                  platform=platform.platform(), toolchain=TOOLCHAIN,
                  node_version=subprocess.check_output(['node', '--version'], text=True).strip(),
                  engine_tag=subprocess.check_output(['git', '-C', str(ROOT / 'vendor/leangame'),
                                                      'describe', '--tags', '--exact-match', 'HEAD'], text=True).strip(),
                  difficulty=2, inventory=[], source_sha256=source_hashes(), results=[], controls=[])
    transport = None

    def control(world, name, passed, result=None):
        evidence = dict(world=world, name=name, passed=bool(passed))
        if result is not None:
            evidence['errors'] = [message[:2000] for message in errors(result)]
        report['controls'].append(evidence)
        assert passed, evidence

    def request(url, data=None, method=None):
        if transport:
            transport.stdin.write(json.dumps(dict(url=url, data=data, method=method)) + '\n')
            transport.stdin.flush()
            response = transport.stdout.readline()
            if not response:
                raise RuntimeError('Smoke transport exited unexpectedly')
            response = json.loads(response)
            if 'error' in response:
                raise RuntimeError(response['error'])
            return response['value']
        body = None if data is None else json.dumps(data).encode()
        req = Request(args.server.rstrip('/') + url, data=body, method=method,
                      headers={'Content-Type': 'application/json'})
        with urlopen(req, timeout=120) as response:
            raw = response.read()
            return json.loads(raw) if raw else None

    try:
        course.validate()
        if args.stdio:
            transport = subprocess.Popen(
                ['node', '--import', 'tsx', str(ROOT / 'scripts/smoke-transport.mjs')],
                cwd=ROOT / 'vendor/leangame', env={**os.environ, 'NODE_ENV': 'development'},
                stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
        for world in (args.world or WORLDS):
            instance = request(f'/api/lean/start/{args.game}', {}, 'POST')['id']

            def check(number, tactics):
                return request(f'/api/lean/instances/{instance}/check',
                               dict(world=world, level=number, difficulty=2, inventory=[], tactics=tactics))

            try:
                initial = check(1, [])
                control(world, 'initial_visible_hint', not initial['completed'] and any(
                    not hint['hidden'] for hint in initial['steps'][0]['goals'][0]['hints']))
                invalid = check(1, ['exact True.intro'])
                control(world, 'invalid_proof', not invalid['completedWithWarnings'] and errors(invalid), invalid)
                first = request(f'/api/data/{args.game}/level/{world}/1')
                shortcut = check(1, [f'exact {first["statementName"]}'])
                control(world, 'current_theorem', not shortcut['completedWithWarnings'] and errors(shortcut), shortcut)
                if world == 'Amplitudes':
                    locked = check(1, ['grind'])
                    control(world, 'locked_tactic', any('not unlocked' in message.lower() for message in errors(locked)), locked)
                if world == 'Measurement':
                    intermediate = check(1, ['constructor', 'rfl'])
                    control(world, 'intermediate_hint', intermediate['steps'][-1]['goals'][0]['hints'])
                if world == 'BB84':
                    for number in (8, 9):
                        shortcut = check(number, ['cases basis <;> cases bit <;> decide'])
                        control(world, f'disabled_decide_{number}', not shortcut['completed'] and any(
                            "'decide' is disabled" in message for message in errors(shortcut)), shortcut)
                if world == 'Entanglement':
                    hidden = initial['steps'][0]['goals'][0]['hints']
                    control(world, 'hidden_hint', any(h['hidden'] for h in hidden) and any(not h['hidden'] for h in hidden))
                    reused = check(2, ['exact afterRecord_state'])
                    control(world, 'earlier_world_theorem', reused['completed'], reused)
                for number in range(1, WORLDS[world] + 1):
                    info = request(f'/api/data/{args.game}/level/{world}/{number}')
                    if number > 1:
                        prev = request(f'/api/data/{args.game}/level/{world}/{number-1}')
                        earned = next(t for t in info['theorems'] if t['name'] == prev['statementName'])
                        control(world, f'previous_theorem_unlocked_{number}', earned['proven'] and not earned['locked'])
                    source = GAME.joinpath(*info['module'].split('.')).with_suffix('.lean')
                    proof = reference_proof(source)
                    result = check(number, [proof])
                    diagnostics = [d for step in result['steps'] for d in step['diagnostics'] if d['severity'] <= 2]
                    report['results'].append(dict(world=world, level=number, statement=info['statementName'],
                        completed=result['completed'], diagnostics=diagnostics,
                        reference_proof_sha256=hashlib.sha256(proof.encode()).hexdigest()))
                    assert result['completed'] and not diagnostics and not result['steps'][-1]['goals'], (world, number, result)
                    print(f'{world} {number}: accepted with strict inventory checks.', flush=True)
            finally:
                request(f'/api/lean/instances/{instance}', method='DELETE')
        report['complete'] = len(report['results']) == sum(WORLDS.values())
    finally:
        if transport:
            transport.stdin.close()
            try:
                transport.wait(timeout=10)
            except subprocess.TimeoutExpired:
                transport.terminate()
                transport.wait(timeout=5)
        report['finished_at'] = stamp()
        report['source_unchanged'] = report['source_sha256'] == source_hashes()
        report['complete'] = report['complete'] and report['source_unchanged']
        args.report.parent.mkdir(parents=True, exist_ok=True)
        temporary = args.report.with_suffix('.tmp')
        temporary.write_text(json.dumps(report, indent=2) + '\n')
        temporary.replace(args.report)
        print(f'Runtime evidence saved to {args.report}', flush=True)
    assert report['source_unchanged'], 'Sources changed during proof replay'


if __name__ == '__main__':
    main()
