import Game.Levels.BB84.L06_NoCloningRay

World "BB84"
Level 7
Title "BB84: reuse matching-basis certainty"

namespace Game.Quantum

Introduction "Alice and Bob keep rounds where their bases match. Measurement already proved certainty in that situation. The wrong outcome is the negated classical bit, !bit. Reuse the zero-error half of matching_basis; do not calculate the four states again."

/-- BB84: reuse matching-basis certainty. -/
TheoremDoc Game.Quantum.no_eve_no_errors as "no_eve_no_errors" in "BB84"

/-- BB84: reuse matching-basis certainty. -/
Statement no_eve_no_errors (basis : Basis) (bit : Bool) :
    Prob (basisState basis (!bit)) (basisState basis bit) 0 1 := by
  Hint "Take the second half of matching_basis basis bit."
  exact (matching_basis basis bit).2

Conclusion "The sifted key has no ideal errors without Eve. This follows from the earlier general probability theorem."


end Game.Quantum
