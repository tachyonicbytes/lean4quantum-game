import Game.Levels.Amplitudes.L02_ISquared

World "Amplitudes"
Level 3
Title "The weight of i"

namespace Game.Quantum

Introduction "
The *weight* of an amplitude `z` is its squared absolute value
`|z|² = re² + im²`, called `normSq z` in Lean. We will use weights to calculate measurement probabilities.

`unfold` can unfold several names at once: `unfold normSq I` replaces both by their
definitions.

Show that `|i|² = 1`, unfolding first.
"

/-- `normSq_I : normSq I = 1` -/
TheoremDoc Game.Quantum.normSq_I as "normSq_I" in "Amplitudes"

/-- `normSq_I : normSq I = 1` -/
Statement normSq_I : normSq I = 1 := by
  Hint "Try `unfold normSq I`."
  unfold normSq I
  Hint "Now the goal is plain integer arithmetic. Finish with `rfl`."
  rfl

Conclusion "
`unfold` replaces names by their definitions and reads off components (`(0 + 1𝑖).re`
becomes `0`), but it does no arithmetic and never finishes a proof. It is the first thing
to try when we need to see what a goal means.
"

NewDefinition Game.Quantum.normSq

end Game.Quantum
