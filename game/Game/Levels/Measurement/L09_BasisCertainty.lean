import Game.Levels.Measurement.L08_TotalProbability

World "Measurement"
Level 9
Title "Matching bases recover the bit"

namespace Game.Quantum

Introduction "Package the four familiar states uniformly. A Bool is a classical bit: false means 0, true means 1, and !bit flips it. basisState chooses a computational or Hadamard state. Prove once, for both bases and both bits, that the matching outcome is certain and the opposite outcome impossible."

/-- Matching bases recover the bit. -/
TheoremDoc Game.Quantum.matching_basis as "matching_basis" in "Measurement"

/-- Matching bases recover the bit. -/
Statement matching_basis (basis : Basis) (bit : Bool) :
    Prob (basisState basis bit) (basisState basis bit) 1 1 ∧
    Prob (basisState basis (!bit)) (basisState basis bit) 0 1 := by
  Hint "The basis and the bit each have two cases. Try `cases basis <;> cases bit <;> decide`."
  cases basis <;> cases bit <;> decide

Conclusion "BB84 will reuse this theorem to prove that matching bases produce no errors."

NewTactic cases
NewDefinition Bool Bool.false Bool.true Game.Quantum.Basis Game.Quantum.basisState
end Game.Quantum
