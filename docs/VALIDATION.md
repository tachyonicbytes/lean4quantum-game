# Current validation

CI packaging follow-up: the Linux runner generated a split Git commit-graph cache
under `importGraph/.git/objects/info/commit-graphs/`, which the strict packager
rejected. Packaging now omits both single-file and split commit-graph caches;
the archive Git allowlist remains unchanged. All 24 release tests pass locally,
including the reported path, split-chain metadata and rejection of external object
alternates. No game sources changed. A successful Linux rerun is still required.

Checked on 2026-12-13 on macOS, with Lean/GameServer and the preview engine at
4.36.0. The course remains Mathlib-free: 74 levels in six worlds, with separate
BB84 and Entanglement branches after Measurement.

## Completed locally

- `make build` and `make check` passed, including Game/GameServer freshness,
  the exact world graph, inventory documentation and answer-free imports.
- Full strict backend replay passed all **74 reference proofs and 92 controls**
  at difficulty 2 with an initially empty inventory. The
  [runtime report](release-runtime-validation.json) records each result, toolchain,
  platform and hashes of all 93 canonical source/configuration files. It checks
  invalid proofs, unavailable tactics/theorems, earned unlocks and visible/hidden
  hints. It is author validation, not a browser or independent learner playtest.
- All **22 synthetic release tests** passed, covering archive layout, pins,
  licenses, source-matched reports, unsafe paths/Git data and atomic index trimming.
  The shared read-only hard-link test verifies that trimming leaves the cache copy
  intact. Python compilation and workflow YAML/shell syntax checks also passed.
- The [comment audit](comment-source-audit.json) records before/after hashes for
  90 Lean files. A Lean-aware comparison found no non-comment source changes;
  lesson text, hints, inventory documentation and proofs were preserved.
- A [macOS packaging rehearsal](package-rehearsal-validation.json) passed both
  freshness checks after staging and trimming. Removing all dependency Git data
  caused Lake to fetch dependencies even with `--no-build`; retaining only the
  allowlisted revision data resolved that. This was not a Linux release archive.

The local backend replay used the already installed engine with Node 22.22.3.
The workflows install Node 26 and must establish that result separately.
`make update` was attempted but GitHub DNS resolution failed; cached pinned
dependencies supported the successful builds and replay. The Lake-generated Git
manifest was retained. A fresh engine/dependency installation was not verified.

## Still required before publication

- Explicitly choose the project license and add its full root `LICENSE` text.
  Packaging copies it to the ZIP root and refuses to proceed without it.
- Add the author's chosen credit to the in-game `Info` text. Rebuild and replay
  after editing game sources so the recorded hashes match the final version.
- Commit and push the source repository, then inspect the successful Linux CI run
  and its actual `build-for-server-import` archive. Git has now been initialised
  and initial files staged; no publication remote is configured. No macOS build
  was published.
- Complete the [browser checklist](RELEASE_CHECKS.md). The
  [browser probe](browser-validation.json) failed when macOS denied Chromium's
  bootstrap registration; no browser playthrough or saved-progress check occurred.
- Import the Linux artifact, check for incomplete-build warnings and test the
  hosted game. No public import or hosted check has been performed here.

The [historical Luna reports](playtests/README.md) are preserved separately.
They cover earlier backend learner attempts and retests, without a source-hash
snapshot; they do not certify these final sources or browser behavior.

See [publishing](PUBLISHING.md) for the manual release procedure.

## Development setup review

Compared the setup with `../lean4physics-game` on 2026-12-13. Both use the matching
4.36.0 engine, Node 26 in CI and pinned Git dependencies. Physics also has
Physlib/Mathlib cache steps; those do not apply to this game.

Fixed the Gitpod image's missing Node installation and added preview setup/start
tasks. Gitpod and the dev container now share the same resolve/build/check/engine
installation script. Both images use Node 26 on Debian Bookworm and install the
pinned Lean toolchain. Removed obsolete Gitpod editor/SSH workarounds. The dev
container install now stops on errors without making the shared toolchain world
writable. `.dockerignore` omits local build and preview trees from image contexts.
The engine's Vite configuration confirms that port 3000 proxies API requests to
8000, so forwarding just 3000 is sufficient.

Both CI workflows now run the same full `make check` as local development and
disable Lake's artifact cache, matching physics CI. A fresh local
`make build check test-release` passed, including all 22 release tests. Workflow
and Gitpod YAML, embedded shell commands, dev container JSON and shell script
syntax checks passed. The existing 74-proof/92-control report still matches the
canonical game source hashes; no lesson or build configuration was changed.
The matching engine's `npm run build:client` also passed with the installed local
Node version. This checks frontend compilation, not a browser playthrough.

Docker is unavailable in this environment, so actual image builds, Gitpod and
Codespaces sessions remain untested. Node 26 execution and the Linux artifact
still require CI; the local Node version remains 22.22.3. The physics deployment
is a useful comparison, not proof that this game's cloud environments work.
