import Game.Levels.BB84.L01_ZStrategy
import Game.Levels.BB84.L02_Tilted
import Game.Levels.BB84.L03_SqNonneg
import Game.Levels.BB84.L04_Helstrom
import Game.Levels.BB84.L05_NoCloning
import Game.Levels.BB84.L06_NoCloningRay
import Game.Levels.BB84.L07_NoEve
import Game.Levels.BB84.L08_EveWrongBasis
import Game.Levels.BB84.L09_TwentyFive
import Game.Levels.BB84.L10_AnyMix
import Game.Levels.BB84.L11_CatchingEve

World "BB84"
Title "BB84"

Introduction "
Quantum key distribution. Alice sends qubits, Bob measures them, and an eavesdropper
Eve tries to learn the key.

First we prove that Eve can neither read non-orthogonal states reliably (the Helstrom
bound) nor copy them (no-cloning). Then we compute the fingerprint her attack leaves in
the key, and how many checked bits it takes to catch her.
"
