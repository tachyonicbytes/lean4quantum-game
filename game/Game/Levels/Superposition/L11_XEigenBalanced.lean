import Game.Levels.Superposition.L10_XEigen

World "Superposition"
Level 11
Title "Every +1 eigenstate of X"

namespace Game.Quantum

Introduction "
Now a statement about an *arbitrary* qubit `q`, so `decide` and `rfl` are of no use:
there is nothing to compute.

**Claim.** If `X q = q`, then the two amplitudes of `q` are equal, so `q` is a multiple
of `|+⟩`.

The hypothesis `h : X q = q` is in the context. The theorem
`Qubit.ext_iff : p = q ↔ p.α = q.α ∧ p.β = q.β` says that two qubits are equal
exactly when their amplitudes are. Rewrite *in the hypothesis* with
`rw [Qubit.ext_iff] at h`.
"

/-- `X_eigen_balanced : X q = q → q.α = q.β`

Every `+1` eigenstate of `X` has equal amplitudes. -/
TheoremDoc Game.Quantum.X_eigen_balanced as "X_eigen_balanced" in "Superposition"

/-- `X_eigen_balanced : X q = q → q.α = q.β`

Every `+1` eigenstate of `X` has equal amplitudes. -/
Statement X_eigen_balanced (q : Qubit) (h : X q = q) : q.α = q.β := by
  Hint "Rewrite the hypothesis: `rw [Qubit.ext_iff] at h`."
  rw [Qubit.ext_iff] at h
  Hint "Now `h` is an *and*. Its second half `h.2 : (X q).β = q.β` says `q.α = q.β`,
  since `(X q).β` is by definition `q.α`. Try `exact h.2`."
  exact h.2

Conclusion "
`exact` accepts `h.2` even though its statement is written `(X q).β = q.β`: Lean
unfolds `(X q).β` to `q.α` by itself when comparing.
"

NewTheorem Game.Quantum.Qubit.ext_iff

end Game.Quantum
