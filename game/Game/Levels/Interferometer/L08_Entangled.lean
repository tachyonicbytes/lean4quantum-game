import Game.Levels.Interferometer.L07_FiftyFifty

World "Interferometer"
Level 8
Title "Entanglement"

namespace Game.Quantum

Introduction "
Why does the record have this effect? Because it **entangles** photon and chip.

A product state `p ⊗ c` has amplitudes `aXY = p[X]·c[Y]`, so it always satisfies
`a00·a11 = a01·a10` (a 2×2 determinant is zero). This test is called `detZero s`.

Show that `afterRecord` fails the test. The goal starts with `¬`: it is a statement
like any other, and `decide` can evaluate it once everything is concrete.
"

/-- `afterRecord_entangled : ¬ detZero afterRecord` -/
TheoremDoc Game.Quantum.afterRecord_entangled as "afterRecord_entangled" in "Interferometer"

/-- `afterRecord_entangled : ¬ detZero afterRecord` -/
Statement afterRecord_entangled : ¬ detZero afterRecord := by
  Hint "`rw [afterRecord_state]`, then `unfold detZero`."
  rw [afterRecord_state]
  unfold detZero
  Hint "`1 * 1 = 0 * 0` is false, so its negation is true: `decide`."
  decide

Conclusion "
We still have to prove that *every* product state passes the test. That is the
next level.
"

NewDefinition Game.Quantum.detZero

end Game.Quantum
