import Game.Levels.Superposition.L07_Exact

World "Superposition"
Level 8
Title "The hidden coin"

namespace Game.Quantum

Introduction "
The skeptic says: *a qubit in `|+⟩` is secretly `|0⟩` or `|1⟩`, we just don't know
which.* If so, each hidden value would have to behave like `|+⟩`. But both of them give
outcome `−` in the `X` basis with nonzero weight, while `|+⟩` never does.

The goal `∀ q ∈ [ket0, ket1], w1X q ≠ 0` reads *for every `q` in the list
`[ket0, ket1]`, …*. `decide` could check it; here we write out the argument, using
two new tactics:

* `intro q hq` introduces the state `q` and the hypothesis `hq : q ∈ [ket0, ket1]`.
* `simp at hq` simplifies the hypothesis into `hq : q = ket0 ∨ q = ket1`
  (`simp` works on hypotheses too).
* `rcases hq with h | h` splits an *or* into two cases.

Finish the first goal before working on the second. In the code editor, each `·`
starts a branch: indent all the steps for that branch beneath it.
"

/-- `classical_branches : ∀ q ∈ [ket0, ket1], w1X q ≠ 0`

Each classical branch of the hidden coin gives outcome `−` in the `X` basis. -/
TheoremDoc Game.Quantum.classical_branches as "classical_branches" in "Superposition"

/-- `classical_branches : ∀ q ∈ [ket0, ket1], w1X q ≠ 0`

Each classical branch of the hidden coin gives outcome `−` in the `X` basis. -/
Statement classical_branches : ∀ q ∈ [ket0, ket1], w1X q ≠ 0 := by
  Hint "Start with `intro q hq`."
  intro q hq
  Hint "Look at the hypothesis `{hq}` in the context. Simplify it with `simp at {hq}`."
  simp at hq
  Hint "Now `{hq}` is an *or*. Split it with `rcases {hq} with h | h`."
  rcases hq with h | h
  · Hint "Here `{h} : {q} = ket0`. Use `rw [{h}]` to replace `{q}`."
    rw [h]
    Hint "We proved exactly this in level 6: `exact w1X_ket0`."
    exact w1X_ket0
  · Hint "Same idea: `rw [{h}]`, then the goal is concrete."
    rw [h]
    decide

Conclusion "
We have proved the statement by case analysis.

The step-by-step proof shows the structure of the argument, and `intro` and `rcases`
work for any goal, not only for computable ones.
"

NewTactic intro rcases

end Game.Quantum
