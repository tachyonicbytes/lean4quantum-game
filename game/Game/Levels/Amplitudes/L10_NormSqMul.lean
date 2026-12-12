import Game.Levels.Amplitudes.L09_MulConj

World "Amplitudes"
Level 10
Title "Weights multiply"

namespace Game.Quantum

Introduction "
**Boss.** `|c·z|² = |c|²·|z|²` for all amplitudes `c` and `z`.

After unfolding and simplifying, the goal is a polynomial identity in four integers
`c.re, c.im, z.re, z.im`. Expanding it by hand is tedious; that is what `grind` is for.
"

/-- `normSq_mul : normSq (c * z) = normSq c * normSq z` -/
TheoremDoc Game.Quantum.normSq_mul as "normSq_mul" in "Amplitudes"

/-- `normSq_mul : normSq (c * z) = normSq c * normSq z` -/
Statement normSq_mul (c z : GInt) : normSq (c * z) = normSq c * normSq z := by
  unfold normSq
  simp
  grind

Conclusion "
This is the identity `(ac − bd)² + (ad + bc)² = (a² + b²)(c² + d²)`, known for
centuries. Together with the phases from level 5 it says: **multiplying by a phase never
changes a weight.**

We have completed the Amplitudes world. We can now turn to qubits.
"

end Game.Quantum
