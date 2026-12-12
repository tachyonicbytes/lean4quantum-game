# Quantum Computing Game

An introduction to quantum computing through 74 Lean exercises. We study exact
amplitudes, interference, measurement, quantum key distribution and superdense coding.

| World | Levels | Topic |
| --- | ---: | --- |
| Amplitudes | 10 | Gaussian integers, weights, phases and Lean tactics |
| Superposition | 16 | Interference, mixtures, relative and global phase |
| Interferometer | 16 | Which-path records, entanglement and visibility |
| Measurement | 13 | Born rule, basis certainty, mutual unbiasedness and collapse |
| BB84 | 11 | Discrimination, no-cloning and ideal intercept-resend errors |
| Entanglement | 8 | Bell correlations, local encoding and superdense coding |

Measurement leads to separate BB84 and Entanglement branches. Basic algebra is
helpful; Lean tactics and quantum concepts are introduced in the lessons.

## Build and check

Install Lean through elan. The pinned toolchain and GameServer are **4.36.0**;
there is no Mathlib dependency.

```sh
make update
make build
make check
python3 scripts/test-release.py
bash scripts/setup-local-server.sh
make smoke-stdio
```

Run these commands from this repository's root. The canonical Lake package is
`game/`; retain its Lake-generated `game/lake-manifest.json`.

## Play locally

With Node.js **26** and npm installed, run the setup command above, then:

```sh
make serve
```

Open <http://localhost:3000/g/local/game>. The backend uses port 8000. Rebuild
with `make build` and reload after editing a lesson.

## Model and development

Amplitudes are Gaussian integers and states are unnormalised. Probabilities are
outcome weights divided by total weight for a nonzero state. A common nonzero
rescaling preserves probabilities, but changes raw weights; arbitrary independent
rescaling of mixture branches need not preserve their statistics. Our Hadamard
squares to twice the identity. These are ideal BB84 protocol calculations, not a
full cryptographic security proof.

See [development](docs/DEVELOPMENT.md), [credits](CREDITS.md),
[publishing](docs/PUBLISHING.md), [release checklist](docs/RELEASE_CHECKS.md),
and [current validation](docs/VALIDATION.md).
