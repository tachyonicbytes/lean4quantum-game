import Game.Levels.Measurement.L05_BracketSwap

World "Measurement"
Level 6
Title "Probabilities are symmetric"

namespace Game.Quantum

Introduction "
…the Born weight is symmetric: `|⟨φ|ψ⟩|² = |⟨ψ|φ⟩|²`.

The probability that `ψ` passes the test for `φ` equals the probability that `φ`
passes the test for `ψ`. Two rewrites do it.
"

/-- `born_symm : born φ ψ = born ψ φ` -/
TheoremDoc Game.Quantum.born_symm as "born_symm" in "Measurement"

/-- `born_symm : born φ ψ = born ψ φ` -/
Statement born_symm (φ ψ : Qubit) : born φ ψ = born ψ φ := by
  Hint "`unfold born`"
  unfold born
  Hint "`rw [bracket_swap, normSq_conj]`"
  rw [bracket_swap, normSq_conj]

Conclusion "
Careful: `rw [bracket_swap]` only rewrote the *first* bracket it found. Rewriting
both would have returned us to the original expression.
"

end Game.Quantum
