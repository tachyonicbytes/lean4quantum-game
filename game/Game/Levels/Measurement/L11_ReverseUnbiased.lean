import Game.Levels.Measurement.L10_Unbiased

World "Measurement"
Level 11
Title "Turn the Born rule around"

namespace Game.Quantum

Introduction "We already know the reverse experiment: bases_unbiased measures an X state in Z. The theorem prob_symm exchanges the prepared state and the tested state while preserving probability. Combine the two earned results to prove that a Z state also looks random in X."

/-- Turn the Born rule around. -/
TheoremDoc Game.Quantum.reverse_unbiased as "reverse_unbiased" in "Measurement"

/-- Turn the Born rule around. -/
Statement reverse_unbiased (bit outcome : Bool) :
    Prob (basisState .x outcome) (basisState .z bit) 1 2 := by
  Hint "Use prob_symm on the instance bases_unbiased outcome bit."
  Hint (hidden := true) "`exact prob_symm _ _ 1 2 (bases_unbiased outcome bit)`"
  exact prob_symm _ _ 1 2 (bases_unbiased outcome bit)

Conclusion "A previous general theorem saved four new calculations. Both directions of mutual unbiasedness are now available for Eve’s attack."


end Game.Quantum
