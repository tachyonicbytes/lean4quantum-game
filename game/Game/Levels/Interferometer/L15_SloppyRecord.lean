import Game.Levels.Interferometer.L14_SloppyExtremes

World "Interferometer"
Level 15
Title "Partial information"

namespace Game.Quantum

Introduction "
Take `u = (3, 4)` and `v = (5, 0)`. Both have squared length `25`, and their overlap
is `15`, i.e. `15/25 = 0.6` after normalising. Then `D1` gets weight `20` out of
`100`, a probability of `0.2 = (1 − 0.6)/2`.

Partial which-path information gives partial interference.
"

/-- `sloppy_record` -/
TheoremDoc Game.Quantum.sloppy_record as "sloppy_record" in "Interferometer"

/-- `sloppy_record` -/
Statement sloppy_record :
    normSqV ⟨3, 4⟩ = 25 ∧ normSqV ⟨5, 0⟩ = 25 ∧ overlapRe ⟨3, 4⟩ ⟨5, 0⟩ = 15 ∧
    sD0 ⟨3, 4⟩ ⟨5, 0⟩ = 80 ∧ sD1 ⟨3, 4⟩ ⟨5, 0⟩ = 20 := by
  Hint "Five computations. `exact ⟨rfl, rfl, rfl, rfl, rfl⟩` or `decide`."
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

Conclusion "
In the boss level we prove that this is no coincidence.
"

end Game.Quantum
