import Game.Levels.Entanglement.L06_AlicePhase

World "Entanglement"
Level 7
Title "Bob opens the Bell pair"

namespace Game.Quantum

Introduction "Alice sends her one qubit to Bob. He now has both and applies CNOT followed by Hadamard on the first. Our existing record gate is CNOT, so decode reuses it. The unnormalised Hadamard leaves an overall factor 2. That factor changes total weight, but not the definite measurement outcome 00."

/-- Bob opens the Bell pair. -/
TheoremDoc Game.Quantum.decode_bell as "decode_bell" in "Entanglement"

/-- Bob opens the Bell pair. -/
Statement decode_bell : decode bell = scaleTwo 2 (pairKet false false) := by
  Hint "Unfold decode, then use bell_amplitudes."
  unfold decode
  rw [bell_amplitudes]
  rfl

Conclusion "Bob decodes the unmodified Bell pair as 00. Next, decode every message."

NewDefinition Game.Quantum.decode Game.Quantum.scaleTwo
end Game.Quantum
