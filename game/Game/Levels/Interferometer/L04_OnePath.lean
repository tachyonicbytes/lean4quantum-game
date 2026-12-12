import Game.Levels.Interferometer.L03_PathsCancel

World "Interferometer"
Level 4
Title "Which way did it go?"

namespace Game.Quantum

Introduction "
The skeptic's model: the photon *secretly* took one path, either `|0⟩` or `|1⟩`.
But either path alone reaches `D1` with nonzero weight after the second beam splitter.
Their model predicts that `D1` clicks; it never does.

We could prove this as in the *hidden coin* level, with `intro`, `simp at`, `rcases`.
But `decide` can check a `∀` over a concrete list all by itself.
"

/-- `one_path_model_fails : ∀ q ∈ [ket0, ket1], w1 (H q) ≠ 0` -/
TheoremDoc Game.Quantum.one_path_model_fails as "one_path_model_fails" in "Interferometer"

/-- `one_path_model_fails : ∀ q ∈ [ket0, ket1], w1 (H q) ≠ 0` -/
Statement one_path_model_fails : ∀ q ∈ [ket0, ket1], w1 (H q) ≠ 0 := by
  Hint "Try `decide`."
  decide

Conclusion "
The photon did not take one path. Did it take both? Let's put a detector on the
paths and find out.
"

end Game.Quantum
