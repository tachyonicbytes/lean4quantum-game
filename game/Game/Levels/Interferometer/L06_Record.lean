import Game.Levels.Interferometer.L05_TwoQubits

World "Interferometer"
Level 6
Title "Recording the path"

namespace Game.Quantum

Introduction "
Between the beam splitters we place the which-path detector `record`: it flips the
chip exactly when the photon is on the lower path (a CNOT gate). So

`afterRecord = record (H₁ start)`.

Compute this state. `rfl` alone would do, but unfold the definitions first to see the
record being written.
"

/-- `afterRecord_state : afterRecord = ⟨1, 0, 0, 1⟩`

After the which-path record the state is `|0⟩|D_up⟩ + |1⟩|D_down⟩`. -/
TheoremDoc Game.Quantum.afterRecord_state as "afterRecord_state" in "Interferometer"

/-- `afterRecord_state : afterRecord = ⟨1, 0, 0, 1⟩`

After the which-path record the state is `|0⟩|D_up⟩ + |1⟩|D_down⟩`. -/
Statement afterRecord_state : afterRecord = ⟨1, 0, 0, 1⟩ := by
  Hint "Watch the computation: `unfold afterRecord record H₁ start tensor ket0`."
  unfold afterRecord record H₁ start tensor ket0
  Hint "Each amplitude is now a product of `0`s and `1`s. `rfl` finishes."
  rfl

Conclusion "
`|0⟩|0⟩ + |1⟩|1⟩`: upper path with chip `D_up`, lower path with chip `D_down`.
"

NewDefinition Game.Quantum.record Game.Quantum.afterRecord

end Game.Quantum
