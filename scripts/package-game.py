"""Build a Linux hosting archive and check its extracted freshness."""
import argparse
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
from zipfile import ZIP_DEFLATED, ZipFile

from release_config import ROOT, GAME, check_manifest, require, source_hashes, PINS, dependency_git_config, allowed_dependency_git


def load(name):
    spec = importlib.util.spec_from_file_location(name, Path(__file__).with_name(name + '.py'))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


checks = load('check-release')
trim = load('trim-editor-indices')


def write_archive(game, project, destination):
    check_manifest(json.loads((game / 'lake-manifest.json').read_text()))
    extras = {'LICENSE': project / 'LICENSE', 'CREDITS.md': project / 'CREDITS.md',
              'release-validation.json': project / 'docs/release-runtime-validation.json'}
    for name, file in extras.items():
        require(file.is_file() and not file.is_symlink(), f'Missing package input: {name}')
    destination.parent.mkdir(parents=True, exist_ok=True)
    temporary = destination.with_suffix('.partial.zip')
    try:
        with ZipFile(temporary, 'w', compression=ZIP_DEFLATED, compresslevel=6) as archive:
            for entry in ['Game', 'Game.lean', 'lakefile.lean', 'lake-manifest.json',
                          'lean-toolchain', 'README.md', '.lake', '.i18n'] + (['images'] if (game / 'images').is_dir() else []):
                base = game / entry
                require(base.exists() and not base.is_symlink(), f'Missing or symlinked input: {entry}')
                candidates = [base] if base.is_file() else []
                if base.is_dir():
                    for directory, folders, files in os.walk(base):
                        folders[:] = sorted(f for f in folders if f not in checks.FORBIDDEN)
                        candidates.extend(Path(directory) / name for name in sorted(folders + files))
                for file in candidates:
                    relative = file.relative_to(game).as_posix()
                    if checks.FORBIDDEN.intersection(file.relative_to(game).parts) or file.name in {'.DS_Store', '.gitignore'} or file.name.endswith('.lock'):
                        continue
                    # The pinned Batteries docs link is not a runtime input.
                    if relative == '.lake/packages/batteries/docs/README.md' and file.is_symlink() and os.readlink(file) == '../README.md':
                        continue
                    require(not file.is_symlink(), f'Symlink in package input: {relative}')
                    if file.is_file():
                        archive.write(file, relative)
            for name, (_, revision) in PINS.items():
                package = game / '.lake/packages' / name
                actual = subprocess.check_output(['git', '-C', str(package), 'rev-parse', 'HEAD'], text=True).strip()
                require(actual == revision, f'Wrong {name} checkout')
                git = package / '.git'
                require(git.is_dir() and not git.is_symlink(), f'Unexpected {name} Git directory')
                prefix = f'.lake/packages/{name}/.git'
                archive.writestr(f'{prefix}/HEAD', revision + '\n')
                archive.writestr(f'{prefix}/config', dependency_git_config(name))
                archive.writestr(f'{prefix}/refs/', b'')
                paths = list((git / 'objects').rglob('*'))
                paths += [git / file for file in ('index', 'shallow') if (git / file).exists()]
                for file in paths:
                    require(not file.is_symlink(), f'Symlink in dependency revision data: {file}')
                    if file.is_file():
                        # Commit graphs are optional Git acceleration caches, not objects.
                        if file == git / 'objects/info/commit-graph' or git / 'objects/info/commit-graphs' in file.parents:
                            continue
                        relative = file.relative_to(game)
                        require(allowed_dependency_git(relative), f'Unexpected Git revision data: {relative}')
                        archive.write(file, relative.as_posix())
            for name, file in extras.items():
                archive.write(file, name)
        checks.validate(temporary)
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)


def freshness(game):
    for target in ([], ['GameServer']):
        subprocess.run(['lake', 'build', '--no-build', *target], cwd=game, check=True)


def package(destination):
    require(sys.platform == 'linux', 'Hosting archives require Linux; use the GitHub workflow')
    require((ROOT / 'LICENSE').is_file(), 'Choose and add LICENSE before packaging')
    report = json.loads((ROOT / 'docs/release-runtime-validation.json').read_text())
    require(report.get('complete') is True and report.get('source_sha256') == source_hashes(),
            'Run the full strict proof replay against the current sources before packaging')
    trim.trim(GAME / '.lake')
    freshness(GAME)
    candidate = destination.with_suffix('.checked.zip')
    try:
        write_archive(GAME, ROOT, candidate)
        with tempfile.TemporaryDirectory(prefix='quantum-import-') as directory:
            with ZipFile(candidate) as archive:
                archive.extractall(directory)  # validate() rejected unsafe paths and symlinks.
            freshness(Path(directory))
        candidate.replace(destination)
    finally:
        candidate.unlink(missing_ok=True)
    print(f'Created and checked Linux hosting archive: {destination}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=ROOT / 'dist/game.zip')
    args = parser.parse_args()
    try:
        package(args.output.resolve())
    except (ValueError, FileNotFoundError) as error:
        parser.exit(1, f'Cannot package release: {error}\n')
