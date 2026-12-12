import Game.Levels.Interferometer.L01_MziEq

World "Interferometer"
Level 2
Title "The dark port"

namespace Game.Quantum

Introduction "
Send the photon in along the upper path, `|0⟩`. Detector `D1` (outcome `1`)
**never** clicks, while `D0` does.

Use `rw [mzi_eq]` to get rid of the interferometer first.
"

/-- `mzi_dark_port : w1 (mzi ket0) = 0 ∧ w0 (mzi ket0) ≠ 0` -/
TheoremDoc Game.Quantum.mzi_dark_port as "mzi_dark_port" in "Interferometer"

/-- `mzi_dark_port : w1 (mzi ket0) = 0 ∧ w0 (mzi ket0) ≠ 0` -/
Statement mzi_dark_port : w1 (mzi ket0) = 0 ∧ w0 (mzi ket0) ≠ 0 := by
  Hint "`rw [mzi_eq]`"
  rw [mzi_eq]
  constructor
  · rfl
  · decide

Conclusion "
`D1` is a *dark port*. Why? Next level.
"

end Game.Quantum
