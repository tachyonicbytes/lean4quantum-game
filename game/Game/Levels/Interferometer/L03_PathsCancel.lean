import Game.Levels.Interferometer.L02_DarkPort

World "Interferometer"
Level 3
Title "Two paths cancel"

namespace Game.Quantum

Introduction "
After the first beam splitter the photon is in `|0⟩ + |1⟩`. At the second beam
splitter, the upper path `|0⟩` sends amplitude `(H ket0).β` towards `D1`, and the lower
path `|1⟩` sends amplitude `(H ket1).β`. By linearity, the total amplitude at `D1` is
their sum.

Show that this sum is zero. We know what `H ket0` and `H ket1` are.
"

/-- `paths_cancel_at_D1 : (H ket0).β + (H ket1).β = 0` -/
TheoremDoc Game.Quantum.paths_cancel_at_D1 as "paths_cancel_at_D1" in "Interferometer"

/-- `paths_cancel_at_D1 : (H ket0).β + (H ket1).β = 0` -/
Statement paths_cancel_at_D1 : (H ket0).β + (H ket1).β = 0 := by
  Hint "`rw [H_ket0, H_ket1]`"
  rw [H_ket0, H_ket1]
  rfl

Conclusion "
The upper path contributes `+1`, the lower path `−1`. They cancel: **destructive
interference**.
"

end Game.Quantum
