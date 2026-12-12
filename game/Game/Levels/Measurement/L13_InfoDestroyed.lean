import Game.Levels.Measurement.L12_Collapse

World "Measurement"
Level 13
Title "The information is gone"

namespace Game.Quantum

Introduction "
Measuring in `Z` with outcome `1` keeps only `β`: that is `collapse1`.

On outcome `1`, `|+⟩` collapses to `(0, 1)` and `|−⟩` to `(0, −1)`. These differ only by
the global phase `−1`:

`collapse1 minus = scale (-1) (collapse1 plus)`.

So no later measurement can tell them apart. We can prove it with our theorem from the
Superposition world:

`global_phase_invisible (c : GInt) (hc : normSq c = 1) (q : Qubit) :
w0 (scale c q) = w0 q ∧ w1 (scale c q) = w1 q`.

It takes three arguments: the phase `c`, a proof that `normSq c = 1`, and the qubit `q`.
For `c = -1` the proof of `normSq (-1) = 1` is just `rfl`.
"

/-- `info_destroyed : w0 (collapse1 minus) = w0 (collapse1 plus) ∧ w1 (collapse1 minus) = w1 (collapse1 plus)` -/
TheoremDoc Game.Quantum.info_destroyed as "info_destroyed" in "Measurement"

/-- `info_destroyed : w0 (collapse1 minus) = w0 (collapse1 plus) ∧ w1 (collapse1 minus) = w1 (collapse1 plus)` -/
Statement info_destroyed :
    w0 (collapse1 minus) = w0 (collapse1 plus) ∧ w1 (collapse1 minus) = w1 (collapse1 plus) := by
  Hint "`have h : collapse1 minus = scale (-1) (collapse1 plus) := rfl`"
  have h : collapse1 minus = scale (-1) (collapse1 plus) := rfl
  Hint "`rw [{h}]`"
  rw [h]
  Hint "`exact global_phase_invisible (-1) rfl (collapse1 plus)`"
  exact global_phase_invisible (-1) rfl (collapse1 plus)

Conclusion "
Measuring in the wrong basis destroys the information, for good.

We have completed the Measurement world. Next: what this means for
cryptography.
"

NewDefinition Game.Quantum.collapse1

end Game.Quantum
