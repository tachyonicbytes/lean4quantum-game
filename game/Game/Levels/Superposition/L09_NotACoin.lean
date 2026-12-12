import Game.Levels.Superposition.L08_HiddenCoin

World "Superposition"
Level 9
Title "Not a coin"

namespace Game.Quantum

Introduction "
A *mixture* is a list of states, one of which was secretly prepared; its weight for an
outcome is the sum over the list. The hidden coin is `coin = [ket0, ket1]`, and
`mixW1X coin` is its total weight for outcome `−` in the `X` basis.

Prove that the coin gives `−` sometimes, while `|+⟩` never does. Their different
`X`-basis statistics distinguish the two preparations. A single outcome `+` is
compatible with either preparation; an outcome `−` rules out `|+⟩`.

For the second half, remember `plus_X_certain : w1X plus = 0 ∧ w0X plus ≠ 0`.
If `h : P ∧ Q`, then `h.1 : P` and `h.2 : Q`.
"

/-- `superposition_ne_hidden_coin : mixW1X coin ≠ 0 ∧ w1X plus = 0` -/
TheoremDoc Game.Quantum.superposition_ne_hidden_coin as "superposition_ne_hidden_coin" in "Superposition"

/-- `superposition_ne_hidden_coin : mixW1X coin ≠ 0 ∧ w1X plus = 0` -/
Statement superposition_ne_hidden_coin : mixW1X coin ≠ 0 ∧ w1X plus = 0 := by
  constructor
  · Hint "A concrete `≠`."
    decide
  · Hint "This is the first half of `plus_X_certain`: `exact plus_X_certain.1`."
    exact plus_X_certain.1

Conclusion "
In the `Z` basis the coin and `|+⟩` have the same statistics; in the `X` basis they
differ. A superposition is **not** ignorance about a hidden classical value.
"

NewDefinition Game.Quantum.Mixture Game.Quantum.coin Game.Quantum.mixW1X

end Game.Quantum
