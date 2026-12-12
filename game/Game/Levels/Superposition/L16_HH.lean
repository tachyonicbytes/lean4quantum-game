import Game.Levels.Superposition.L15_GlobalPhase

World "Superposition"
Level 16
Title "H undoes itself"

namespace Game.Quantum

Introduction "
**Boss, part 2.** Our Hadamard gate omits the usual factor of `1/√2`. Applying it
twice therefore gives `H (H q) = 2 · q` for **every** qubit `q`.
With both normalisation factors included, the result is exactly `q`: the normalised
Hadamard is its own inverse.

`ext` works for qubits too: it produces one goal per component, the real and
imaginary parts of `α` and `β`, so four goals. `<;>` lets us apply the same tactics to all four goals.
"

/-- `H_H : H (H q) = scale 2 q`

The unnormalised Hadamard squares to twice the identity. -/
TheoremDoc Game.Quantum.H_H as "H_H" in "Superposition"

/-- `H_H : H (H q) = scale 2 q`

The unnormalised Hadamard squares to twice the identity. -/
Statement H_H (q : Qubit) : H (H q) = scale 2 q := by
  Hint "Unfold `H` and `scale` first."
  unfold H scale
  Hint "Now `ext <;> simp <;> grind`."
  ext <;> simp <;> grind

Conclusion "
We have completed the Superposition world.

We have shown that a superposition is not a hidden coin, that relative phases are
physical and global phases are not, and that the normalised Hadamard is its own
inverse. Next we study what happens when we send a photon through two Hadamards:
the interferometer.
"


end Game.Quantum
