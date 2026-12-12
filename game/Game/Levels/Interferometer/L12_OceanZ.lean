import Game.Levels.Interferometer.L11_OceanX

World "Interferometer"
Level 12
Title "A phase kick in the ocean"

namespace Game.Quantum

Introduction "
What if the ocean applies a phase flip `Z₂` to the chip instead?

After unfolding, one side contains `normSq (-s.a01 - -s.a11)` where the other has
`normSq (s.a01 - s.a11)`. We know `normSq_neg : normSq (-z) = normSq z`, but first
the argument must be written as `-(s.a01 - s.a11)`.

`have h : A = B := by grind` proves a small equation on the side and adds it to the
context as `h`. Then rewrite with it.
"

/-- `ocean_Z : pD1 (H₁ (Z₂ s)) = pD1 (H₁ s)` -/
TheoremDoc Game.Quantum.ocean_Z as "ocean_Z" in "Interferometer"

/-- `ocean_Z : pD1 (H₁ (Z₂ s)) = pD1 (H₁ s)` -/
Statement ocean_Z (s : Two) : pD1 (H₁ (Z₂ s)) = pD1 (H₁ s) := by
  Hint "`unfold pD1 H₁ Z₂`"
  unfold pD1 H₁ Z₂
  Hint "`have h : -s.a01 - -s.a11 = -(s.a01 - s.a11) := by grind`"
  have h : -s.a01 - -s.a11 = -(s.a01 - s.a11) := by grind
  Hint "`rw [h, normSq_neg]`"
  rw [h, normSq_neg]

Conclusion "
`grind` alone cannot see inside `normSq`, but it is excellent at the small algebraic
side facts we need to rewrite there.
"

NewDefinition Game.Quantum.Z₂

end Game.Quantum
