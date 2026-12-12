import Game.Levels.Amplitudes

World "Superposition"
Level 1
Title "Hadamard makes |+⟩"

namespace Game.Quantum

Introduction "
**Qubits.** A qubit `α|0⟩ + β|1⟩` is stored as the pair of amplitudes `(α, β)`, of type
`Qubit`. We work with **unnormalised representatives**: we omit common normalisation
factors when storing states and recover measurement probabilities by dividing the
outcome weights by their total. In particular,

* `ket0 = (1, 0)` is `|0⟩`,
* `ket1 = (0, 1)` is `|1⟩`,
* `plus = (1, 1)` is `|+⟩ ∝ |0⟩ + |1⟩`,
* `minus = (1, -1)` is `|−⟩ ∝ |0⟩ − |1⟩`.

Our unnormalised Hadamard gate is `H (α, β) = (α + β, α − β)`. The usual normalised
Hadamard includes a factor of `1/√2`.

Show that the Hadamard turns `|0⟩` into `|+⟩`: `H ket0 = (1 + 0, 1 − 0) = (1, 1)`.
"

/-- `H_ket0 : H ket0 = plus`

The Hadamard gate turns `|0⟩` into `|+⟩`. -/
TheoremDoc Game.Quantum.H_ket0 as "H_ket0" in "Superposition"

/-- `H_ket0 : H ket0 = plus`

The Hadamard gate turns `|0⟩` into `|+⟩`. -/
Statement H_ket0 : H ket0 = plus := by
  Hint "Both sides compute to the same pair: `rfl`."
  rfl

Conclusion "
We can now use `H_ket0` from the inventory.
"

NewDefinition Game.Quantum.Qubit Game.Quantum.H Game.Quantum.ket0 Game.Quantum.plus

end Game.Quantum
