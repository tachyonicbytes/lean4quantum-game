import Game.Levels.BB84.L03_SqNonneg

World "BB84"
Level 4
Title "The Helstrom bound"

namespace Game.Quantum

Introduction "
**Boss.** For two equally likely states with overlap `s = |⟨0|+⟩|² = 1/2`, *no*
measurement succeeds with probability more than `P* = ½(1 + √(1 − s)) ≈ 85.36%`.

For a real basis `m = (a, b)` the success probability `P` satisfies
`(2P − 1)² ≤ 1/2`. Cleared of denominators, this becomes

`(a² − 2ab − b²)² ≤ 2(a² + b²)²`.

Hint: with `x = a² − b²` and `y = 2ab` we have `(a² + b²)² = x² + y²`, and the
difference `2(x² + y²) − (x − y)²` equals `(x + y)²`, a square. So we only need
that `(a² + 2ab − b²)²` is nonnegative, and `grind` does the algebra.
"

/-- `helstrom_bound : (a² − 2ab − b²)² ≤ 2(a² + b²)²` -/
TheoremDoc Game.Quantum.helstrom_bound as "helstrom_bound" in "BB84"

/-- `helstrom_bound : (a² − 2ab − b²)² ≤ 2(a² + b²)²` -/
Statement helstrom_bound (a b : Int) :
    (a*a - 2*a*b - b*b) * (a*a - 2*a*b - b*b) ≤ 2 * (a*a + b*b) * (a*a + b*b) := by
  Hint "`have h := sq_nonneg (a*a + 2*a*b - b*b)`"
  have h := sq_nonneg (a*a + 2*a*b - b*b)
  Hint "`grind`"
  grind

Conclusion "
No measurement distinguishes `|0⟩` from `|+⟩` with certainty, and we now know the exact
limit. The tilted basis `(5, −2)` comes within 0.1% of it.

So Eve cannot reliably *read* non-orthogonal states. Can she *copy* them?
"

end Game.Quantum
