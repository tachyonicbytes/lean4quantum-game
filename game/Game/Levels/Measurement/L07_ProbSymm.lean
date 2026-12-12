import Game.Levels.Measurement.L06_BornSymm

World "Measurement"
Level 7
Title "Symmetric probabilities"

namespace Game.Quantum

Introduction "
Turn `born_symm` into a statement about probabilities: if `P(φ | ψ) = n/d`, then
`P(ψ | φ) = n/d`.

`unfold Prob at *` unfolds `Prob` both in the hypothesis and in the goal. After
`rw [born_symm]` the two still differ in the order of a product: the theorem
`Int.mul_comm a b : a * b = b * a` fixes that. To rewrite one specific product, give
it the first factor: `Int.mul_comm (normSqV ψ)`.
"

/-- `prob_symm : Prob φ ψ n d → Prob ψ φ n d` -/
TheoremDoc Game.Quantum.prob_symm as "prob_symm" in "Measurement"

/-- `prob_symm : Prob φ ψ n d → Prob ψ φ n d` -/
Statement prob_symm (φ ψ : Qubit) (n d : Int) (h : Prob φ ψ n d) : Prob ψ φ n d := by
  Hint "`unfold Prob at *`"
  unfold Prob at *
  Hint "`rw [born_symm, Int.mul_comm (normSqV ψ)]`"
  rw [born_symm, Int.mul_comm (normSqV ψ)]
  Hint "Now the goal is exactly `{h}`."
  exact h

Conclusion "
`rw` is precise: with arguments we choose exactly which occurrence to rewrite.
"

NewTheorem Int.mul_comm

end Game.Quantum
