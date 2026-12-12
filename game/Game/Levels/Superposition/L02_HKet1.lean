import Game.Levels.Superposition.L01_HKet0

World "Superposition"
Level 2
Title "Looking inside"

namespace Game.Quantum

Introduction "
Prove that the Hadamard turns `|1⟩` into `|−⟩`. `rfl` would do it at once, but unfold
the definitions first to watch the computation: `unfold H ket1 minus`.
"

/-- `H_ket1 : H ket1 = minus`

The Hadamard gate turns `|1⟩` into `|−⟩`. -/
TheoremDoc Game.Quantum.H_ket1 as "H_ket1" in "Superposition"

/-- `H_ket1 : H ket1 = minus`

The Hadamard gate turns `|1⟩` into `|−⟩`. -/
Statement H_ket1 : H ket1 = minus := by
  Hint "Try `unfold H ket1 minus`."
  unfold H ket1 minus
  Hint "Now the goal is spelled out: `0 + 1 = 1` and `0 - 1 = -1` in each component.
  Finish with `rfl`."
  rfl

Conclusion "
`0 − 1 = −1`: the minus sign of `|−⟩` comes from the minus sign in `H`.
"

NewDefinition Game.Quantum.ket1 Game.Quantum.minus

end Game.Quantum
