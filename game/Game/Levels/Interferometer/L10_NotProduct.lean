import Game.Levels.Interferometer.L09_TensorDetZero

World "Interferometer"
Level 10
Title "No photon state, no chip state"

namespace Game.Quantum

Introduction "
Put the last two levels together: `afterRecord` is **not** a product state. There is
no photon state `p` and chip state `c` with `tensor p c = afterRecord`. After the
record, the photon cannot be described by a standalone pure-state vector. Its reduced state is mixed.

Plan:

1. `intro p c h` introduces `p`, `c` and `h : tensor p c = afterRecord`, and the goal
   `False`.
2. `have hd := tensor_detZero p c` adds `hd : detZero (tensor p c)` to the context.
3. `rw [h] at hd` turns it into `hd : detZero afterRecord`.
4. `afterRecord_entangled : ¬ detZero afterRecord` is a function that takes a proof of
   `detZero afterRecord` and produces `False`. So `exact afterRecord_entangled hd`.
"

/-- `record_not_product : ∀ p c : Qubit, tensor p c ≠ afterRecord` -/
TheoremDoc Game.Quantum.record_not_product as "record_not_product" in "Interferometer"

/-- `record_not_product : ∀ p c : Qubit, tensor p c ≠ afterRecord` -/
Statement record_not_product : ∀ p c : Qubit, tensor p c ≠ afterRecord := by
  Hint "`intro p c h`"
  intro p c h
  Hint "`have hd := tensor_detZero {p} {c}`"
  have hd := tensor_detZero p c
  Hint "`rw [{h}] at {hd}`"
  rw [h] at hd
  Hint "`exact afterRecord_entangled {hd}`"
  exact afterRecord_entangled hd

Conclusion "
A proof by contradiction, without ever saying the word. `¬ P` is just `P → False`.
"

NewTactic «have»

end Game.Quantum
