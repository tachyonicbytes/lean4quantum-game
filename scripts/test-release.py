"""Synthetic release fixtures; these are not Linux build or browser evidence."""
import contextlib
import copy
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
import stat
import tempfile
import unittest
from unittest.mock import patch
import warnings
from zipfile import ZipFile, ZipInfo

from release_config import ROOT, WORLDS, EDGES, PINS, BASE_CONTROLS, dependency_git_config


def load(name):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(name + '.py'))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


checks = load('check-release')
trimming = load('trim-editor-indices')
packaging = load('package-game')


def fixture():
    files = {name: b'synthetic fixture' for name in ('Game.lean', 'lakefile.lean',
        'LICENSE', 'CREDITS.md', 'README.md', '.i18n/config.json', '.lake/gamedata/inventory.json',
        '.lake/build/lib/lean/Game.olean', '.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean')}
    files['lean-toolchain'] = b'leanprover/lean4:v4.36.0\n'
    files['lake-manifest.json'] = (ROOT / 'game/lake-manifest.json').read_bytes()
    files['.lake/gamedata/game.json'] = json.dumps(dict(worldSize=WORLDS,
        worlds=dict(nodes={world: {} for world in WORLDS}, edges=EDGES))).encode()
    files['.lake/build/lib/lean/Game.ilean'] = b''
    for name in PINS:
        files[f'.lake/packages/{name}/LICENSE'] = b'Synthetic dependency license fixture'
        prefix = f'.lake/packages/{name}/.git'
        files[f'{prefix}/HEAD'] = (PINS[name][1] + '\n').encode()
        files[f'{prefix}/config'] = dependency_git_config(name).encode()
        files[f'{prefix}/refs/'] = b''
        files[f'{prefix}/objects/00/' + '0' * 38] = b'Synthetic Git object fixture'
    results = []
    for world, count in WORLDS.items():
        for level in range(1, count + 1):
            module = f'Game.Levels.{world}.L{level:02}'
            files[f'.lake/gamedata/level__{world}__{level}.json'] = json.dumps(dict(module=module)).encode()
            files[module.replace('.', '/') + '.lean'] = b'Synthetic Lean source fixture'
            files['.lake/build/lib/lean/' + module.replace('.', '/') + '.olean'] = b'Synthetic compiled fixture'
            results.append(dict(world=world, level=level, completed=True, diagnostics=[]))
    hashes = {name: hashlib.sha256(value).hexdigest() for name, value in files.items()
              if name.startswith('Game/') and name.endswith('.lean') or name in
              {'Game.lean', 'lakefile.lean', 'lean-toolchain', 'lake-manifest.json', '.i18n/config.json'}}
    report = dict(complete=True, difficulty=2, inventory=[], engine_tag='v4.36.0',
                  toolchain='leanprover/lean4:v4.36.0', source_sha256=hashes, results=results,
                  controls=[dict(world=w, name=n, passed=True) for w, n in sorted(BASE_CONTROLS)])
    files['release-validation.json'] = json.dumps(report).encode()
    return files


def edit_json(files, name, mutate):
    data = json.loads(files[name])
    mutate(data)
    files[name] = json.dumps(data).encode()


def package_fixture(project):
    game = project / 'game'
    for name, value in fixture().items():
        destination = (project / 'docs/release-runtime-validation.json' if name == 'release-validation.json'
                       else project / name if name in {'LICENSE', 'CREDITS.md'} else game / name)
        destination.parent.mkdir(parents=True, exist_ok=True)
        if name.endswith('/'):
            destination.mkdir(exist_ok=True)
        else:
            destination.write_bytes(value)
    return game


