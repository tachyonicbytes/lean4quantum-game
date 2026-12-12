import Game.Levels.BB84.L02_Tilted

World "BB84"
Level 3
Title "Squares are nonnegative"

namespace Game.Quantum

Introduction "
A lemma first: `0 ≤ x * x` for every integer `x`. Surprisingly, `grind` cannot do this
by itself.

Split into the cases `0 ≤ x` and `x ≤ 0`:
`Int.le_total 0 x : 0 ≤ x ∨ x ≤ 0`. We can `rcases` a theorem directly, not only a
hypothesis: `rcases Int.le_total 0 x with h | h`.

Then use `Int.mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b` and
`Int.mul_nonneg_of_nonpos_of_nonpos : a ≤ 0 → b ≤ 0 → 0 ≤ a * b`. A theorem with
hypotheses is a function: give it the proofs of the hypotheses as arguments.
"

/-- `sq_nonneg : 0 ≤ x * x` -/
TheoremDoc Game.Quantum.sq_nonneg as "sq_nonneg" in "BB84"

/-- `sq_nonneg : 0 ≤ x * x` -/
Statement sq_nonneg (x : Int) : 0 ≤ x * x := by
  Hint "`rcases Int.le_total 0 x with h | h`"
  rcases Int.le_total 0 x with h | h
  · Hint "`exact Int.mul_nonneg {h} {h}`"
    exact Int.mul_nonneg h h
  · Hint "`exact Int.mul_nonneg_of_nonpos_of_nonpos {h} {h}`"
    exact Int.mul_nonneg_of_nonpos_of_nonpos h h

Conclusion "
Small, but it is exactly the missing piece for the next level.
"

NewTheorem Int.le_total Int.mul_nonneg Int.mul_nonneg_of_nonpos_of_nonpos

end Game.Quantum
