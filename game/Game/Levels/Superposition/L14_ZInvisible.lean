import Game.Levels.Superposition.L13_ZPlus

World "Superposition"
Level 14
Title "Invisible in Z"

namespace Game.Quantum

Introduction "
For every qubit `q`, the phase flip `Z` does not change the `Z`-basis statistics.
(In level 13 we saw that it can change the `X`-basis statistics completely.)

`w1 (Z q)` is by definition `normSq (-q.β)`, and we have `normSq_neg` from the Amplitudes world.
A theorem with arguments is used by applying it: `normSq_neg q.β` is a proof of
`normSq (-q.β) = normSq q.β`.
"

/-- `Z_invisible_in_Z : w0 (Z q) = w0 q ∧ w1 (Z q) = w1 q` -/
TheoremDoc Game.Quantum.Z_invisible_in_Z as "Z_invisible_in_Z" in "Superposition"

/-- `Z_invisible_in_Z : w0 (Z q) = w0 q ∧ w1 (Z q) = w1 q` -/
Statement Z_invisible_in_Z (q : Qubit) : w0 (Z q) = w0 q ∧ w1 (Z q) = w1 q := by
  constructor
  · Hint "`Z` does not touch `α`. This is true by definition."
    rfl
  · Hint "Try `exact normSq_neg q.β`."
    exact normSq_neg q.β

Conclusion "
The basis we choose determines whether a phase is visible.
"

end Game.Quantum
