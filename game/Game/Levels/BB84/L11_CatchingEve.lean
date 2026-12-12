import Game.Levels.BB84.L10_AnyMix

World "BB84"
Level 11
Title "Catching Eve"

namespace Game.Quantum

Introduction "
Alice and Bob sacrifice some sifted bits and compare them publicly. Each checked bit
is correct with probability `3/4`, independently, so Eve survives `n` checks with
probability `survive n = (3/4)ⁿ`.

How many checks push Eve's chances below one in a million? Show that 48 are not
quite enough, but 49 are.
"

/-- `one_in_a_million : ¬ (3/4)⁴⁸ < 10⁻⁶ ∧ (3/4)⁴⁹ < 10⁻⁶` -/
TheoremDoc Game.Quantum.one_in_a_million as "one_in_a_million" in "BB84"

/-- `one_in_a_million : ¬ (3/4)⁴⁸ < 10⁻⁶ ∧ (3/4)⁴⁹ < 10⁻⁶` -/
Statement one_in_a_million :
    ¬ Frac.Lt (survive 48) ⟨1, 1000000⟩ ∧ Frac.Lt (survive 49) ⟨1, 1000000⟩ := by
  constructor
  · decide
  · decide

Conclusion "
We have completed the BB84 world.

We have progressed from `rfl` to the Helstrom bound and from `|+⟩` to quantum key distribution:

* superposition is not ignorance, and relative phase is physical,
* which-path records destroy interference through entanglement,
* non-orthogonal states cannot be read reliably, or copied,
* so any eavesdropper on BB84 leaves a fingerprint, and 49 checked bits are enough to
  catch intercept-resend with probability above 99.9999%.
"

NewDefinition Game.Quantum.survive

end Game.Quantum
