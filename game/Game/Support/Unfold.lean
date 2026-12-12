import Game.Support.UnfoldAttr

/-! Game `unfold`: apply operator bridges, run core `unfold`, then reduce projections
and beta-redexes with lemma-free `dsimp`. This tidies structure literals without
arithmetic or closing goals. Syntax and inventory keyword remain `unfold`. -/

namespace Game.Quantum
open Lean Meta Elab Tactic

syntax (name := unfoldGame) (priority := high)
  "unfold" (ppSpace colGt ident)+ (Lean.Parser.Tactic.location)? : tactic

/-- Run `dsimp` with exactly the given lemmas (none: only projections and beta). -/
def dsimpWith (lemmas : Array Name) (e : Expr) : MetaM Expr := do
  let mut thms : SimpTheorems := {}
  for n in lemmas do
    thms ← thms.addConst n
  let ctx ← Simp.mkContext (simpTheorems := #[thms]) (congrTheorems := ← getSimpCongrTheorems)
  return (← Meta.dsimp e ctx).1

/-- The `@[game_unfold]` rules whose right-hand side is an application of `c`. -/
def opRules (c : Name) : MetaM (Array Name) := do
  let some ext ← getSimpExtension? `game_unfold | return #[]
  let names := (← ext.getTheorems).lemmaNames.fold (init := #[]) fun acc o =>
    match o with
    | .decl n .. => acc.push n
    | _ => acc
  names.filterM fun n => do
    forallTelescope (← getConstInfo n).type fun _ b =>
      pure (b.appArg!.getAppFn.isConstOf c)

/-- Apply `f` to the goal or hypotheses named by the location, without closing anything. -/
def atLocation (loc : Syntax) (f : Expr → MetaM Expr) : TacticM Unit :=
  withLocation (expandOptLocation loc)
    (atLocal := fun h => liftMetaTactic1 fun g => do
      g.replaceLocalDeclDefEq h (← f (← h.getType)))
    (atTarget := liftMetaTactic1 fun g => do
      g.replaceTargetDefEq (← f (← g.getType)))
    (failed := fun _ => pure ())

@[tactic unfoldGame] def evalUnfoldGame : Tactic := fun stx => do
  let mut rules := #[]
  for id in stx[1].getArgs do
    rules := rules ++ (← opRules (← realizeGlobalConstNoOverloadWithInfo id))
  unless rules.isEmpty do
    atLocation stx[2] (dsimpWith rules)
  -- No info nodes for the inner call: the infoview would show its (untidied) goal, since
  -- it has the same source range as the whole tactic.
  withEnableInfoTree false <| evalTactic (stx.setKind ``Lean.Parser.Tactic.unfold)
  atLocation stx[2] (dsimpWith #[])

end Game.Quantum
