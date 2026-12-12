import Game.Levels.Interferometer.L04_OnePath

World "Interferometer"
Level 5
Title "Photon and chip"

namespace Game.Quantum

Introduction "
To record the path we add a **detector chip**: a second qubit. Photon and chip together
form a two-qubit state `Two` with four amplitudes `a00, a01, a10, a11`, where `aXY`
belongs to *photon in `|X⟩`, chip in `|Y⟩`*.

* `tensor p c` is the product state `p ⊗ c`, with `aXY = p[X] · c[Y]`.
* `H₁` is the beam splitter acting on the photon only.
* `start = tensor ket0 ket0`: photon on the upper path, chip in `|0⟩`.
* `noDetector = H₁ (H₁ start)`: the interferometer, ignoring the chip.
* `pD1 s = |a10|² + |a11|²` is the weight of a click in `D1`, whatever the chip says.

As a warm-up, check that without a detector nothing changes: the photon still ends up
in `D0` only. Prove both halves with `exact ⟨rfl, rfl⟩`.
"

/-- `no_detector_dark : noDetector = ⟨2, 0, 0, 0⟩ ∧ pD1 noDetector = 0` -/
TheoremDoc Game.Quantum.no_detector_dark as "no_detector_dark" in "Interferometer"

/-- `no_detector_dark : noDetector = ⟨2, 0, 0, 0⟩ ∧ pD1 noDetector = 0` -/
Statement no_detector_dark : noDetector = ⟨2, 0, 0, 0⟩ ∧ pD1 noDetector = 0 := by
  Hint "`exact ⟨rfl, rfl⟩`"
  exact ⟨rfl, rfl⟩

Conclusion "
Same dark port as before, now in the two-qubit language.
"

NewDefinition Game.Quantum.Two Game.Quantum.tensor Game.Quantum.H₁ Game.Quantum.start
  Game.Quantum.noDetector Game.Quantum.pD0 Game.Quantum.pD1

end Game.Quantum
