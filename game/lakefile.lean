import Lake
open Lake DSL

-- Pin the engine to the same release as Lean.
require GameServer from git
  "https://github.com/hhu-adam/GameServer.git" @ "v4.36.0"

/-! Disable player-facing linter warnings and allow enough resources for amplitude algebra. -/
package Game where
  leanOptions := #[
    ⟨`linter.all, false⟩,
    ⟨`pp.showLetValues, true⟩,
    ⟨`tactic.hygienic, false⟩,
    ⟨`maxHeartbeats, 8000000⟩,
    ⟨`maxRecDepth, 4000⟩]
  moreLeanArgs := #[
    "-Dtrace.debug=false"]
  moreServerOptions := #[
    ⟨`trace.debug, true⟩]

@[default_target]
lean_lib Game where
  -- GameApi provides authoring commands; the web server also needs the runtime.
  needs := #[`@GameServer/GameServer]
