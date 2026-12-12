import Game.Levels.Superposition.L09_NotACoin

World "Superposition"
Level 10
Title "Both at once?"

namespace Game.Quantum

Introduction "
People say `|+⟩` is *both `0` and `1` at once*. That is basis talk. From the point of
view of the bit-flip gate `X (α, β) = (β, α)`, the state `|+⟩` is perfectly definite:
`X` leaves it unchanged (eigenvalue `+1`). And `|−⟩` is flipped to `−1` times itself
(eigenvalue `−1`).

`scale c q` multiplies both amplitudes of `q` by `c`.

Instead of `constructor`, we can build an *and* directly: `exact ⟨p, q⟩` proves
`P ∧ Q` from proofs `p : P` and `q : Q`. Type `⟨` and `⟩` as `\\<` and `\\>`.
"

/-- `X_eigenstates : X plus = plus ∧ X minus = scale (-1) minus` -/
TheoremDoc Game.Quantum.X_eigenstates as "X_eigenstates" in "Superposition"

/-- `X_eigenstates : X plus = plus ∧ X minus = scale (-1) minus` -/
Statement X_eigenstates : X plus = plus ∧ X minus = scale (-1) minus := by
  Hint "Both halves are computations. Try `exact ⟨rfl, rfl⟩`."
  exact ⟨rfl, rfl⟩

Conclusion "
`|+⟩` and `|−⟩` are the eigenstates of `X`. Conversely `|0⟩` is *not* an eigenstate of
`X`, so from `X`'s point of view it is `|0⟩` that is the superposition.
"

NewDefinition Game.Quantum.X Game.Quantum.scale

end Game.Quantum
