import Game.Levels.Interferometer.L12_OceanZ

World "Interferometer"
Level 13
Title "The ocean doesn't help"

namespace Game.Quantum

Introduction "
Combine both: phase-kick the chip, then flip it. The `D1` rate is still unchanged.

No unfolding needed: `rw` with the two previous theorems, in the right order.
"

/-- `ocean_changes_nothing : pD1 (H₁ (X₂ (Z₂ s))) = pD1 (H₁ s)` -/
TheoremDoc Game.Quantum.ocean_changes_nothing as "ocean_changes_nothing" in "Interferometer"

/-- `ocean_changes_nothing : pD1 (H₁ (X₂ (Z₂ s))) = pD1 (H₁ s)` -/
Statement ocean_changes_nothing (s : Two) : pD1 (H₁ (X₂ (Z₂ s))) = pD1 (H₁ s) := by
  Hint "Which pattern matches the goal: `pD1 (H₁ (X₂ ?))` or `pD1 (H₁ (Z₂ ?))`?
  Try `rw [ocean_X, ocean_Z]`."
  rw [ocean_X, ocean_Z]

Conclusion "
Whatever happens to the chip afterwards, the photon's statistics stay the same.
Interference does not come back. (It *can* come back with a *quantum eraser*, which
acts on photon and chip together, but that is another story.)
"

end Game.Quantum
