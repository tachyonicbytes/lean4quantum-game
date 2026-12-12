"""Validate the hosting archive without extracting it."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import stat
from zipfile import BadZipFile, ZipFile

from release_config import TOOLCHAIN, WORLDS, PINS, BASE_CONTROLS, check_layout, check_manifest, require, allowed_dependency_git, dependency_git_config

FORBIDDEN = {'vendor', '.git', '.github', '.vscode', '.docker', 'node_modules',
             '__pycache__', '.cache', 'cache'}
ROOT_ENTRIES = {'Game', 'Game.lean', 'lakefile.lean', 'lake-manifest.json', 'lean-toolchain',
                'README.md', 'LICENSE', 'CREDITS.md', 'release-validation.json', '.lake', '.i18n', 'images'}


def validate(archive):
    with ZipFile(archive) as release:
        names = release.namelist()
        require(len(names) == len(set(names)), 'Duplicate ZIP entries')
        for entry in release.infolist():
            path = PurePosixPath(entry.filename)
            require(path.parts and not path.is_absolute() and '..' not in path.parts
                    and '\\' not in entry.filename and not re.match(r'^[A-Za-z]:', entry.filename)
                    and path.as_posix() == entry.filename.rstrip('/'), f'Unsafe path: {entry.filename}')
            require(path.parts[0] in ROOT_ENTRIES and not (FORBIDDEN - ({'.git'} if allowed_dependency_git(path, entry.is_dir()) else set())).intersection(path.parts)
                    and path.name != '.DS_Store' and not path.name.endswith('.lock'),
                    f'Local development content in archive: {entry.filename}')
            require(not stat.S_ISLNK(entry.external_attr >> 16), f'Symlink in archive: {entry.filename}')
        files = {entry.filename: entry for entry in release.infolist() if not entry.is_dir()}

        def needed(name):
            require(name in files and files[name].file_size > 0, f'Missing or empty {name}')

        for name in ('lean-toolchain', 'lakefile.lean', 'lake-manifest.json', 'Game.lean',
                     'LICENSE', 'CREDITS.md', 'release-validation.json', '.i18n/config.json',
                     '.lake/gamedata/game.json', '.lake/gamedata/inventory.json',
                     '.lake/build/lib/lean/Game.olean',
                     '.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean'):
            needed(name)
        require(release.read('lean-toolchain').decode().strip() == TOOLCHAIN, 'Wrong Lean toolchain')
        check_manifest(json.loads(release.read('lake-manifest.json')))
        for name in PINS:
            needed(f'.lake/packages/{name}/LICENSE')
            prefix = f'.lake/packages/{name}/.git'
            needed(f'{prefix}/HEAD')
            needed(f'{prefix}/config')
            require(release.read(f'{prefix}/HEAD').decode().strip() == PINS[name][1], f'Wrong {name} Git HEAD')
            require(release.read(f'{prefix}/config').decode() == dependency_git_config(name), f'Unsafe {name} Git configuration')
            require(f'{prefix}/refs/' in names and any(n.startswith(f'{prefix}/objects/') for n in files),
                    f'Missing {name} revision data')
        check_layout(json.loads(release.read('.lake/gamedata/game.json')))
        expected = {f'.lake/gamedata/level__{world}__{level}.json'
                    for world, count in WORLDS.items() for level in range(1, count + 1)}
        actual = {name for name in files if name.startswith('.lake/gamedata/level__')}
        require(actual == expected, 'Unexpected level metadata files')
        for name in sorted(expected):
            needed(name)
            info = json.loads(release.read(name))
            module = info['module']
            require(re.fullmatch(r'Game\.Levels\.[A-Za-z0-9_]+\.[A-Za-z0-9_]+', module), 'Unsafe level module')
            module = module.replace('.', '/')
            needed(f'{module}.lean')
            needed(f'.lake/build/lib/lean/{module}.olean')
        indices = [entry for name, entry in files.items() if name.endswith('.ilean')]
        require(indices and all(entry.file_size == 0 for entry in indices), 'Expected empty .ilean placeholders')
        report = json.loads(release.read('release-validation.json'))
        require(report.get('complete') is True and report.get('difficulty') == 2
                and report.get('inventory') == [] and report.get('engine_tag') == 'v4.36.0'
                and report.get('toolchain') == TOOLCHAIN, 'Missing successful strict proof replay')
        results = report.get('results', [])
        expected_levels = {(world, level) for world, count in WORLDS.items() for level in range(1, count + 1)}
        require(len(results) == 74 and {(r['world'], r['level']) for r in results} == expected_levels
                and all(r['completed'] and r['diagnostics'] == [] for r in results), 'Incomplete proof replay')
        controls = report.get('controls', [])
        require(BASE_CONTROLS <= {(c['world'], c['name']) for c in controls}
                and all(c['passed'] for c in controls), 'Missing or failed replay controls')
        hashes = report.get('source_sha256', {})
        source_files = {name for name in files if (name.startswith('Game/') and name.endswith('.lean'))
                        or name in {'Game.lean', 'lakefile.lean', 'lean-toolchain', 'lake-manifest.json', '.i18n/config.json'}}
        require(set(hashes) == source_files, 'Replay source inventory differs from archive')
        for name, digest in hashes.items():
            require(hashlib.sha256(release.read(name)).hexdigest() == digest, f'Stale replay source: {name}')
        require(release.testzip() is None, 'Corrupt ZIP payload')
    print('Import ZIP valid: exact 74-level graph, pinned Git dependencies, licenses, compiled runtime and source-matched replay.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive', type=Path)
    args = parser.parse_args()
    try:
        validate(args.archive)
    except (ValueError, KeyError, BadZipFile) as error:
        parser.exit(1, f'Release validation failed: {error}\n')
