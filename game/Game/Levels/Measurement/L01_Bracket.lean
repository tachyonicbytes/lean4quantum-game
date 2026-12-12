import Game.Levels.Interferometer

World "Measurement"
Level 1
Title "Bras and kets"

namespace Game.Quantum

Introduction "
A general measurement asks a state `ψ` the question *are you `φ`?*. The answer is
governed by the **bracket**

`⟨φ|ψ⟩ = conj(φ.α)·ψ.α + conj(φ.β)·ψ.β`,

where `conj` is complex conjugation (`bracket φ ψ` in Lean). The probability of
the answer *yes* is the Born rule

`P(φ | ψ) = |⟨φ|ψ⟩|² / (‖φ‖² · ‖ψ‖²)`.

The numerator is `born φ ψ = normSq (bracket φ ψ)`. To stay in the integers,
`Prob φ ψ num den` states `P(φ | ψ) = num/den` cross-multiplied:
`den * born φ ψ = num * (normSqV φ * normSqV ψ)`.

Show that `⟨1|+⟩` is `1` (really `1/√2` before we dropped the normalisation), and that
the probability is `1/2`. Note that the amplitude is not the probability!
"

/-- `bracket_1_plus : bracket ket1 plus = 1 ∧ Prob ket1 plus 1 2` -/
TheoremDoc Game.Quantum.bracket_1_plus as "bracket_1_plus" in "Measurement"

/-- `bracket_1_plus : bracket ket1 plus = 1 ∧ Prob ket1 plus 1 2` -/
Statement bracket_1_plus : bracket ket1 plus = 1 ∧ Prob ket1 plus 1 2 := by
  Hint "Split the amplitude claim and the probability claim with constructor. The first is a computation; the second uses Prob."
  constructor
  · rfl
  · Hint "`unfold Prob` to see the equation, then it is a computation."
    unfold Prob
    rfl

Conclusion "
`2 · 1 = 1 · (1 · 2)`: the probability is `1/2`.
"

NewDefinition Game.Quantum.bracket Game.Quantum.born Game.Quantum.Prob

end Game.Quantum
