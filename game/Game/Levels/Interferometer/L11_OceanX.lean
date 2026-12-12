import Game.Levels.Interferometer.L10_NotProduct

World "Interferometer"
Level 11
Title "Throw it in the ocean"

namespace Game.Quantum

Introduction "
Can we get the interference back by destroying the record? Say we throw the chip in
the ocean and it gets flipped: `X₂` applies `X` to the chip only.

Show that the click rate at `D1` is unchanged, for **every** two-qubit state `s`.

After unfolding, the two sides are the same sum in the opposite order. The theorem
`Int.add_comm : a + b = b + a` swaps a sum.
"

/-- `ocean_X : pD1 (H₁ (X₂ s)) = pD1 (H₁ s)` -/
TheoremDoc Game.Quantum.ocean_X as "ocean_X" in "Interferometer"

/-- `ocean_X : pD1 (H₁ (X₂ s)) = pD1 (H₁ s)` -/
Statement ocean_X (s : Two) : pD1 (H₁ (X₂ s)) = pD1 (H₁ s) := by
  Hint "`unfold pD1 H₁ X₂`"
  unfold pD1 H₁ X₂
  Hint "`rw [Int.add_comm]`"
  rw [Int.add_comm]

Conclusion "
`rw` rewrote the first sum it found and then closed the goal with `rfl`.
"

NewTheorem Int.add_comm
NewDefinition Game.Quantum.X₂

end Game.Quantum
