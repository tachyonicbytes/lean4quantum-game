import Game.Levels.Superposition.L04_PlusNeKet0

World "Superposition"
Level 5
Title "Interference"

namespace Game.Quantum

Introduction "
To measure in the `X` basis `|+⟩, |−⟩`, apply `H` first and then measure in `Z`:

* `w0X q = w0 (H q)` is the weight of outcome `+`,
* `w1X q = w1 (H q)` is the weight of outcome `−`.

Now `H plus = (1 + 1, 1 − 1) = (2, 0)`: the two contributions to the `|1⟩` amplitude
*cancel*. So `|+⟩` gives outcome `−` with weight `0`, and outcome `+` with nonzero weight.

The goal is an *and* `P ∧ Q`. The tactic `constructor` splits it into two goals.
Work on them one at a time with `·` (type `\\.`):
```
constructor
· proof of the first goal
· proof of the second goal
```
"

/-- `plus_X_certain : w1X plus = 0 ∧ w0X plus ≠ 0`

Measured in the `X` basis, `|+⟩` gives `+` with certainty. -/
TheoremDoc Game.Quantum.plus_X_certain as "plus_X_certain" in "Superposition"

/-- `plus_X_certain : w1X plus = 0 ∧ w0X plus ≠ 0`

Measured in the `X` basis, `|+⟩` gives `+` with certainty. -/
Statement plus_X_certain : w1X plus = 0 ∧ w0X plus ≠ 0 := by
  Hint "Start with `constructor`."
  constructor
  · Hint "This one is an equation between computable integers."
    rfl
  · Hint "This one is a `≠`."
    decide

Conclusion "
A coin that is *secretly* `0` or `1` could never do this, as we will prove next.
"

NewTactic constructor
NewDefinition Game.Quantum.w0X Game.Quantum.w1X

end Game.Quantum
