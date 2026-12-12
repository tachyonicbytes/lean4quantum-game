import Game.Levels.Superposition.L01_HKet0
import Game.Levels.Superposition.L02_HKet1
import Game.Levels.Superposition.L03_FiftyFifty
import Game.Levels.Superposition.L04_PlusNeKet0
import Game.Levels.Superposition.L05_Interference
import Game.Levels.Superposition.L06_Ket0InX
import Game.Levels.Superposition.L07_Exact
import Game.Levels.Superposition.L08_HiddenCoin
import Game.Levels.Superposition.L09_NotACoin
import Game.Levels.Superposition.L10_XEigen
import Game.Levels.Superposition.L11_XEigenBalanced
import Game.Levels.Superposition.L12_RelativePhase
import Game.Levels.Superposition.L13_ZPlus
import Game.Levels.Superposition.L14_ZInvisible
import Game.Levels.Superposition.L15_GlobalPhase
import Game.Levels.Superposition.L16_HH

World "Superposition"
Title "Superposition"

Introduction "
What is a superposition? Not a hidden coin, not *both at once*, but a definite state
whose behaviour depends on the basis we measure in.

In this world we prove that `|+⟩` is a new state, that interference rules
out hidden classical values, and that relative phases are physical while global phases
are not. New tactics: `constructor`, `rw`, `exact`, `intro`, `rcases`, `refine`.
"
