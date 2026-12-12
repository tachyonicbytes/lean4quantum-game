import Game.Levels.Amplitudes.L08_NormSqConj

World "Amplitudes"
Level 9
Title "Weight from conjugation"

namespace Game.Quantum

Introduction "
Complex conjugation connects amplitudes to weights: `z · conj z` is always real
and equals the weight `|z|²`:

`(a + b𝑖)(a − b𝑖) = a² + b²`.

Prove it for every `z`. Unfold `normSq` first, then compare the components with `ext`,
and let `simp` and `grind` do the rest: `ext <;> simp <;> grind`.
"

/-- `mul_conj : z * conj z = normSq z + 0𝑖` -/
TheoremDoc Game.Quantum.mul_conj as "mul_conj" in "Amplitudes"

/-- `mul_conj : z * conj z = normSq z + 0𝑖` -/
Statement mul_conj (z : GInt) : z * conj z = normSq z + 0𝑖 := by
  Hint "`unfold normSq`"
  unfold normSq
  Hint "`ext <;> simp <;> grind`"
  ext <;> simp <;> grind

Conclusion "
Remember this one. When we measure qubits, the *bra* `⟨φ|` will be the conjugate of the
*ket* `|φ⟩` for exactly this reason.
"

end Game.Quantum
