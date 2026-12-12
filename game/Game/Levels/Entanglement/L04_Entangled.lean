import Game.Levels.Entanglement.L03_Correlations

World "Entanglement"
Level 4
Title "Reuse the entanglement test"

namespace Game.Quantum

Introduction "Do not prove the determinant test again. In the interferometer we established that every product passes it and the recorded state fails it. Since bell is that recorded state, reuse record_not_product to show that Alice and Bob cannot each be assigned an independent pure-state vector. Each subsystem still has a mixed reduced state."

/-- Reuse the entanglement test. -/
TheoremDoc Game.Quantum.bell_not_product as "bell_not_product" in "Entanglement"

/-- Reuse the entanglement test. -/
Statement bell_not_product : ∀ p c : Qubit, tensor p c ≠ bell := by
  Hint "The interferometer already proved record_not_product. bell names the very same state."
  exact record_not_product

Conclusion "A theorem earned for an experiment now applies to a communication protocol."


end Game.Quantum
