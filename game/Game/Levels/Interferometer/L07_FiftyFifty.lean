import Game.Levels.Interferometer.L06_Record

World "Interferometer"
Level 7
Title "The record destroys interference"

namespace Game.Quantum

Introduction "
Now finish the interferometer: `withDetector = H₁ afterRecord`.

With the record in place, the dark port lights up: `D0` and `D1` click equally often.

Unfold `withDetector` and rewrite with `afterRecord_state` to make the state explicit.
"

/-- `detector_fifty_fifty : pD0 withDetector = pD1 withDetector ∧ pD1 withDetector ≠ 0` -/
TheoremDoc Game.Quantum.detector_fifty_fifty as "detector_fifty_fifty" in "Interferometer"

/-- `detector_fifty_fifty : pD0 withDetector = pD1 withDetector ∧ pD1 withDetector ≠ 0` -/
Statement detector_fifty_fifty : pD0 withDetector = pD1 withDetector ∧ pD1 withDetector ≠ 0 := by
  Hint "`unfold withDetector`"
  unfold withDetector
  Hint "`rw [afterRecord_state]`"
  rw [afterRecord_state]
  constructor
  · rfl
  · decide

Conclusion "
Knowing the path destroys the interference. Nobody even has to *look* at the chip:
the record existing is enough.
"

NewDefinition Game.Quantum.withDetector

end Game.Quantum
