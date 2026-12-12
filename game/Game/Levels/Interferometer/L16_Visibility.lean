import Game.Levels.Interferometer.L15_SloppyRecord

World "Interferometer"
Level 16
Title "Visibility equals overlap"

namespace Game.Quantum

Introduction "
**Boss.** For *any* chip states `u` and `v`:

* `D0 − D1 = 4 · Re⟨u|v⟩`: the interference signal is exactly the overlap of the two
  records,
* `D0 + D1 = 2 · (‖u‖² + ‖v‖²)`: the total does not depend on the overlap at all.

The more information the record gives us about the path (the smaller the overlap),
the less interference we observe.

Recipe: unfold *everything* down to `normSq`, `simp`, then split and `grind`.
"

/-- `visibility_eq_overlap`

Interference visibility equals record overlap. -/
TheoremDoc Game.Quantum.visibility_eq_overlap as "visibility_eq_overlap" in "Interferometer"

/-- `visibility_eq_overlap`

Interference visibility equals record overlap. -/
Statement visibility_eq_overlap (u v : Qubit) :
    sD0 u v - sD1 u v = 4 * overlapRe u v ∧
    sD0 u v + sD1 u v = 2 * (normSqV u + normSqV v) := by
  Hint "`unfold sD0 sD1 normSqV overlapRe vadd vsub w0 w1 normSq`"
  unfold sD0 sD1 normSqV overlapRe vadd vsub w0 w1 normSq
  Hint "`simp`"
  simp
  Hint "Split with `constructor`, then `grind` each half (or `constructor <;> grind`)."
  constructor
  · grind
  · grind

Conclusion "
We have completed the Interferometer world.

The photon did not take one path, and it did not *take both* in any classical sense
either. What it did depends on what is recorded, and the record works through
entanglement. Next: measurement itself.
"

end Game.Quantum
