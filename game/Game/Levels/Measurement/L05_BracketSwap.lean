import Game.Levels.Measurement.L04_SwapExample

World "Measurement"
Level 5
Title "Swapping bra and ket"

namespace Game.Quantum

Introduction "
Swapping bra and ket conjugates the bracket: `⟨φ|ψ⟩ = conj ⟨ψ|φ⟩`.

Both sides are Gaussian integers, so prove that the components agree with `ext`.
"

/-- `bracket_swap : bracket φ ψ = conj (bracket ψ φ)` -/
TheoremDoc Game.Quantum.bracket_swap as "bracket_swap" in "Measurement"

/-- `bracket_swap : bracket φ ψ = conj (bracket ψ φ)` -/
Statement bracket_swap (φ ψ : Qubit) : bracket φ ψ = conj (bracket ψ φ) := by
  Hint "`unfold bracket`, then `ext <;> simp <;> grind`."
  unfold bracket
  ext <;> simp <;> grind

Conclusion "
For real amplitudes `conj` does nothing and the bracket is symmetric. In general it
is not, but…
"

end Game.Quantum
