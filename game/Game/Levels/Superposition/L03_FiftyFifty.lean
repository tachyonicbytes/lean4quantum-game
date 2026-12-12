import Game.Levels.Superposition.L02_HKet1

World "Superposition"
Level 3
Title "A fair coin?"

namespace Game.Quantum

Introduction "
**Measurement.** Measuring a qubit `(α, β)` in the computational (`Z`) basis gives
outcome `0` with weight `|α|²` and outcome `1` with weight `|β|²` (the *Born rule*).
Divide by the total weight to get probabilities.

In Lean:

* `normSq z = z.re * z.re + z.im * z.im` is `|z|²`,
* `w0 q = normSq q.α` is the weight of outcome `0`,
* `w1 q = normSq q.β` is the weight of outcome `1`.

Show that `|+⟩` looks like a fair coin in the `Z` basis: both outcomes have equal weight.
"

/-- `plus_Z_fifty_fifty : w0 plus = w1 plus`

Measured in the `Z` basis, `|+⟩` gives `0` and `1` with equal probability. -/
TheoremDoc Game.Quantum.plus_Z_fifty_fifty as "plus_Z_fifty_fifty" in "Superposition"

/-- `plus_Z_fifty_fifty : w0 plus = w1 plus`

Measured in the `Z` basis, `|+⟩` gives `0` and `1` with equal probability. -/
Statement plus_Z_fifty_fifty : w0 plus = w1 plus := by
  Hint "Unfold `w0` and `w1` to see what is being compared: `unfold w0 w1`."
  unfold w0 w1
  Hint "The goal compares the weights of the two amplitudes of `plus`. Now `unfold plus`."
  unfold plus
  Hint "Both sides are now literally `normSq 1`. `rfl` finishes."
  rfl

Conclusion "
Both weights are `1`, so the probabilities are `1/2` and `1/2`.

When measured in the `Z` basis, `|+⟩` is indistinguishable from a fair coin that is
secretly `0` or `1`. In the next levels we distinguish the two preparations by
measuring in a different basis.
"

NewDefinition Game.Quantum.w0 Game.Quantum.w1

end Game.Quantum
