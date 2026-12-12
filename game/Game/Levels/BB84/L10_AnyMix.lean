import Game.Levels.BB84.L09_TwentyFive

World "BB84"
Level 10
Title "Eve can't win by mixing"

namespace Game.Quantum

Introduction "
**Boss.** Maybe Eve does better by measuring in `Z` with some probability `p` and in
`X` with probability `1 − p`?

* On `X`-basis rounds she causes an error only when she measures in `Z`: error
  `p · errorGiven plus minus zBasis`.
* On `Z`-basis rounds she causes an error only when she measures in `X`: error
  `(1 − p) · errorGiven ket0 ket1 xBasis`.

Alice's basis is `Z` or `X` with probability `½` each. Show that the error rate is
`¼` **for every** `p = p.num / p.den`. Here `1 − p` is written `⟨p.den - p.num, p.den⟩`.

Use the wrong-basis halves of `eve_basis_errors .x false` and
`eve_basis_errors .z false`. After expanding Frac.Eqv, their equalities show the
weighted error is 1/4 without recomputing the Born probabilities.
For a physical mixing probability, take p.den > 0 and 0 ≤ p.num ≤ p.den;
the cross-multiplied identity below is algebraically valid even without those restrictions.
"

/-- `eve_any_mix` -/
TheoremDoc Game.Quantum.eve_any_mix as "eve_any_mix" in "BB84"

/-- `eve_any_mix` -/
Statement eve_any_mix (p : Frac) :
    Frac.Eqv (half * (p * errorGiven plus minus zBasis) +
              half * (⟨p.den - p.num, p.den⟩ * errorGiven ket0 ket1 xBasis))
             (half * half) := by
  Hint "Save `have hz := (eve_basis_errors .x false).2` and `have hx := (eve_basis_errors .z false).2`. The `.2` selects the wrong-basis error from each conjunction."
  Hint (hidden := true) "After saving the two results, use `simp [Frac.Eqv, half, basisVectors, otherBasis, basisState] at *`, then `grind`. This expands the fraction operations in both the hypotheses and the goal. The same recipe works if we saved the whole conjunctions."
  have hz := (eve_basis_errors .x false).2
  have hx := (eve_basis_errors .z false).2
  Hint "Use `simp [Frac.Eqv, half, basisVectors, otherBasis, basisState] at *`, then `grind`. Simplifying both the saved facts and the goal aligns the basis names and expands the fraction operations into integer arithmetic."
  simp [Frac.Eqv, half, basisVectors, otherBasis, basisState] at *
  grind

Conclusion "
Whatever strategy Eve picks, intercept-resend costs her a 25% error rate. She cannot
hide.
"

end Game.Quantum
