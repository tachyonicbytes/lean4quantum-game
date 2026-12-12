import Game.Levels.Measurement
import Game.Support.Entanglement

World "Entanglement"
Level 1
Title "Two qubits, four outcomes"

namespace Game.Quantum

Introduction "Now let the first qubit belong to Alice and the second to Bob. The four amplitudes are ordered 00, 01, 10, 11. pairKet a b is the tensor product of the states encoding the two classical bits. Reuse the two-qubit model from the interferometer: no new number system is needed."

/-- Two qubits, four outcomes. -/
TheoremDoc Game.Quantum.basis_pair as "basis_pair" in "Entanglement"

/-- Two qubits, four outcomes. -/
Statement basis_pair : pairKet false true = ⟨0, 1, 0, 0⟩ := by
  Hint "Unfold pairKet to see the tensor product of the two computational states."
  Hint (hidden := true) "The definitions compute directly: `rfl`."
  rfl

Conclusion "The pair |01⟩ has just one nonzero amplitude, at Alice=0 and Bob=1."

NewDefinition Game.Quantum.pairKet
end Game.Quantum
