import Game.Levels.Measurement.L07_ProbSymm

World "Measurement"
Level 8
Title "The two outcomes exhaust the weight"

namespace Game.Quantum

Introduction "We store unnormalised amplitudes, so probabilities require division by the total weight. Before doing that, prove that the weights of the two computational outcomes add up to exactly that total. For a nonzero state, dividing both sides by this positive total makes the outcome probabilities sum to one.

The bracket with ket0 selects the first amplitude of q, and the bracket with ket1 selects the second. Their squared norms are exactly the two terms in normSqV q. Expand those definitions, then let simp remove the zero terms and read off the components."

/-- The two outcomes exhaust the weight. -/
TheoremDoc Game.Quantum.born_total as "born_total" in "Measurement"

/-- The two outcomes exhaust the weight. -/
Statement born_total (q : Qubit) : born ket0 q + born ket1 q = normSqV q := by
  Hint "Expand `born` and `bracket`, the basis vectors `ket0` and `ket1`, and the weight definitions `normSqV`, `w0`, `w1`, `conj`, and `normSq`. Then simplify."
  Hint (hidden := true) "Start with `unfold born bracket ket0 ket1 normSqV w0 w1 conj normSq`."
  unfold born bracket ket0 ket1 normSqV w0 w1 conj normSq
  Hint "The components are now explicit. Use `simp` to remove zero terms and simplify the amplitude operations."
  simp

Conclusion "This is probability conservation in our integer model: the two outcomes account for all the weight."


end Game.Quantum
