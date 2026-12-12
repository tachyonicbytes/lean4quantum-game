import Lean

/-- Rewrite rules `op x y = f x y` (by `rfl`) that let the game's `unfold f` reach a
definition `f` that only appears in the goal through an operator such as `*`. -/
register_simp_attr game_unfold
