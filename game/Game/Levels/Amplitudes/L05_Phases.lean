import Game.Levels.Amplitudes.L04_INeOne

World "Amplitudes"
Level 5
Title "Phases"

namespace Game.Quantum

Introduction "
An amplitude `c` with `|c|² = 1` is called a **phase**. Multiplying by a phase
changes an amplitude but not its weight. The four phases among the Gaussian integers
are `1`, `−1`, `i` and `−i`.

The goal `∀ c ∈ [1, -1, I, -I], normSq c = 1` reads *for every `c` in the list
`[1, -1, I, -I]`, …*. The list is finite and concrete, so `decide` can check every
element.
"

/-- `phases_normSq : ∀ c ∈ [1, -1, I, -I], normSq c = 1`

The four phases all have weight `1`. -/
TheoremDoc Game.Quantum.phases_normSq as "phases_normSq" in "Amplitudes"

/-- `phases_normSq : ∀ c ∈ [1, -1, I, -I], normSq c = 1`

The four phases all have weight `1`. -/
Statement phases_normSq : ∀ c ∈ [1, -1, I, -I], normSq c = 1 := by
  Hint "`decide`"
  decide

Conclusion "
Phases will matter a lot: a phase on *one* amplitude of a qubit is physical, a phase on
*all* amplitudes is not. We will prove both in the next world.
"

end Game.Quantum
