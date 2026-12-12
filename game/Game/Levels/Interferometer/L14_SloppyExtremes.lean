import Game.Levels.Interferometer.L13_OceanBoth

World "Interferometer"
Level 14
Title "The sloppy detector"

namespace Game.Quantum

Introduction "
A real detector may be *sloppy*: the upper path writes some chip state `u`, the lower
path writes `v`, and they need not be orthogonal. After recombining, the state is
`|0⟩⊗(u + v) + |1⟩⊗(u − v)`, so

* `sD0 u v = ‖u + v‖²` is the `D0` weight,
* `sD1 u v = ‖u − v‖²` is the `D1` weight,

where `normSqV u = w0 u + w1 u` is the squared length, built from `vadd` and `vsub`.
`overlapRe u v` is the real part of the inner product `⟨u|v⟩`.

Check the two extremes: no record at all (`u = v`) keeps `D1` dark; a perfect record
(orthogonal chip states) gives 50/50.
"

/-- `sloppy_extremes : sD1 ket0 ket0 = 0 ∧ overlapRe ket0 ket1 = 0 ∧ sD0 ket0 ket1 = sD1 ket0 ket1` -/
TheoremDoc Game.Quantum.sloppy_extremes as "sloppy_extremes" in "Interferometer"

/-- `sloppy_extremes : sD1 ket0 ket0 = 0 ∧ overlapRe ket0 ket1 = 0 ∧ sD0 ket0 ket1 = sD1 ket0 ket1` -/
Statement sloppy_extremes :
    sD1 ket0 ket0 = 0 ∧ overlapRe ket0 ket1 = 0 ∧ sD0 ket0 ket1 = sD1 ket0 ket1 := by
  Hint "Everything is concrete. `decide` or `exact ⟨rfl, rfl, rfl⟩`."
  decide

Conclusion "
And in between?
"

NewDefinition Game.Quantum.sD0 Game.Quantum.sD1 Game.Quantum.normSqV Game.Quantum.vadd
  Game.Quantum.vsub Game.Quantum.overlapRe Game.Quantum.conj

end Game.Quantum
