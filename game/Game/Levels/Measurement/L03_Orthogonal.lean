import Game.Levels.Measurement.L02_WhyConj

World "Measurement"
Level 3
Title "Orthogonal means distinguishable"

namespace Game.Quantum

Introduction "
`|+⟩` and `|−⟩` are orthogonal: `⟨+|−⟩ = 0`. So `|−⟩` never passes the test
*are you `+`?* and always passes *are you `−`?*. Orthogonal states can be told apart
perfectly.
"

/-- `plus_minus_orthogonal : bracket plus minus = 0 ∧ Prob plus minus 0 1 ∧ Prob minus minus 1 1` -/
TheoremDoc Game.Quantum.plus_minus_orthogonal as "plus_minus_orthogonal" in "Measurement"

/-- `plus_minus_orthogonal : bracket plus minus = 0 ∧ Prob plus minus 0 1 ∧ Prob minus minus 1 1` -/
Statement plus_minus_orthogonal :
    bracket plus minus = 0 ∧ Prob plus minus 0 1 ∧ Prob minus minus 1 1 := by
  decide

Conclusion "
Probability `0/1` and `1/1`.
"

end Game.Quantum
