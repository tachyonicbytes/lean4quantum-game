import GameApi
import Game.Support.Quantum

/-! Inventory docs for unlocked lemmas. Use fully qualified names, display names and categories. -/

/-- `Qubit.ext_iff : p = q ↔ p.α = q.α ∧ p.β = q.β`

Two qubits are equal exactly when both amplitudes are equal.
`rw [Qubit.ext_iff] at h` turns `h : p = q` into `h : p.α = q.α ∧ p.β = q.β`. -/
TheoremDoc Game.Quantum.Qubit.ext_iff as "Qubit.ext_iff" in "Superposition"

/-- `Int.neg_mul_neg (a b : Int) : -a * -b = a * b` -/
TheoremDoc Int.neg_mul_neg as "Int.neg_mul_neg" in "Int"

/-- `Int.add_comm (a b : Int) : a + b = b + a` -/
TheoremDoc Int.add_comm as "Int.add_comm" in "Int"

/-- `Int.mul_comm (a b : Int) : a * b = b * a` -/
TheoremDoc Int.mul_comm as "Int.mul_comm" in "Int"

/-- `Int.le_total (a b : Int) : a ≤ b ∨ b ≤ a` -/
TheoremDoc Int.le_total as "Int.le_total" in "Int"

/-- `Int.mul_nonneg : 0 ≤ a → 0 ≤ b → 0 ≤ a * b` -/
TheoremDoc Int.mul_nonneg as "Int.mul_nonneg" in "Int"

/-- `Int.mul_nonneg_of_nonpos_of_nonpos : a ≤ 0 → b ≤ 0 → 0 ≤ a * b` -/
TheoremDoc Int.mul_nonneg_of_nonpos_of_nonpos as "Int.mul_nonneg_of_nonpos_of_nonpos" in "Int"
