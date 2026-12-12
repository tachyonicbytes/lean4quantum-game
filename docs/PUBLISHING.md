# Publishing

Use the Linux GitHub workflow to create `build-for-server-import`. The source
repository contains the whole project; the hosting ZIP starts at the contents
of `game/`, without a wrapping `game/` directory.

## Before the first push

Choose the game's license and add its full, unchanged text as root `LICENSE`.
Add the author's chosen credit to `game/Game.lean`'s `Info` text. Dependency
licenses do not select a license or author identity for this project.

Run the root build/check/replay commands in the README. Keep the Lake-generated
Git manifest. The durable replay report records all 74 proofs, controls, toolchain,
platform and hashes of the game sources and build configuration. Historical
student evidence is separate from current author validation.

## Linux artifact

The main/manual publication workflow builds, checks metadata, tests the release
scripts and replays all proofs. `make package` then atomically empties editor
indices, checks Game/GameServer freshness, creates `dist/game.zip`, validates it,
and checks freshness again after extraction. Packaging refuses macOS builds,
missing licenses, path manifests and stale or partial replay reports.

Only explicit game inputs are packaged. Project Git metadata, vendor trees, caches,
Python bytecode and editor files are excluded. The known pinned Batteries
`docs/README.md -> ../README.md` link is omitted; other symlinks are rejected.
Lake requires dependency Git data even for `--no-build`. Each pinned dependency
therefore retains its detached HEAD, index, shallow boundary and Git objects,
plus a generated public-only remote configuration and an empty refs directory.
Optional single-file and split commit-graph caches are omitted. The validator
rejects all other Git paths, including hooks and logs. A rehearsal
without this data attempted to fetch dependencies instead of using the build.
Lake may report missing documentation files as local changes; that warning is
distinct from an incomplete build, and the extracted freshness checks must pass.
All five dependency licenses, root project license and source-matched runtime
report are included. Empty `.ilean` placeholders reduce server memory use.

Pull requests and non-main pushes run build/check/replay without uploading an
import artifact. Inspect the successful Linux run and its actual ZIP; local
fixtures and macOS rehearsals are not Linux release evidence.

## Import and hosted checks

1. Push to a public GitHub repository on `main` and wait for the publication
   workflow to upload its checked `build-for-server-import` artifact.
2. Open <https://adam.math.hhu.de/import>, enter owner/repository, and wait for Done.
   Check for incomplete-build warnings.
3. Open `https://adam.math.hhu.de/g/OWNER/REPOSITORY` using lowercase names.
4. Test representative proofs, inventory docs, hints and both Measurement branches.
   Reload to verify saved progress. Use the full browser checklist in RELEASE_CHECKS.

Imports and pushes remain the publisher's manual actions. Repeat build/import
for updates. A homepage tile requires a separate request to the server maintainers.

Upstream: <https://github.com/leanprover-community/lean4game/blob/v4.36.0/doc/game/publish_game.md>.