class ReleaseChecks(unittest.TestCase):
    def run_archive(self, files, extra=None):
        with tempfile.TemporaryDirectory() as directory:
            archive = Path(directory) / 'game.zip'
            with ZipFile(archive, 'w') as stream:
                for name, value in files.items():
                    stream.writestr(name, value)
                if extra:
                    with warnings.catch_warnings():
                        warnings.simplefilter('ignore', UserWarning)
                        stream.writestr(*extra)
            with contextlib.redirect_stdout(io.StringIO()):
                checks.validate(archive)

    def test_complete_layout(self):
        self.run_archive(fixture())

    def test_missing_licenses(self):
        for name in ['LICENSE', *[f'.lake/packages/{p}/LICENSE' for p in PINS]]:
            with self.subTest(name=name):
                files = fixture()
                del files[name]
                with self.assertRaisesRegex(ValueError, 'Missing or empty'):
                    self.run_archive(files)

    def test_missing_runtime_or_source(self):
        for name in ('.lake/packages/GameServer/.lake/build/lib/lean/GameServer.olean',
                     'Game/Levels/Entanglement/L08.lean', '.lake/build/lib/lean/Game.olean'):
            with self.subTest(name=name):
                files = fixture()
                del files[name]
                with self.assertRaisesRegex(ValueError, 'Missing or empty'):
                    self.run_archive(files)

    def test_wrong_revision(self):
        files = fixture()
        edit_json(files, 'lake-manifest.json', lambda d: d['packages'][0].update(rev='0' * 40))
        with self.assertRaisesRegex(ValueError, 'Wrong GameServer'):
            self.run_archive(files)

    def test_path_manifest(self):
        files = fixture()
        edit_json(files, 'lake-manifest.json', lambda d: d['packages'][0].update(type='path', dir='/tmp/offline'))
        with self.assertRaisesRegex(ValueError, 'temporary path manifests'):
            self.run_archive(files)

    def test_unexpected_dependency(self):
        files = fixture()
        edit_json(files, 'lake-manifest.json', lambda d: d['packages'].append(dict(name='mathlib', type='git')))
        with self.assertRaisesRegex(ValueError, 'Mathlib-free'):
            self.run_archive(files)

    def test_exact_world_counts(self):
        files = fixture()
        edit_json(files, '.lake/gamedata/game.json', lambda d: d['worldSize'].update(Amplitudes=11))
        with self.assertRaisesRegex(ValueError, 'world/level counts'):
            self.run_archive(files)

    def test_extra_missing_or_duplicate_edges(self):
        for edges in (EDGES + [('BB84', 'Entanglement')], EDGES[:-1], EDGES + [EDGES[0]]):
            files = fixture()
            edit_json(files, '.lake/gamedata/game.json', lambda d: d['worlds'].update(edges=edges))
            with self.assertRaisesRegex(ValueError, 'world edges'):
                self.run_archive(files)

    def test_untrimmed_index(self):
        files = fixture()
        files['.lake/build/lib/lean/Game.ilean'] = b'editor data'
        with self.assertRaisesRegex(ValueError, 'empty .ilean'):
            self.run_archive(files)

    def test_unsafe_paths(self):
        for name in ('../escape', '/absolute', 'Game/../escape', 'C:/absolute', 'Game\\escape', './Game/extra'):
            files = fixture()
            files[name] = b'unsafe'
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'Unsafe path'):
                self.run_archive(files)

    def test_nested_local_content(self):
        for name in ('vendor/engine/file', '.git/config', '.lake/packages/batteries/.git/hooks/pre-commit',
                     '.lake/cache/data', 'Game/__pycache__/x.pyc'):
            files = fixture()
            files[name] = b'local'
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, 'Local development'):
                self.run_archive(files)

    def test_duplicate_entries(self):
        with self.assertRaisesRegex(ValueError, 'Duplicate ZIP'):
            self.run_archive(fixture(), ('Game.lean', b'duplicate'))

    def test_symlink_entry(self):
        entry = ZipInfo('Game/link')
        entry.create_system = 3
        entry.external_attr = (stat.S_IFLNK | 0o777) << 16
        with self.assertRaisesRegex(ValueError, 'Symlink'):
            self.run_archive(fixture(), (entry, b'../target'))

    def test_wrong_dependency_head(self):
        files = fixture()
        files['.lake/packages/GameServer/.git/HEAD'] = b'0' * 40
        with self.assertRaisesRegex(ValueError, 'Wrong GameServer Git HEAD'):
            self.run_archive(files)

    def test_unsafe_git_config(self):
        files = fixture()
        files['.lake/packages/GameServer/.git/config'] += b'[credential] helper = local-script'
        with self.assertRaisesRegex(ValueError, 'Unsafe GameServer Git configuration'):
            self.run_archive(files)

    def test_git_alternates_rejected(self):
        files = fixture()
        files['.lake/packages/GameServer/.git/objects/info/alternates'] = b'/private/local-cache'
        with self.assertRaisesRegex(ValueError, 'Local development'):
            self.run_archive(files)

    def test_incomplete_replay(self):
        for mutate in (lambda d: d.update(complete=False), lambda d: d['results'].pop(),
                       lambda d: d.update(controls=[])):
            files = fixture()
            edit_json(files, 'release-validation.json', mutate)
            with self.assertRaises(ValueError):
                self.run_archive(files)

    def test_stale_replay(self):
        files = fixture()
        files['Game/Levels/BB84/L11.lean'] += b' changed'
        with self.assertRaisesRegex(ValueError, 'Stale replay source'):
            self.run_archive(files)

    def test_trim_preserves_shared_readonly_cache(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            cache = root / 'cached-index'
            cache.write_bytes(b'original shared cache')
            game = root / 'game'
            game.mkdir()
            index = game / 'Example.ilean'
            os.link(cache, index)
            cache.chmod(0o444)
            before = cache.stat()
            with contextlib.redirect_stdout(io.StringIO()):
                trimming.trim(game)
            self.assertEqual(cache.read_bytes(), b'original shared cache')
            self.assertEqual(index.read_bytes(), b'')
            self.assertFalse(index.samefile(cache))
            self.assertEqual(index.stat().st_mtime_ns, before.st_mtime_ns)
            self.assertEqual(stat.S_IMODE(index.stat().st_mode), 0o444)

    def test_trim_rejects_symlink(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = root / 'cache'
            target.write_bytes(b'cached')
            (root / 'Example.ilean').symlink_to(target)
            with self.assertRaisesRegex(ValueError, 'symlink'):
                trimming.trim(root)
            self.assertEqual(target.read_bytes(), b'cached')

    def test_linux_guard(self):
        with patch.object(packaging.sys, 'platform', 'darwin'):
            with self.assertRaisesRegex(ValueError, 'require Linux'):
                packaging.package(Path('/tmp/not-a-release.zip'))

    def test_explicit_packaging_inputs(self):
        with tempfile.TemporaryDirectory() as directory:
            project = Path(directory)
            game = package_fixture(project)
            for name in ('vendor/private', 'Superposition.lean', 'GIntRing.lean', 'sofi.sh',
                         '.lake/packages/batteries/.git/hooks/pre-commit', '.lake/cache/local'):
                path = game / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b'local-only')
            docs = game / '.lake/packages/batteries/docs'
            docs.mkdir()
            (docs / 'README.md').symlink_to('../README.md')
            archive = project / 'release.zip'
            with contextlib.redirect_stdout(io.StringIO()):
                packaging.write_archive(game, project, archive)
            with ZipFile(archive) as release:
                self.assertNotIn('.lake/packages/batteries/docs/README.md', release.namelist())
                self.assertNotIn('Superposition.lean', release.namelist())
                self.assertIn('LICENSE', release.namelist())
                self.assertIn('release-validation.json', release.namelist())
                self.assertIn('.lake/packages/GameServer/.git/HEAD', release.namelist())
                self.assertNotIn('.lake/packages/batteries/.git/hooks/pre-commit', release.namelist())

    def test_packaging_omits_commit_graph_caches(self):
        with tempfile.TemporaryDirectory() as directory:
            project = Path(directory)
            game = package_fixture(project)
            prefix = '.lake/packages/importGraph/.git/objects/info/'
            caches = [prefix + 'commit-graph', prefix + 'commit-graphs/commit-graph-chain',
                      prefix + 'commit-graphs/graph-cb52b9d4e3a0112f78a3b05b392f9d3694e3ad01.graph']
            for name in caches:
                path = game / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b'optional Git commit graph cache')
            archive = project / 'release.zip'
            with contextlib.redirect_stdout(io.StringIO()):
                packaging.write_archive(game, project, archive)
            with ZipFile(archive) as release:
                self.assertTrue(set(caches).isdisjoint(release.namelist()))
                self.assertIn('.lake/packages/importGraph/.git/objects/00/' + '0' * 38,
                              release.namelist())

    def test_packaging_still_rejects_git_alternates(self):
        with tempfile.TemporaryDirectory() as directory:
            project = Path(directory)
            game = package_fixture(project)
            path = game / '.lake/packages/importGraph/.git/objects/info/alternates'
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('/private/local-cache')
            with self.assertRaisesRegex(ValueError, 'Unexpected Git revision data'):
                packaging.write_archive(game, project, project / 'release.zip')


if __name__ == '__main__':
    unittest.main()
