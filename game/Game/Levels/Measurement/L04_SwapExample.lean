import Game.Levels.Measurement.L03_Orthogonal

World "Measurement"
Level 4
Title "Swapping bra and ket"

namespace Game.Quantum

Introduction "
Does it matter which state is the bra and which the ket? For `|+i⟩` and `|1⟩` the two
brackets are *different*: `⟨+i|1⟩ = −i` but `⟨1|+i⟩ = i`. Yet the Born weights, and
hence the probabilities, are the same.
"

/-- `swap_example : bracket plusI ket1 ≠ bracket ket1 plusI ∧ born plusI ket1 = born ket1 plusI` -/
TheoremDoc Game.Quantum.swap_example as "swap_example" in "Measurement"

/-- `swap_example : bracket plusI ket1 ≠ bracket ket1 plusI ∧ born plusI ket1 = born ket1 plusI` -/
Statement swap_example :
    bracket plusI ket1 ≠ bracket ket1 plusI ∧ born plusI ket1 = born ket1 plusI := by
  constructor
  · decide
  · rfl

Conclusion "
`−i` and `i` are conjugates of each other, and conjugation keeps the weight
(`normSq_conj`). The next levels turn this example into a theorem.
"

end Game.Quantum
