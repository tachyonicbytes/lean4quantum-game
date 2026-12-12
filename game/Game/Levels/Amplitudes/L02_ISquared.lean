import Game.Levels.Amplitudes.L01_ExplicitISq

World "Amplitudes"
Level 2
Title "Giving i a name"

namespace Game.Quantum

Introduction "
Writing `0 + 1𝑖` all the time is tedious, so the imaginary unit has a name:
`I`, defined as `I = 0 + 1𝑖`. Here is the same statement as in level 1, but with the name:
`I * I = -1`.

To see what a name stands for, use the tactic `unfold`: `unfold I` replaces every `I` in
the goal by its definition. It never proves anything by itself; it shows us what is
underneath.

Multiplication is a definition too. It is called `GInt.mul`, and `unfold GInt.mul`
writes out every product `z * w` with the formula from school:

`(a + b𝑖)(c + d𝑖) = (ac − bd) + (ad + bc)𝑖`.
"

/-- `I_mul_I : I * I = -1`

The imaginary unit squares to `-1`. -/
TheoremDoc Game.Quantum.I_mul_I as "I_mul_I" in "Amplitudes"

/-- `I_mul_I : I * I = -1`

The imaginary unit squares to `-1`. -/
Statement I_mul_I : I * I = -1 := by
  Hint "Type `unfold I`."
  unfold I
  Hint "This is exactly the goal of level 1! We could finish it the same way, with `rfl`.
  But first look at what `rfl` computes: `unfold GInt.mul` multiplies out the left side."
  unfold GInt.mul
  Hint "This is the multiplication written out, as we would on paper. All that is left is
  integer arithmetic: `0 · 0 − 1 · 1 = −1` and `0 · 1 + 1 · 0 = 0`. `rfl` performs that arithmetic for us."
  rfl

Conclusion "
`I` was only a name for `0 + 1𝑖`. Once unfolded, the goal was the one we had already
solved, and `unfold GInt.mul` showed the computation that `rfl` does silently.
"

NewTactic unfold
NewDefinition Game.Quantum.I Game.Quantum.GInt.mul Game.Quantum.GInt.add Game.Quantum.GInt.sub Game.Quantum.GInt.neg

end Game.Quantum
