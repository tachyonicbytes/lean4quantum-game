import Game.Levels.Amplitudes.L06_ConjConj

World "Amplitudes"
Level 7
Title "Signs don't weigh"

namespace Game.Quantum

Introduction "
A first fact about weights: `|−z|² = |z|²`.

After `unfold normSq` the goal mentions `(-z).re` and `(-z).im`. `simp` turns these into
`-z.re` and `-z.im`, but then gets stuck at `-a * -a`. We can give `simp` extra rules in
brackets: `simp [Int.neg_mul_neg]` also uses `Int.neg_mul_neg : -a * -b = a * b`.
"

/-- `normSq_neg : normSq (-z) = normSq z` -/
TheoremDoc Game.Quantum.normSq_neg as "normSq_neg" in "Amplitudes"

/-- `normSq_neg : normSq (-z) = normSq z` -/
Statement normSq_neg (z : GInt) : normSq (-z) = normSq z := by
  Hint "Start with `unfold normSq`."
  unfold normSq
  Hint "Now `simp [Int.neg_mul_neg]`."
  simp [Int.neg_mul_neg]

Conclusion "
Theorems from the inventory can be handed to `simp` as extra rules.
"

NewTheorem Int.neg_mul_neg

end Game.Quantum
