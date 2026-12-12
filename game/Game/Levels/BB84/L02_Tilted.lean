import Game.Levels.BB84.L01_ZStrategy

World "BB84"
Level 2
Title "A tilted measurement"

namespace Game.Quantum

Introduction "
Measure instead in a tilted basis `m, m⊥`, where `perp (a, b) = (−b, a)`: guess `|0⟩`
on outcome `m` and `|+⟩` on outcome `m⊥`. Its success probability is `success m`.

The basis `m = (5, −2)`, tilted by about 22°, wins with probability
`99/116 ≈ 85.3%`, beating the `Z` strategy. `Frac.Lt p q` means `p < q`.
"

/-- `tilted_beats_Z` -/
TheoremDoc Game.Quantum.tilted_beats_Z as "tilted_beats_Z" in "BB84"

/-- `tilted_beats_Z` -/
Statement tilted_beats_Z :
    Frac.Eqv (success ⟨5, -2⟩) ⟨99, 116⟩ ∧ Frac.Lt zStrategy (success ⟨5, -2⟩) := by
  decide

Conclusion "
We next prove an upper bound on the success probability.
"

NewDefinition Game.Quantum.perp Game.Quantum.success Game.Quantum.Frac.Lt

end Game.Quantum
