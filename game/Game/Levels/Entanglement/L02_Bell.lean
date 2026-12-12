import Game.Levels.Entanglement.L01_BasisPair

World "Entanglement"
Level 2
Title "Meet a familiar Bell pair"

namespace Game.Quantum

Introduction "The state |00⟩ + |11⟩ is a Bell pair. Its two amplitudes are 1 in our unnormalised model; each joint outcome will therefore have probability 1/2. We have already prepared this state: it is the which-path record afterRecord. We now interpret that earlier result as a resource for quantum communication."

/-- Meet a familiar Bell pair. -/
TheoremDoc Game.Quantum.bell_amplitudes as "bell_amplitudes" in "Entanglement"

/-- Meet a familiar Bell pair. -/
Statement bell_amplitudes : bell = ⟨1, 0, 0, 1⟩ := by
  Hint "bell is the state afterRecord from the interferometer. Reuse afterRecord_state."
  exact afterRecord_state

Conclusion "The same entangled state explains lost interference and supplies a communication resource."

NewDefinition Game.Quantum.bell
end Game.Quantum
