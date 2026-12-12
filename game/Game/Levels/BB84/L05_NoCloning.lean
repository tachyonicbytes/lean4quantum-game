import Game.Levels.BB84.L04_Helstrom

World "BB84"
Level 5
Title "No-cloning"

namespace Game.Quantum

Introduction "
A cloner would turn `ψ ⊗ |0⟩` into `ψ ⊗ ψ`. Suppose it works on the basis:
`|0⟩|0⟩ ↦ |0⟩|0⟩` and `|1⟩|0⟩ ↦ |1⟩|1⟩`. Quantum mechanics is linear, so on
`α|0⟩ + β|1⟩` it *must* output `α|00⟩ + β|11⟩`. That is `cloneLinear`.

For `|+⟩` this is `|00⟩ + |11⟩`, which is the entangled state `afterRecord` from the
interferometer! But a true copy `perfectCopy plus = tensor plus plus` is a product
state. Prove they differ, using `tensor_detZero` and `afterRecord_entangled`.

Plan: `intro h`, `unfold perfectCopy at h`, get `detZero (tensor plus plus)` with
`have`, note that `cloneLinear plus = afterRecord` holds by `rfl`, rewrite, conclude.
"

/-- `no_cloning_plus : cloneLinear plus ≠ perfectCopy plus` -/
TheoremDoc Game.Quantum.no_cloning_plus as "no_cloning_plus" in "BB84"

/-- `no_cloning_plus : cloneLinear plus ≠ perfectCopy plus` -/
Statement no_cloning_plus : cloneLinear plus ≠ perfectCopy plus := by
  Hint "`intro h`"
  intro h
  Hint "`unfold perfectCopy at {h}`"
  unfold perfectCopy at h
  Hint "`have hp := tensor_detZero plus plus`"
  have hp := tensor_detZero plus plus
  Hint "`have hc : cloneLinear plus = afterRecord := rfl`"
  have hc : cloneLinear plus = afterRecord := rfl
  Hint "Rewrite `tensor plus plus` back into `cloneLinear plus`, and that into
  `afterRecord`: `rw [← {h}, {hc}] at {hp}`."
  rw [← h, hc] at hp
  exact afterRecord_entangled hp

Conclusion "
The cloner entangles instead of copying. But is the output perhaps the right state
*up to a scalar*?
"

NewDefinition Game.Quantum.cloneLinear Game.Quantum.perfectCopy

end Game.Quantum
