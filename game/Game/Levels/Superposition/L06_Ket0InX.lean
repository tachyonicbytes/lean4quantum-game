import Game.Levels.Superposition.L05_Interference

World "Superposition"
Level 6
Title "Rewriting"

namespace Game.Quantum

Introduction "
What does `|0⟩` do in the `X` basis? Unfolding `w1X` turns the goal into a statement
about `H ket0`, and we already know `H_ket0 : H ket0 = plus`.

`rw [H_ket0]` replaces every `H ket0` in the goal by `plus`. Rewriting with theorems
we have already proved is a standard method in Lean.
"

/-- `w1X_ket0 : w1X ket0 ≠ 0`

`|0⟩` gives outcome `−` in the `X` basis with nonzero probability. -/
TheoremDoc Game.Quantum.w1X_ket0 as "w1X_ket0" in "Superposition"

/-- `w1X_ket0 : w1X ket0 ≠ 0`

`|0⟩` gives outcome `−` in the `X` basis with nonzero probability. -/
Statement w1X_ket0 : w1X ket0 ≠ 0 := by
  Hint "First `unfold w1X`."
  unfold w1X
  Hint "Now rewrite with `rw [H_ket0]`."
  rw [H_ket0]
  Hint "The goal is a concrete `≠` again."
  decide

Conclusion "
So measuring `|0⟩` in the `X` basis is a coin flip, exactly like measuring `|+⟩`
in the `Z` basis.
"

NewTactic rw

end Game.Quantum
