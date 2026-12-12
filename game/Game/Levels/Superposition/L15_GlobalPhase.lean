import Game.Levels.Superposition.L14_ZInvisible

World "Superposition"
Level 15
Title "Global phase is not physical"

namespace Game.Quantum

Introduction "
**Boss, part 1.** Multiplying *both* amplitudes by a phase `c` with `|c|² = 1`
(one of `1`, `−1`, `i`, `−i`, see `phases_normSq`) can change the vector. In this
exercise we prove that it leaves the `Z`-basis measurement weights unchanged.

We have the hypothesis `hc : normSq c = 1` and the theorem
`normSq_mul : normSq (c * z) = normSq c * normSq z`.
"

/-- `global_phase_invisible : normSq c = 1 → w0 (scale c q) = w0 q ∧ w1 (scale c q) = w1 q` -/
TheoremDoc Game.Quantum.global_phase_invisible as "global_phase_invisible" in "Superposition"

/-- `global_phase_invisible : normSq c = 1 → w0 (scale c q) = w0 q ∧ w1 (scale c q) = w1 q` -/
Statement global_phase_invisible (c : GInt) (hc : normSq c = 1) (q : Qubit) :
    w0 (scale c q) = w0 q ∧ w1 (scale c q) = w1 q := by
  Hint "Unfold `w0`, `w1` and `scale`."
  unfold w0 w1 scale
  Hint "Rewrite with `normSq_mul` (twice, once for each component), then with `hc`:
  `rw [normSq_mul, normSq_mul, hc]`."
  rw [normSq_mul, normSq_mul, hc]
  Hint "`1 * x = x` is a job for `simp`."
  simp

Conclusion "
We have proved that a global phase leaves the `Z`-basis weights unchanged. The same
principle applies in any measurement basis: each outcome amplitude depends linearly
on the prepared state, so multiplying the state by `c` multiplies every outcome
amplitude by `c`. Since `|c|² = 1`, their squared absolute values, and therefore the
measurement probabilities, remain unchanged.

For normalised pure states, we therefore identify vectors that differ only by a
global phase. Relative phases can affect measurement probabilities; a global phase
cannot.
"

end Game.Quantum
