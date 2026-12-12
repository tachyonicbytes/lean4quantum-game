import Game.Levels.Superposition.L11_XEigenBalanced

World "Superposition"
Level 12
Title "Relative phase is physical"

namespace Game.Quantum

Introduction "
`|+⟩ = (1, 1)` and `|−⟩ = (1, −1)` differ only by a sign on one amplitude, a
*relative phase*. In the `Z` basis they have the same statistics. In the `X` basis they
are opposite certainties. So the relative phase is a real, measurable difference.

The goal has three parts. `refine ⟨?_, ?_, ?_⟩` splits it into three goals at once:
each `?_` is a hole that becomes a goal.
"

/-- `relative_phase_physical : plus ≠ minus ∧ w1 plus = w1 minus ∧ w1X plus ≠ w1X minus` -/
TheoremDoc Game.Quantum.relative_phase_physical as "relative_phase_physical" in "Superposition"

/-- `relative_phase_physical : plus ≠ minus ∧ w1 plus = w1 minus ∧ w1X plus ≠ w1X minus` -/
Statement relative_phase_physical :
    plus ≠ minus ∧ w1 plus = w1 minus ∧ w1X plus ≠ w1X minus := by
  Hint "Use `refine ⟨?_, ?_, ?_⟩`."
  refine ⟨?_, ?_, ?_⟩
  · decide
  · rfl
  · decide

Conclusion "
Same `Z` statistics, different states, different `X` statistics.
"

NewTactic refine

end Game.Quantum
