# Quantum game package

This directory is the canonical Lean package. From here, use `lake build`;
from the repository root, use `make build` and `make check`.

- `Game.lean`: game metadata, world imports and `MakeGame`.
- `Game/Levels/`: world aggregators and 74 named exercises.
- `Game/Support/`: answer-free definitions and arithmetic infrastructure.
- `Game/Doc/`: player-facing inventory documentation.
- `.i18n/config.json`: translation configuration.

See the [project README](../README.md), [development guide](../docs/DEVELOPMENT.md)
and [publishing guide](../docs/PUBLISHING.md) for commands and release requirements.
