import Game.Levels.Entanglement.L04_Entangled

World "Entanglement"
Level 5
Title "Alice flips her qubit"

namespace Game.Quantum

Introduction "Alice acts on her half only. X₁ exchanges her 0 and 1 amplitudes, turning |00⟩ + |11⟩ into |10⟩ + |01⟩. This will encode the flip bit of a two-bit message."

/-- Alice flips her qubit. -/
TheoremDoc Game.Quantum.alice_flip as "alice_flip" in "Entanglement"

/-- Alice flips her qubit. -/
Statement alice_flip : X₁ bell = ⟨0, 1, 1, 0⟩ := by
  Hint "Rewrite bell with bell_amplitudes, then compute Alice’s X gate."
  rw [bell_amplitudes]
  rfl

Conclusion "The outcomes are now opposite rather than equal."

NewDefinition Game.Quantum.X₁
end Game.Quantum
