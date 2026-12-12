import Game.Levels.Measurement

World "BB84"
Level 1
Title "Telling |0⟩ from |+⟩"

namespace Game.Quantum

Introduction "
Alice sends `|0⟩` or `|+⟩`, each with probability `1/2`. They are *not* orthogonal,
so Bob cannot always tell which. How well can he do?

Strategy: measure in `Z`. On outcome `1` guess `|+⟩` (never wrong, since `|0⟩` never
gives `1`). On outcome `0` guess `|0⟩`. Its success probability is

`zStrategy = ½·P(0 | 0) + ½·P(1 | +)`.

Fractions are pairs `⟨num, den⟩` of type `Frac`, and `Frac.Eqv p q` says they are
equal as rational numbers. Show that the guess `|+⟩` is never wrong and that the success
probability is `3/4`.
"

/-- `z_strategy : born ket1 ket0 = 0 ∧ Frac.Eqv zStrategy ⟨3, 4⟩` -/
TheoremDoc Game.Quantum.z_strategy as "z_strategy" in "BB84"

/-- `z_strategy : born ket1 ket0 = 0 ∧ Frac.Eqv zStrategy ⟨3, 4⟩` -/
Statement z_strategy : born ket1 ket0 = 0 ∧ Frac.Eqv zStrategy ⟨3, 4⟩ := by
  Hint "Use constructor to separate the impossible outcome from the success probability. rfl proves the first; decide computes the fraction in the second."
  constructor
  · rfl
  · decide

Conclusion "
75%. Can Bob do better by measuring in a different basis?
"

NewDefinition Game.Quantum.Frac Game.Quantum.Frac.Eqv Game.Quantum.pr Game.Quantum.half
  Game.Quantum.zStrategy

end Game.Quantum
