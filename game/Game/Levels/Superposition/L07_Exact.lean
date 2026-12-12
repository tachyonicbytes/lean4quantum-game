import Game.Levels.Superposition.L06_Ket0InX

World "Superposition"
Level 7
Title "Reusing a theorem"

namespace Game.Quantum

Introduction "
Every theorem we prove can be reused. The tactic `exact t` closes the goal when `t`
proves *exactly* the goal.

Show that `H |0⟩` is a fair coin in the `Z` basis. After `rw [H_ket0]` the goal is
precisely the theorem `plus_Z_fifty_fifty` from level 3.
"

/-- `H_ket0_fifty_fifty : w0 (H ket0) = w1 (H ket0)` -/
TheoremDoc Game.Quantum.H_ket0_fifty_fifty as "H_ket0_fifty_fifty" in "Superposition"

/-- `H_ket0_fifty_fifty : w0 (H ket0) = w1 (H ket0)` -/
Statement H_ket0_fifty_fifty : w0 (H ket0) = w1 (H ket0) := by
  Hint "`rw [H_ket0]`"
  rw [H_ket0]
  Hint "Now `exact plus_Z_fifty_fifty`."
  exact plus_Z_fifty_fifty

Conclusion "
`rfl` or `decide` would also have worked here. For statements about arbitrary
qubits, reusing earlier results lets us avoid repeating their proofs.
"

NewTactic exact

end Game.Quantum
