import Game.Levels.Superposition.L12_RelativePhase

World "Superposition"
Level 13
Title "The phase flip"

namespace Game.Quantum

Introduction "
The phase-flip gate is `Z (α, β) = (α, −β)`. It changes only the relative phase.

Show that `Z` turns `H ket0` into `H ket1`. We can rewrite with several theorems in
one go: `rw [H_ket0, H_ket1]`.
"

/-- `Z_plus : Z (H ket0) = H ket1`

The phase flip `Z` turns `|+⟩` into `|−⟩`. -/
TheoremDoc Game.Quantum.Z_plus as "Z_plus" in "Superposition"

/-- `Z_plus : Z (H ket0) = H ket1`

The phase flip `Z` turns `|+⟩` into `|−⟩`. -/
Statement Z_plus : Z (H ket0) = H ket1 := by
  Hint "Rewrite with `rw [H_ket0, H_ket1]`."
  rw [H_ket0, H_ket1]
  Hint "If the goal is still open, it is a computation."
  rfl

Conclusion "
A pure relative-phase change turned one state into a perfectly distinguishable one.
"

NewDefinition Game.Quantum.Z

end Game.Quantum
