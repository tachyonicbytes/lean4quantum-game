import Game.Levels.Interferometer.L08_Entangled

World "Interferometer"
Level 9
Title "Products pass the test"

namespace Game.Quantum

Introduction "
For all qubits `p` and `c`, the product `tensor p c` satisfies `detZero`.

After unfolding, the goal is an equation between products of Gaussian integers,
`(p.α * c.α) * (p.β * c.β) = (p.α * c.β) * (p.β * c.α)`.
`grind` knows that Gaussian integers form a commutative ring, so we can apply it directly
without first using `simp`.
"

/-- `tensor_detZero : detZero (tensor p c)`

Every product state passes the determinant test. -/
TheoremDoc Game.Quantum.tensor_detZero as "tensor_detZero" in "Interferometer"

/-- `tensor_detZero : detZero (tensor p c)`

Every product state passes the determinant test. -/
Statement tensor_detZero (p c : Qubit) : detZero (tensor p c) := by
  Hint "`unfold detZero tensor`"
  unfold detZero tensor
  Hint "`grind`"
  grind

Conclusion "
`grind` used commutativity and associativity of multiplication in `GInt`.
"

end Game.Quantum
