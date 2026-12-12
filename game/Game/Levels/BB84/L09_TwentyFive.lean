import Game.Levels.BB84.L08_EveWrongBasis

World "BB84"
Level 9
Title "Average the disturbance we proved"

namespace Game.Quantum

Introduction "Eve chooses Z or X with equal probability. eveError is built from the actual Born probabilities. Use the conditional disturbance theorem we just proved to obtain (0 + 1/2)/2 = 1/4. The result holds for every basis and bit.

As in the previous exercise, decide is disabled so that we practise theorem reuse. Fraction operations still need simplification: unfold alone leaves nested numerators and denominators that grind cannot compute. Use simp on both the saved result and the goal before grind."

/-- Average the disturbance we proved. -/
TheoremDoc Game.Quantum.eve_25_percent as "eve_25_percent" in "BB84"

/-- Average the disturbance we proved. -/
Statement eve_25_percent (basis : Basis) (bit : Bool) :
    Frac.Eqv (eveError (basisState basis bit) (basisState basis (!bit))) ⟨1, 4⟩ := by
  Hint "Save both conditional error results: `have h := eve_basis_errors basis bit`."
  have h := eve_basis_errors basis bit
  Hint "Split `basis` into its two cases. Then `simp [Frac.Eqv, eveError, half, basisVectors, otherBasis] at *` expands the average and aligns h with the goal. Apply this simplification and then `grind` to both goals using `<;>`."
  Hint (hidden := true) "`cases basis <;> simp [Frac.Eqv, eveError, half, basisVectors, otherBasis] at * <;> grind`"
  cases basis <;>
    simp [Frac.Eqv, eveError, half, basisVectors, otherBasis] at * <;> grind

Conclusion "The 25% fingerprint follows from our earlier measurement and disturbance theorems. This is the ideal intercept-resend error rate, not a proof of full cryptographic security."

NewDefinition Game.Quantum.eveError
DisabledTactic decide
end Game.Quantum
