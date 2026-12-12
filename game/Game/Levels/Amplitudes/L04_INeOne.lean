import Game.Levels.Amplitudes.L03_NormSqI

World "Amplitudes"
Level 4
Title "i is not a sign"

namespace Game.Quantum

Introduction "
`i` has weight `1`, just like `1` and `−1`. But it is not a real sign: `i · i` is not
`1`.

`a ≠ b` means `¬ (a = b)`, *it is not the case that `a = b`*. `rfl` only proves
equalities, so it cannot help here.

The tactic `decide` evaluates a statement without variables to `true` or `false`
and closes the goal if the answer is `true`. It works for `=`, `≠`, `∧`, `∨`, `<`, …
on concrete values.
"

/-- `I_mul_I_ne_one : I * I ≠ 1` -/
TheoremDoc Game.Quantum.I_mul_I_ne_one as "I_mul_I_ne_one" in "Amplitudes"

/-- `I_mul_I_ne_one : I * I ≠ 1` -/
Statement I_mul_I_ne_one : I * I ≠ 1 := by
  Hint "Use `decide`."
  decide

Conclusion "
`decide` computed `I * I = -1 + 0𝑖`, compared it with `1 + 0𝑖` and found them
different.
"

NewTactic decide

end Game.Quantum
