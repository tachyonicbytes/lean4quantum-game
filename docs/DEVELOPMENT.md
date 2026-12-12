# Development

The canonical package is `game/`; the root Lake file supports editor navigation.
Root `make` commands run Lake in `game/`. Keep all toolchains and GameServer on
4.36.0 and preserve the generated Git manifest. No Mathlib cache step is needed.

## Authoring

1. Add answer-free definitions to `game/Game/Support/` only when needed. Never
   import solved level modules into support.
2. Add a named `Statement`, introduction, contextual `Hint`s and conclusion to a
   level file. Import predecessor levels in order through one world aggregator.
3. Register new tactics, definitions and theorems with one `New*` command of each
   kind per level. Use fully qualified names for inventory declarations.
4. Provide inventory docstrings/display names and retain the statement summary:
   `TheoremDoc` and `Statement` serve different display contexts.
5. Run `make build`, `make check` and strict proof replay after substantive changes.
   Fix missing inventory docs, unexpected dependencies and graph errors.

Use `«have»` when naming the keyword in `NewTactic`/`TacticDoc`.
Hint interpolation such as `{h}` requires that local variable to exist at the
hint's position. Keep tactic indentation and each branch's scope intact.

## Display and model

`GInt` prints a pair of integers as `a + b𝑖` or `a - b𝑖`; `𝑖` is entered with
`\Mii`. Qubits, two-qubit states and fractions use anonymous-constructor notation.
The custom `unfold` reduces projections without arithmetic or closing a goal;
`@[game_unfold]` bridges overloaded operators to named definitions.

Amplitudes are Gaussian integers. We omit common state normalisation factors and
normalise probabilities by total weight. `H (H q) = scale 2 q`, including in dense
coding. Common rescaling preserves probabilities, not raw weights. The exercises
model ideal measurement and intercept-resend; they do not prove full BB84 security.

## Preview and checks

`bash scripts/setup-local-server.sh` installs the matching engine in ignored
`vendor/leangame` and links `vendor/game` to `game/`. `make serve` builds before
starting ports 3000/8000. Keep physics on 3001/8001.

`make smoke-stdio` invokes the real engine backend without sockets and writes a
source-hashed report. `make smoke` uses the running HTTP API. A partial replay
can use `--world` and a separate `--report`; only a complete replay can be packaged.
Neither mode is a browser UI or independent student playtest.

The dev container and Gitpod images install Node 26 and the root pinned Lean
toolchain. Both run `.devcontainer/setup.sh` to resolve/build/check the canonical
package and install the matching preview engine. Gitpod starts `make serve` after
initialisation; the dev container starts it on attach. Open `/g/local/game` on
the forwarded port 3000. The frontend proxies API requests to port 8000 inside
the container, so only port 3000 needs forwarding. A Docker build context excludes
local dependencies, preview checkouts and generated artifacts via `.dockerignore`.

The unimported `game/GIntRing.lean`, `game/Superposition.lean` and duplicate
`game/sofi.sh` are excluded from hosting archives. The root `sofi.sh` remains a
manual authoring utility; level reordering requires fresh progress testing.
