import Game.Levels.Amplitudes
import Game.Levels.Superposition
import Game.Levels.Interferometer
import Game.Levels.Measurement
import Game.Levels.BB84
import Game.Levels.Entanglement

Title "The Quantum Computing Game"
Introduction "Welcome to the Introduction to Quantum Computing game.
We begin with **Amplitudes**, learning the basic tactics on complex numbers. We then
study **Superposition** and the **Interferometer**, followed by the rules of
**Measurement**. From there, we can explore **BB84** for state discrimination,
no-cloning and quantum key distribution, or follow the familiar Bell pair into
**Entanglement** and superdense coding. Each world builds on results we have
already proved."


Info "The Quantum Computing Game.

Built on the [lean4game](https://github.com/leanprover-community/lean4game)
engine (the same engine behind the Natural Number Game).

The game uses plain Lean 4 (no Mathlib). Amplitudes are Gaussian integers and
states are unnormalised, so every concrete fact can be computed exactly."

Languages "en"
CaptionShort "Quantum Computing Game"
CaptionLong "Learn quantum computing by proving it. Explore interference, measurement, BB84 and superdense coding through 74 exercises that build on earlier results. We introduce Lean tactics and exact complex arithmetic as we need them."
Prerequisites "No prior quantum computing or Lean experience required. Familiarity with basic algebra is helpful."

Dependency Measurement → BB84
Dependency Measurement → Entanglement

MakeGame
