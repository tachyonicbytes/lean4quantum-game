import Game.Levels.BB84.L05_NoCloning

World "BB84"
Level 6
Title "Not even up to a scalar"

namespace Game.Quantum

Introduction "
Maybe the cloner is right *up to a scalar*, which would be physically the same state?
`SameRay s t` says that `s` and `t` are multiples of each other: all 2×2 cross products of
their amplitudes agree.

Show that the cloner fails even in this weak sense, for `|+⟩` and for `|−⟩`.
"

/-- `no_cloning_ray` -/
TheoremDoc Game.Quantum.no_cloning_ray as "no_cloning_ray" in "BB84"

/-- `no_cloning_ray` -/
Statement no_cloning_ray :
    ¬ SameRay (cloneLinear plus) (perfectCopy plus) ∧
    ¬ SameRay (cloneLinear minus) (perfectCopy minus) := by
  decide

Conclusion "
Eve cannot copy the `X` basis states with a cloner that works on the `Z` basis. In fact
no device clones two non-orthogonal states.
"

NewDefinition Game.Quantum.SameRay

end Game.Quantum
