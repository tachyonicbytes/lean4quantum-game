import Game.Levels.Amplitudes.L07_NormSqNeg

World "Amplitudes"
Level 8
Title "Conjugation keeps the weight"

namespace Game.Quantum

Introduction "
Same idea: `|conj z|² = |z|²`.

We now introduce `grind`, an automatic prover that knows the algebra of commutative
rings. After `unfold normSq` and `simp`, the goal is an equation between integer
polynomials, and `grind` proves those.

Our procedure for these algebraic proofs: **`unfold`, then `simp`, then `grind`**.
"

/-- `normSq_conj : normSq (conj z) = normSq z` -/
TheoremDoc Game.Quantum.normSq_conj as "normSq_conj" in "Amplitudes"

/-- `normSq_conj : normSq (conj z) = normSq z` -/
Statement normSq_conj (z : GInt) : normSq (conj z) = normSq z := by
  Hint "`unfold normSq`"
  unfold normSq
  Hint "`simp`"
  simp
  Hint "`grind`"
  grind

Conclusion "
`simp [Int.neg_mul_neg]` would have worked too. `grind` is the more general tool.
"

NewTactic grind

end Game.Quantum
