import Game.Levels.Measurement.L01_Bracket

World "Measurement"
Level 2
Title "Why the bra is conjugated"

namespace Game.Quantum

Introduction "
Why conjugate the bra at all? Take `|+i⟩ = (1, i)` (`plusI` in Lean). Without
conjugation, its overlap with itself would be `1·1 + i·i = 0`, as if the state were
orthogonal to itself. With conjugation it is `1 + (−i)·i = 2`, its squared length.

`noConj φ ψ = φ.α·ψ.α + φ.β·ψ.β` is the bracket without conjugation.
"

/-- `why_conjugate : noConj plusI plusI = 0 ∧ bracket plusI plusI = 2` -/
TheoremDoc Game.Quantum.why_conjugate as "why_conjugate" in "Measurement"

/-- `why_conjugate : noConj plusI plusI = 0 ∧ bracket plusI plusI = 2` -/
Statement why_conjugate : noConj plusI plusI = 0 ∧ bracket plusI plusI = 2 := by
  exact ⟨rfl, rfl⟩

Conclusion "
With complex amplitudes, `⟨ψ|ψ⟩ = ‖ψ‖²` needs the conjugate, for the same reason as
`mul_conj : z * conj z = normSq z + 0𝑖` in the Amplitudes world.
"

NewDefinition Game.Quantum.plusI Game.Quantum.noConj Game.Quantum.I

end Game.Quantum
