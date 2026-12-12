import Game.Levels.Amplitudes.L05_Phases

World "Amplitudes"
Level 6
Title "Conjugation"

namespace Game.Quantum

Introduction "
Complex conjugation flips the sign of the imaginary part:
`conj (a + b𝑖) = a - b𝑖`. Conjugating twice returns the original amplitude.

This is a statement about an *arbitrary* `z`, so there is nothing to compute and
`decide` cannot help. Two new tactics:

* `ext` proves that two amplitudes are equal by proving that their real parts and their
  imaginary parts are equal: it produces two goals.
* `simp` simplifies a goal using many known rules, for instance
  `(conj z).re = z.re`, `(conj z).im = -z.im` and `-(-a) = a`.

Instead of solving both goals separately, write `ext <;> simp`: the combinator
`t₁ <;> t₂` runs `t₂` on *every* goal created by `t₁`.
"

/-- `conj_conj : conj (conj z) = z` -/
TheoremDoc Game.Quantum.conj_conj as "conj_conj" in "Amplitudes"

/-- `conj_conj : conj (conj z) = z` -/
Statement conj_conj (z : GInt) : conj (conj z) = z := by
  Hint "Try `ext`, then `simp` on each goal (or `ext <;> simp` in one go)."
  ext <;> simp

Conclusion "
`ext` + `simp` is how we compare amplitudes component by component.
"

NewTactic ext simp
NewDefinition Game.Quantum.conj

end Game.Quantum
