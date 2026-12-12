import Game.Metadata

World "Amplitudes"
Level 1
Title "i squared"

namespace Game.Quantum

Introduction "
Welcome! In this game we prove facts about qubits in Lean.

Quantum states are described by **amplitudes**, which are complex numbers. We
represent an amplitude as a *Gaussian integer* `a + b * i`, where `a` and `b` are
integers (`a, b ∈ ℤ`). In Lean this is the type `GInt`, and we write its elements as
`a + b𝑖` (type `𝑖` as `\\Mii`). Addition and multiplication work as for complex numbers.

Note that `a + b𝑖` is a single *literal* recording the two parts `a` and `b`, the way
`-3` is a single number. It is not an addition that still has to be carried out.

**The goal.** The statement we want to prove is shown in the goal panel. Here it is
`(0 + 1𝑖) * (0 + 1𝑖) = -1`. Lean can simply *compute*
the left side:

`(0 + 1𝑖)(0 + 1𝑖) = (0·0 − 1·1) + (0·1 + 1·0)𝑖 = −1 + 0𝑖`.

The tactic `rfl` (*reflexivity*) closes any goal `a = a`, and it is allowed to compute
both sides first.
"

/-- `i_sq : (0 + 1𝑖) * (0 + 1𝑖) = -1`

The Gaussian integer `0 + 1𝑖` squares to `-1`. -/
TheoremDoc Game.Quantum.i_sq as "i_sq" in "Amplitudes"

/-- `i_sq : (0 + 1𝑖) * (0 + 1𝑖) = -1`

The Gaussian integer `0 + 1𝑖` squares to `-1`. -/
Statement i_sq : ((0 + 1𝑖) : GInt) * (0 + 1𝑖) = -1 := by
  Hint "Type `rfl` and press enter."
  rfl

Conclusion "
We have proved our first theorem, `i_sq`. It is now available in the inventory.
"

NewTactic rfl
NewDefinition Game.Quantum.GInt

end Game.Quantum
