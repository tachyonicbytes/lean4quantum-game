import Game.Levels.Entanglement.L07_Decode

World "Entanglement"
Level 8
Title "Boss: superdense coding"

namespace Game.Quantum

Introduction "Alice and Bob share one Bell pair in advance. Alice applies X for flipBit, then Z for phaseBit, and transmits her single qubit. Prove that Bob’s decoder produces the computational pair carrying both bits, up to the harmless common factor 2. Use our earlier gate and decoder results. The resources are a pre-shared Bell pair plus one transmitted qubit; at most two qubits are involved."

/-- Boss: superdense coding. -/
TheoremDoc Game.Quantum.superdense_coding as "superdense_coding" in "Entanglement"

/-- Boss: superdense coding. -/
Statement superdense_coding (phaseBit flipBit : Bool) :
    decode (encode phaseBit flipBit) = scaleTwo 2 (pairKet phaseBit flipBit) := by
  Hint "Split both message bits into cases. Reuse decode_bell for 00, alice_flip for the flipped states, and alice_phase for the phase-only state."
  cases phaseBit <;> cases flipBit
  · exact decode_bell
  · unfold encode
    rw [alice_flip]
    rfl
  · unfold encode
    rw [alice_phase]
    rfl
  · unfold encode
    rw [alice_flip]
    rfl

Conclusion "We have proved that all four messages decode correctly. Entanglement and one transmitted qubit can convey two classical bits when a Bell pair was shared beforehand."

NewDefinition Game.Quantum.encode
end Game.Quantum
