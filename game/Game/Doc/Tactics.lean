import GameApi

/-! Tactic documentation shown in the inventory. Every tactic a level declares with
`NewTactic` / `OnlyTactic` needs a `TacticDoc` entry here (or a docstring of its own),
otherwise the build reports it as undocumented. -/

/-- Closes a goal `a = a` (or any goal true by definitional/computational
unfolding) by checking both sides reduce to the same normal form.

Example: `H ket0 = plus` is closed by `rfl`, because both sides compute to `⟨1, 1⟩`. -/
TacticDoc rfl

/-- `unfold f g h` replaces the names `f`, `g`, `h` in the goal by their definitions,
then tidies up: components of explicit pairs are read off, so `(0 + 1𝑖).re` becomes `0`.
It does no arithmetic and never closes a goal, even if both sides become identical:
we still need a separate step to finish the proof.

Operations on amplitudes are definitions too: `unfold GInt.mul` writes out every product
`z * w` as `(z.re * w.re - z.im * w.im) + (z.re * w.im + z.im * w.re)𝑖`, and likewise
`GInt.add`, `GInt.sub` and `GInt.neg` for `+`, `-` and negation.

`unfold f at h` does the same in the hypothesis `h`, and `unfold f at *` everywhere. -/
TacticDoc unfold

/-- `decide` closes a goal that is a *decidable* statement with no variables in it,
by evaluating it to `true`. It handles `=`, `≠`, `<`, `≤`, `¬`, `∧`, `∨` and even
`∀ x ∈ [a, b, c], …` over a concrete list.

It cannot prove statements about an arbitrary `q : Qubit`: there is nothing to evaluate. -/
TacticDoc decide

/-- `constructor` splits a goal `P ∧ Q` into two goals, `P` and `Q`.

Use `·` (typed `\.`) to focus on one goal at a time:
```
constructor
· proof of P
· proof of Q
``` -/
TacticDoc constructor

/-- `rw [h]` uses an equation `h : a = b` to replace every `a` in the goal by `b`.
`rw [← h]` rewrites right-to-left, replacing `b` by `a`.
`rw [h₁, h₂]` rewrites with several equations in turn, and `rw [h] at h'`
rewrites in the hypothesis `h'` instead of the goal.

After rewriting, `rw` tries `rfl`, so it often closes the goal by itself. -/
TacticDoc rw

/-- `intro x` introduces the variable of a goal `∀ x, P x`, or the hypothesis of a goal
`P → Q`. Since `a ≠ b` means `a = b → False`, `intro h` also turns a goal `a ≠ b` into
the goal `False` with the new hypothesis `h : a = b`.

`intro x hx` introduces two things at once, e.g. for `∀ x ∈ l, P x`. -/
TacticDoc intro

/-- `simp` simplifies the goal using a big list of known rewrite rules
(for instance `(a + b).re = a.re + b.re` or `1 * x = x`).

* `simp [h₁, h₂]` also uses the extra lemmas or definitions `h₁`, `h₂`.
* `simp at h` simplifies the hypothesis `h` instead of the goal. -/
TacticDoc simp

/-- `rcases h with h₁ | h₂` splits a hypothesis `h : P ∨ Q` into two cases:
one where `h₁ : P` and one where `h₂ : Q`.

`rcases h with ⟨h₁, h₂⟩` splits `h : P ∧ Q` into its two halves. -/
TacticDoc rcases

/-- `exact e` closes the goal when `e` is a proof of exactly the goal.

For example, if `h : P ∧ Q` then `exact h.1` proves `P` and `exact h.2` proves `Q`,
and `exact ⟨p, q⟩` proves `P ∧ Q` from `p : P` and `q : Q`. -/
TacticDoc exact

/-- `refine ⟨?_, ?_, ?_⟩` splits a goal `P ∧ Q ∧ R` into the three goals `P`, `Q`, `R`.
Every `?_` is a hole that becomes a new goal; we can also fill some holes right away,
as in `refine ⟨rfl, ?_, ?_⟩`. -/
TacticDoc refine

/-- `ext` proves an equality of structures (qubits, amplitudes, …) by proving that
all the components are equal. For two qubits it produces four goals:
the real and imaginary parts of `α` and of `β`.

The combinator `t₁ <;> t₂` runs `t₂` on *every* goal produced by `t₁`, so
`ext <;> simp <;> grind` treats all four components in one line. -/
TacticDoc ext

/-- `grind` is an automatic prover. Among other things it knows the algebra of
commutative rings, so it proves equations like `(a + b) * (a - b) = a * a - b * b`
for integers *and* for Gaussian integers, and it can combine hypotheses with linear
reasoning about `≤`.

Tip: `unfold` the definitions and `simp` first, so that `grind` sees plain arithmetic. -/
TacticDoc grind

/-- `have h : P := proof` adds a new hypothesis `h : P` to the context.
`have h := t` adds whatever `t` proves, e.g. `have h := tensor_detZero p c`.

The proof can be a tactic block: `have h : a = b := by grind`. -/
TacticDoc «have»

/-- `cases x` proves a statement by considering each constructor of x.
For a Bool, the cases are false and true; for Basis, they are z and x.
Use `<;>` to apply the next tactic in every case. -/
TacticDoc cases
