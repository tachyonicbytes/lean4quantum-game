"""Validate the combined course and its generated importer data."""
import json
import re
from pathlib import Path

from release_config import ROOT, GAME, WORLDS, EDGES, check_layout, check_manifest


def validate():
    data = GAME / '.lake/gamedata'
    game = json.loads((data / 'game.json').read_text())
    check_layout(game)
    check_manifest(json.loads((GAME / 'lake-manifest.json').read_text()))
    inventory = json.loads((data / 'inventory.json').read_text())
    assert inventory, 'Missing inventory'
    assert (GAME / '.i18n/config.json').is_file(), 'Missing translation configuration'
    for world, count in WORLDS.items():
        sources = sorted((GAME / 'Game/Levels' / world).glob('*.lean'))
        assert len(sources) == count, (world, len(sources))
        for number in range(1, count + 1):
            info = json.loads((data / f'level__{world}__{number}.json').read_text())
            assert info['statementName'] != '[anonymous]', (world, number)
            source = GAME.joinpath(*info['module'].split('.')).with_suffix('.lean')
            assert source.is_file(), source
            assert re.search(rf'^Level {number}$', source.read_text(), re.M), source
            for theorem in info['theorems']:
                if theorem['name'] == info['statementName']:
                    assert theorem['locked'] and not theorem['proven'], theorem
    # The answer-free support layer must never import solved exercise modules.
    for source in (GAME / 'Game/Support').glob('*.lean'):
        imports = re.findall(r'^import (\S+)', source.read_text(), re.M)
        assert all(not name.startswith('Game.Levels') for name in imports), source
    for source in (GAME / 'Game').rglob('*.lean'):
        text = source.read_text()
        assert not re.search(r'^\s*(?:sorry|admit|axiom)\b', text, re.M), source
        assert not re.search(r'^import (?:Mathlib|QuantumInfo|QuantumGame|BB84Protocol)\b', text, re.M), source
    print(f'Game data valid: {len(WORLDS)} connected worlds, {sum(WORLDS.values())} named levels, no Mathlib or solution imports.')


if __name__ == '__main__':
    validate()
