# Release checklist

See VALIDATION.md for completed checks and their source-matched evidence.

- [ ] Select the project license and add the full root LICENSE text.
- [ ] Add the author's credit to the in-game Info text.
- [ ] Commit sources, scripts, docs, workflows, translation config and Git manifest.
- [ ] Resolve dependencies from a fresh installation (local update was blocked by DNS).
- [x] Build cached pinned dependencies; check Game/GameServer freshness and exact map.
- [x] Pass 24 synthetic release/trimming tests and full strict replay: 74 proofs, 92 controls.
- [ ] Run Linux publication CI after the final edits and inspect its uploaded ZIP.
- [ ] Browser: opening text, all six worlds and both branches, inventory docs,
      visible/optional hints, valid/invalid proofs, unlocks and progress after reload.
- [ ] Import on the public server without incomplete-build warnings.
- [ ] Repeat representative proof and branch checks on the hosted game.

Reference replay does not test browser layout or saved progress. Earlier Luna
results are historical learner evidence; synthetic archives do not validate the
actual Linux artifact. A license or credit edit to game sources requires a fresh
build/replay so the release report matches the final sources.
