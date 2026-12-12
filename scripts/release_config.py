"""Pinned course layout and release dependencies."""
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GAME = ROOT / 'game'
TOOLCHAIN = 'leanprover/lean4:v4.36.0'
WORLDS = {'Amplitudes': 10, 'Superposition': 16, 'Interferometer': 16,
          'Measurement': 13, 'BB84': 11, 'Entanglement': 8}
EDGES = [('Amplitudes', 'Superposition'), ('Superposition', 'Interferometer'),
         ('Interferometer', 'Measurement'), ('Measurement', 'BB84'),
         ('Measurement', 'Entanglement')]
PINS = {
    'GameServer': ('https://github.com/hhu-adam/GameServer.git', '5a20d428de380aa233285ef465df3b37d909fd05'),
    'importGraph': ('https://github.com/leanprover-community/import-graph', '8370c640afcd1cc3fb1cb9bf1560cc66eafee5e0'),
    'i18n': ('https://github.com/hhu-adam/lean-i18n', 'b932dae1f0872da19f53594ddb922fead0d7b793'),
    'batteries': ('https://github.com/leanprover-community/batteries', 'b4b25a3886a16daacaf6615c2eea7170a6e8f458'),
    'Cli': ('https://github.com/leanprover/lean4-cli', '50810f72af7618bee62fe9800dc26e806c188703'),
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def check_layout(metadata):
    require(metadata.get('worldSize') == WORLDS, 'Unexpected world/level counts')
    graph = metadata.get('worlds', {})
    require(set(graph.get('nodes', {})) == set(WORLDS), 'Unexpected world nodes')
    edges = [tuple(edge) for edge in graph.get('edges', [])]
    require(len(edges) == len(EDGES) and set(edges) == set(EDGES), 'Unexpected world edges')


def check_manifest(manifest):
    require(manifest.get('version') == '1.3.0' and manifest.get('name') == 'Game',
            'Expected the Lake-generated Game manifest')
    require(manifest.get('packagesDir') == '.lake/packages' and manifest.get('lakeDir') == '.lake',
            'Unexpected manifest package paths')
    packages = manifest.get('packages', [])
    require(packages and all(p.get('type') == 'git' and 'dir' not in p for p in packages),
            'Release requires Git dependencies; temporary path manifests cannot be published')
    indexed = {p['name']: p for p in packages}
    require(len(packages) == len(PINS) and set(indexed) == set(PINS),
            'Unexpected dependencies; the release must remain Mathlib-free')
    for name, (url, revision) in PINS.items():
        package = indexed[name]
        require(package.get('url') == url and package.get('rev') == revision,
                f'Wrong {name} revision or source')
        require(package.get('inputRev') == 'v4.36.0' and package.get('subDir') is None
                and package.get('manifestFile') == 'lake-manifest.json'
                and package.get('configFile') in {'lakefile.lean', 'lakefile.toml'},
                f'Unexpected {name} configuration')


def source_hashes(game=GAME):
    paths = [game / name for name in ('Game.lean', 'lakefile.lean', 'lean-toolchain',
                                      'lake-manifest.json', '.i18n/config.json')]
    paths += sorted((game / 'Game').rglob('*.lean'))
    return {path.relative_to(game).as_posix(): hashlib.sha256(path.read_bytes()).hexdigest()
            for path in paths}

BASE_CONTROLS = {(world, control) for world in WORLDS
                 for control in ('initial_visible_hint', 'invalid_proof', 'current_theorem')}
BASE_CONTROLS |= {('Amplitudes', 'locked_tactic'), ('Measurement', 'intermediate_hint'),
                  ('BB84', 'disabled_decide_8'), ('BB84', 'disabled_decide_9'),
                  ('Entanglement', 'hidden_hint'), ('Entanglement', 'earlier_world_theorem')}

BASE_CONTROLS |= {(world, f'previous_theorem_unlocked_{level}') for world, count in WORLDS.items()
                  for level in range(2, count + 1)}


def dependency_git_config(name):
    url = PINS[name][0]
    return ('[core]\n\trepositoryformatversion = 0\n\tbare = false\n\tfilemode = true\n'
            '\tlogallrefupdates = false\n[remote "origin"]\n\turl = ' + url +
            '\n\tfetch = +refs/heads/*:refs/remotes/origin/*\n')


def allowed_dependency_git(path, is_directory=False):
    import re
    parts = path.parts
    if len(parts) < 5 or parts[:2] != ('.lake', 'packages') or parts[2] not in PINS or parts[3] != '.git':
        return False
    suffix = '/'.join(parts[4:])
    if is_directory:
        return suffix in {'refs', 'objects', 'objects/pack'} or bool(re.fullmatch(r'objects/[0-9a-f]{2}', suffix))
    return suffix in {'HEAD', 'config', 'index', 'shallow'} or bool(re.fullmatch(
        r'objects/(?:[0-9a-f]{2}/[0-9a-f]{38}|pack/pack-[0-9a-f]{40}\.(?:pack|idx|rev|promisor))', suffix))
