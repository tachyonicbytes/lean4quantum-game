import Game.Levels.Entanglement.L02_Bell

World "Entanglement"
Level 3
Title "Random, but together"

namespace Game.Quantum

Introduction "Alice and Bob each see a random bit, but their results agree. JointProb divides an outcome weight by the total weight, expressed by cross multiplication. Prove that 00 and 11 each have probability 1/2, while 01 and 10 are impossible. Use our Bell-amplitude theorem instead of expanding how the state was prepared."

/-- Random, but together. -/
TheoremDoc Game.Quantum.bell_correlations as "bell_correlations" in "Entanglement"

/-- Random, but together. -/
Statement bell_correlations :
    JointProb bell false false 1 2 ∧ JointProb bell true true 1 2 ∧
    JointProb bell false true 0 1 ∧ JointProb bell true false 0 1 := by
  Hint "Unfold JointProb, then rewrite the state using bell_amplitudes."
  unfold JointProb
  rw [bell_amplitudes]
  Hint "All four probabilities now compute: `decide`."
  decide

Conclusion "Correlation does not pick a secret definite outcome: the next lesson recalls why this is not a product of two pure states."

NewDefinition Game.Quantum.JointProb Game.Quantum.jointWeight Game.Quantum.normSqTwo
end Game.Quantum
