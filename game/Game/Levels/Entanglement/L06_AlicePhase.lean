import Game.Levels.Entanglement.L05_AliceFlip

World "Entanglement"
Level 6
Title "Alice changes a sign"

namespace Game.Quantum

Introduction "Z₁ changes the sign of amplitudes where Alice’s bit is 1. It produces |00⟩ − |11⟩. The computational probabilities have not changed, but this relative phase will be visible to Bob’s decoder. It encodes the phase bit."

/-- Alice changes a sign. -/
TheoremDoc Game.Quantum.alice_phase as "alice_phase" in "Entanglement"

/-- Alice changes a sign. -/
Statement alice_phase : Z₁ bell = ⟨1, 0, 0, -1⟩ := by
  Hint "Again, use the earned amplitude theorem before computing the local gate."
  rw [bell_amplitudes]
  rfl

Conclusion "Two local choices can now encode four different Bell states."

NewDefinition Game.Quantum.Z₁
end Game.Quantum
