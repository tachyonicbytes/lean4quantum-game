import Game.Levels.Superposition

World "Interferometer"
Level 1
Title "The Mach–Zehnder interferometer"

namespace Game.Quantum

Introduction "
A photon enters a **Mach–Zehnder interferometer**: a 50/50 beam splitter, two paths,
a second 50/50 beam splitter, and two detectors `D0` and `D1`.

We call the upper path `|0⟩` and the lower path `|1⟩`. Each beam splitter acts as a
Hadamard, so the whole interferometer is `mzi q = H (H q)`.

We proved `H_H : H (H q) = scale 2 q` at the end of the last world. After unfolding
`mzi`, the goal is *exactly* an instance of it: `H_H q` proves it.
"

/-- `mzi_eq : mzi q = scale 2 q`

The interferometer does nothing (up to normalisation). -/
TheoremDoc Game.Quantum.mzi_eq as "mzi_eq" in "Interferometer"

/-- `mzi_eq : mzi q = scale 2 q`

The interferometer does nothing (up to normalisation). -/
Statement mzi_eq (q : Qubit) : mzi q = scale 2 q := by
  Hint "`unfold mzi`"
  unfold mzi
  Hint "Now `exact H_H q`."
  exact H_H q

Conclusion "
The photon comes out exactly as it went in.
"

NewDefinition Game.Quantum.mzi

end Game.Quantum
