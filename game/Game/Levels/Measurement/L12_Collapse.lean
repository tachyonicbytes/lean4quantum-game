import Game.Levels.Measurement.L11_ReverseUnbiased

World "Measurement"
Level 12
Title "Measurement disturbs"

namespace Game.Quantum

Introduction "
Measuring in `Z` with outcome `0` *projects* the state onto `|0⟩`: keep `α`, delete
`β`. That is `collapse0`.

Bob measures `|+⟩` in `Z` and gets `0`. Show that

1. had Alice sent `|−⟩`, the collapsed state would be exactly the same,
2. measuring the collapsed state in the `X` basis is now a coin flip, for `+` and
   for `−`.

The information about which `X` state Alice sent is **gone**.

`refine ⟨rfl, ?_, ?_⟩` fills the first part right away and leaves two goals, and
`<;> decide` handles both.
"

/-- `measurement_disturbs` -/
TheoremDoc Game.Quantum.measurement_disturbs as "measurement_disturbs" in "Measurement"

/-- `measurement_disturbs` -/
Statement measurement_disturbs :
    collapse0 plus = collapse0 minus ∧
    Prob plus (collapse0 plus) 1 2 ∧ Prob minus (collapse0 plus) 1 2 := by
  Hint "`refine ⟨rfl, ?_, ?_⟩ <;> decide`"
  refine ⟨rfl, ?_, ?_⟩ <;> decide

Conclusion "
And on outcome `1`? Next level.
"

NewDefinition Game.Quantum.collapse0

end Game.Quantum
