import Game.Levels.Measurement.L09_BasisCertainty

World "Measurement"
Level 10
Title "Two mutually unbiased bases"

namespace Game.Quantum

Introduction "Every Hadamard state gives either computational outcome with probability one half. This single theorem captures all four combinations, rather than proving each probability again in the BB84 world."

/-- Two mutually unbiased bases. -/
TheoremDoc Game.Quantum.bases_unbiased as "bases_unbiased" in "Measurement"

/-- Two mutually unbiased bases. -/
Statement bases_unbiased (bit outcome : Bool) :
    Prob (basisState .z outcome) (basisState .x bit) 1 2 := by
  Hint "There are four pairs of bits. Check them with `cases bit <;> cases outcome <;> decide`."
  cases bit <;> cases outcome <;> decide

Conclusion "The Z and X bases are mutually unbiased. Next, reverse preparation and measurement without recomputing amplitudes."


end Game.Quantum
