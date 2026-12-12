import Game.Levels.BB84.L07_NoEve

World "BB84"
Level 8
Title "Build Eve’s error from the Born rule"

namespace Game.Quantum

Introduction "Eve measures and resends. errorGiven sums P(e|Alice) times P(wrong|e) over her two outcomes. For each of Alice's bases, there are four cross-basis factors: two for Eve's measurement and two for Bob's wrong outcome. Reuse bases_unbiased and reverse_unbiased to collect these facts for both bases. The right basis causes no error; the wrong one causes error 1/2.

This level practises reusing measurement theorems, so decide is disabled. Save the probability facts with have, then unfold Prob and simplify the fraction bookkeeping before using grind. Fractions keep their raw numerators and denominators, so Frac.Eqv compares them by cross multiplication. Optional hints give the longer simplification commands."

/-- Build Eve’s error from the Born rule. -/
TheoremDoc Game.Quantum.eve_basis_errors as "eve_basis_errors" in "BB84"

/-- Build Eve’s error from the Born rule. -/
Statement eve_basis_errors (basis : Basis) (bit : Bool) :
    Frac.Eqv (errorGiven (basisState basis bit) (basisState basis (!bit))
      (basisVectors basis)) ⟨0, 1⟩ ∧
    Frac.Eqv (errorGiven (basisState basis bit) (basisState basis (!bit))
      (basisVectors (otherBasis basis))) half := by
  Hint "Start with matching-basis certainty: `have hcorrect := no_eve_no_errors basis bit`."
  have hcorrect := no_eve_no_errors basis bit
  Hint "Collect all four `bases_unbiased` instances: use `false` and `true` for the prepared X bit, and `bit` and `!bit` for the tested Z outcome. Save each fact with `have`."
  Hint (hidden := true) "Save the four facts with:
```
have hz0 := bases_unbiased false (!bit)
have hz1 := bases_unbiased true (!bit)
have hz0' := bases_unbiased false bit
have hz1' := bases_unbiased true bit
```"
  have hz0 := bases_unbiased false (!bit)
  have hz1 := bases_unbiased true (!bit)
  have hz0' := bases_unbiased false bit
  have hz1' := bases_unbiased true bit
  Hint "Collect the reverse direction too: `reverse_unbiased bit false`, `reverse_unbiased bit true`, `reverse_unbiased (!bit) false`, and `reverse_unbiased (!bit) true`. Together these eight facts cover Eve's measurement and Bob's wrong outcome for either Alice basis."
  Hint (hidden := true) "Save these as `have hx0 := reverse_unbiased bit false`, `have hx1 := reverse_unbiased bit true`, `have hx0' := reverse_unbiased (!bit) false`, and `have hx1' := reverse_unbiased (!bit) true`."
  have hx0 := reverse_unbiased bit false
  have hx1 := reverse_unbiased bit true
  have hx0' := reverse_unbiased (!bit) false
  have hx1' := reverse_unbiased (!bit) true
  Hint "Use `unfold Prob at *`, then split both inputs with `cases basis <;> cases bit`. Simplify the definitions in the hypotheses and goal before calling `grind`."
  Hint (hidden := true) "After `unfold Prob at *`, the bookkeeping is:
```
cases basis <;> cases bit <;>
  simp [Frac.Eqv, errorGiven, basisVectors, otherBasis, basisState,
    zBasis, xBasis, fsum, pr, half, normSqV, w0, w1, normSq,
    ket0, ket1, plus, minus] at * <;> grind
```"
  unfold Prob at *
  cases basis <;> cases bit <;>
    simp [Frac.Eqv, errorGiven, basisVectors, otherBasis, basisState,
      zBasis, xBasis, fsum, pr, half, normSqV, w0, w1, normSq,
      ket0, ket1, plus, minus] at * <;> grind

Conclusion "The conditional error model has now been derived from measurement probabilities, for either Alice basis and either bit."

NewDefinition Game.Quantum.errorGiven Game.Quantum.zBasis Game.Quantum.xBasis Game.Quantum.fsum Game.Quantum.basisVectors Game.Quantum.otherBasis
DisabledTactic decide
end Game.Quantum
