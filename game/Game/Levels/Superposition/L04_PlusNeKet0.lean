import Game.Levels.Superposition.L03_FiftyFifty

World "Superposition"
Level 4
Title "A new state"

namespace Game.Quantum

Introduction "
Is `|+⟩` just `|0⟩` in disguise? No: the goal `plus ≠ ket0` says they are different.

Remember: `rfl` only proves equalities, while `decide` evaluates any concrete
statement, including `≠`.
"

/-- `plus_ne_ket0 : plus ≠ ket0` -/
TheoremDoc Game.Quantum.plus_ne_ket0 as "plus_ne_ket0" in "Superposition"

/-- `plus_ne_ket0 : plus ≠ ket0` -/
Statement plus_ne_ket0 : plus ≠ ket0 := by
  Hint "Use `decide`."
  decide

Conclusion "
`decide` compared `(1, 1)` with `(1, 0)` and found them different.
"


end Game.Quantum
