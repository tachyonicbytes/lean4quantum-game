import Game.Support.Entanglement
import GameApi
import Game.Support.Quantum

/-! Inventory display names and docs for support definitions. Keep shared descriptions in sync. -/

/-- A Gaussian integer `a + b𝑖`, with real part `a` and imaginary part `b` integers
(fields `re` and `im`). Type `𝑖` as `\\Mii`. These are the amplitudes of the game. Two
Gaussian integers are equal when both their components are equal (that is what the
`ext` tactic uses). -/
DefinitionDoc Game.Quantum.GInt as "GInt" in "Amplitudes"

/-- The imaginary unit `I = 0 + 1𝑖`, with `I * I = -1`. -/
DefinitionDoc Game.Quantum.I as "I" in "Amplitudes"

/-- Multiplication of Gaussian integers, `(a + b𝑖)(c + d𝑖) = (ac - bd) + (ad + bc)𝑖`.
`unfold GInt.mul` writes out every product `z * w` in the goal this way. -/
DefinitionDoc Game.Quantum.GInt.mul as "GInt.mul" in "Amplitudes"

/-- Addition of Gaussian integers, `(a + b𝑖) + (c + d𝑖) = (a + c) + (b + d)𝑖`.
`unfold GInt.add` writes out every sum `z + w` in the goal this way. -/
DefinitionDoc Game.Quantum.GInt.add as "GInt.add" in "Amplitudes"

/-- Subtraction of Gaussian integers, `(a + b𝑖) - (c + d𝑖) = (a - c) + (b - d)𝑖`.
`unfold GInt.sub` writes out every difference `z - w` in the goal this way. -/
DefinitionDoc Game.Quantum.GInt.sub as "GInt.sub" in "Amplitudes"

/-- Negation of Gaussian integers, `-(a + b𝑖) = -a + (-b)𝑖`.
`unfold GInt.neg` writes out every negation `-z` in the goal this way. -/
DefinitionDoc Game.Quantum.GInt.neg as "GInt.neg" in "Amplitudes"

/-- The squared absolute value `|z|² = re² + im²` of a Gaussian integer. -/
DefinitionDoc Game.Quantum.normSq as "normSq" in "Amplitudes"

/-- Complex conjugation `re + im·i ↦ re - im·i`. -/
DefinitionDoc Game.Quantum.conj as "conj" in "Amplitudes"

/-- A qubit `α|0⟩ + β|1⟩`, stored as the pair of amplitudes `(α, β)`.
Two qubits are equal when both amplitudes are equal (that is what `ext` uses). -/
DefinitionDoc Game.Quantum.Qubit as "Qubit" in "Qubits"

/-- The basis state `|0⟩ = (1, 0)`. -/
DefinitionDoc Game.Quantum.ket0 as "ket0" in "Qubits"

/-- The basis state `|1⟩ = (0, 1)`. -/
DefinitionDoc Game.Quantum.ket1 as "ket1" in "Qubits"

/-- The state `|+⟩ ∝ |0⟩ + |1⟩`, stored unnormalized as `(1, 1)`. -/
DefinitionDoc Game.Quantum.plus as "plus" in "Qubits"

/-- The state `|−⟩ ∝ |0⟩ − |1⟩`, stored unnormalized as `(1, -1)`. -/
DefinitionDoc Game.Quantum.minus as "minus" in "Qubits"

/-- The state `|+i⟩ ∝ |0⟩ + i|1⟩`, stored unnormalized as `(1, i)`. -/
DefinitionDoc Game.Quantum.plusI as "plusI" in "Qubits"

/-- Multiply a whole state by a scalar `c` (used for global phases):
`scale c (α, β) = (c·α, c·β)`. -/
DefinitionDoc Game.Quantum.scale as "scale" in "Qubits"

/-- Componentwise sum of two states: `vadd (α, β) (α', β') = (α + α', β + β')`. -/
DefinitionDoc Game.Quantum.vadd as "vadd" in "Qubits"

/-- Componentwise difference of two states: `vsub (α, β) (α', β') = (α - α', β - β')`. -/
DefinitionDoc Game.Quantum.vsub as "vsub" in "Qubits"

/-- The unnormalized Hadamard gate: `H (α, β) = (α + β, α - β)`. -/
DefinitionDoc Game.Quantum.H as "H" in "Qubits"

/-- The Pauli `X` gate (bit flip): `X (α, β) = (β, α)`. -/
DefinitionDoc Game.Quantum.X as "X" in "Qubits"

/-- The Pauli `Z` gate (phase flip): `Z (α, β) = (α, -β)`. -/
DefinitionDoc Game.Quantum.Z as "Z" in "Qubits"

/-- Born weight of outcome `0` when measuring in the computational (`Z`) basis: `|α|²`. -/
DefinitionDoc Game.Quantum.w0 as "w0" in "Qubits"

/-- Born weight of outcome `1` when measuring in the computational (`Z`) basis: `|β|²`. -/
DefinitionDoc Game.Quantum.w1 as "w1" in "Qubits"

/-- Weight of outcome `+` when measuring in the `X` basis: apply `H`, then measure `0`. -/
DefinitionDoc Game.Quantum.w0X as "w0X" in "Qubits"

/-- Weight of outcome `−` when measuring in the `X` basis: apply `H`, then measure `1`. -/
DefinitionDoc Game.Quantum.w1X as "w1X" in "Qubits"

/-- A classical "hidden coin": an equal-weight list of states, one of which was
secretly prepared. Its weight for an outcome is the sum over the branches. -/
DefinitionDoc Game.Quantum.Mixture as "Mixture" in "Qubits"

/-- The hidden coin: secretly `|0⟩` or secretly `|1⟩`, each half the time. -/
DefinitionDoc Game.Quantum.coin as "coin" in "Qubits"

/-- Total weight of outcome `+` (`X` basis) over all branches of a mixture. -/
DefinitionDoc Game.Quantum.mixW0X as "mixW0X" in "Qubits"

/-- Total weight of outcome `−` (`X` basis) over all branches of a mixture. -/
DefinitionDoc Game.Quantum.mixW1X as "mixW1X" in "Qubits"

/-- The Mach–Zehnder interferometer: beam splitter, free flight, beam splitter.
Both beam splitters act as `H`, so `mzi q = H (H q)`. -/
DefinitionDoc Game.Quantum.mzi as "mzi" in "Two qubits"

/-- A two-qubit state (photon ⊗ detector chip). The amplitude `aXY` belongs to
photon in `|X⟩` and chip in `|Y⟩`. -/
DefinitionDoc Game.Quantum.Two as "Two" in "Two qubits"

/-- The product state `p ⊗ c`: `a[i][j] = p[i] · c[j]`. -/
DefinitionDoc Game.Quantum.tensor as "tensor" in "Two qubits"

/-- A beam splitter (`H`) acting on the photon only. -/
DefinitionDoc Game.Quantum.H₁ as "H₁" in "Two qubits"

/-- The which-path detector: flips the chip iff the photon is on the lower path (a CNOT). -/
DefinitionDoc Game.Quantum.record as "record" in "Two qubits"

/-- A bit flip `X` on the chip only. -/
DefinitionDoc Game.Quantum.X₂ as "X₂" in "Two qubits"

/-- A phase flip `Z` on the chip only. -/
DefinitionDoc Game.Quantum.Z₂ as "Z₂" in "Two qubits"

/-- Weight of a click at detector `D0` (photon in `|0⟩`), summed over both chip states. -/
DefinitionDoc Game.Quantum.pD0 as "pD0" in "Two qubits"

/-- Weight of a click at detector `D1` (photon in `|1⟩`), summed over both chip states. -/
DefinitionDoc Game.Quantum.pD1 as "pD1" in "Two qubits"

/-- Photon in `|0⟩`, chip in `|0⟩`. -/
DefinitionDoc Game.Quantum.start as "start" in "Two qubits"

/-- The interferometer with no which-path detector. -/
DefinitionDoc Game.Quantum.noDetector as "noDetector" in "Two qubits"

/-- The state right after the which-path detector has written its record. -/
DefinitionDoc Game.Quantum.afterRecord as "afterRecord" in "Two qubits"

/-- The interferometer with the which-path detector in the middle. -/
DefinitionDoc Game.Quantum.withDetector as "withDetector" in "Two qubits"

/-- The "determinant test" `a00·a11 = a01·a10`. Every product state passes it. -/
DefinitionDoc Game.Quantum.detZero as "detZero" in "Two qubits"

/-- The squared length `|α|² + |β|²` of a state. -/
DefinitionDoc Game.Quantum.normSqV as "normSqV" in "Two qubits"

/-- Real part of the inner product `⟨u|v⟩`. -/
DefinitionDoc Game.Quantum.overlapRe as "overlapRe" in "Two qubits"

/-- `D0` weight of the sloppy-detector interferometer: `‖u + v‖²`. -/
DefinitionDoc Game.Quantum.sD0 as "sD0" in "Two qubits"

/-- `D1` weight of the sloppy-detector interferometer: `‖u − v‖²`. -/
DefinitionDoc Game.Quantum.sD1 as "sD1" in "Two qubits"

/-- The bracket `⟨φ|ψ⟩ = conj(φ.α)·ψ.α + conj(φ.β)·ψ.β` (the bra is conjugated). -/
DefinitionDoc Game.Quantum.bracket as "bracket" in "Measurement"

/-- The "bracket" without conjugation, `φ.α·ψ.α + φ.β·ψ.β`. A tempting mistake. -/
DefinitionDoc Game.Quantum.noConj as "noConj" in "Measurement"

/-- `|⟨φ|ψ⟩|²`, the unnormalized Born weight of finding `φ` when `ψ` is measured. -/
DefinitionDoc Game.Quantum.born as "born" in "Measurement"

/-- `Prob φ ψ num den` says: the probability that `ψ` passes the test "is it `φ`?"
is `num/den`, i.e. `|⟨φ|ψ⟩|² / (‖φ‖²·‖ψ‖²) = num/den`, written cross-multiplied. -/
DefinitionDoc Game.Quantum.Prob as "Prob" in "Measurement"

/-- Measuring in `Z` with outcome `0`: keep `α`, delete `β`. -/
DefinitionDoc Game.Quantum.collapse0 as "collapse0" in "Measurement"

/-- Measuring in `Z` with outcome `1`: delete `α`, keep `β`. -/
DefinitionDoc Game.Quantum.collapse1 as "collapse1" in "Measurement"

/-- A fraction `num/den` (denominators are always positive in this game). -/
DefinitionDoc Game.Quantum.Frac as "Frac" in "BB84"

/-- Division of fractions. -/
DefinitionDoc Game.Quantum.Frac.div as "Frac.div" in "BB84"

/-- `Frac.Eqv p q`: `p` and `q` are equal as rational numbers. -/
DefinitionDoc Game.Quantum.Frac.Eqv as "Frac.Eqv" in "BB84"

/-- `Frac.Lt p q`: `p` is strictly smaller than `q` as rational numbers. -/
DefinitionDoc Game.Quantum.Frac.Lt as "Frac.Lt" in "BB84"

/-- The Born probability `P(φ | ψ)` as a fraction. -/
DefinitionDoc Game.Quantum.pr as "pr" in "BB84"

/-- The fraction `1/2`. -/
DefinitionDoc Game.Quantum.half as "half" in "BB84"

/-- The direction perpendicular to a real state `m = (a, b)`: `(-b, a)`. -/
DefinitionDoc Game.Quantum.perp as "perp" in "BB84"

/-- Success probability of the strategy "measure in the basis `{m, m⊥}`, guess `|0⟩` on
outcome `m`, guess `|+⟩` on outcome `m⊥`", when Alice sends `|0⟩` or `|+⟩` half the time. -/
DefinitionDoc Game.Quantum.success as "success" in "BB84"

/-- The plain `Z`-basis strategy: guess `|0⟩` on outcome `0`, `|+⟩` on outcome `1`. -/
DefinitionDoc Game.Quantum.zStrategy as "zStrategy" in "BB84"

/-- The squared bias `(2P − 1)²` of a strategy with success probability `P`. -/
DefinitionDoc Game.Quantum.biasSq as "biasSq" in "BB84"

/-- What linearity forces a `Z`-basis cloner to output on `q ⊗ |0⟩`: `α|00⟩ + β|11⟩`. -/
DefinitionDoc Game.Quantum.cloneLinear as "cloneLinear" in "BB84"

/-- The output a perfect copy would need: `q ⊗ q`. -/
DefinitionDoc Game.Quantum.perfectCopy as "perfectCopy" in "BB84"

/-- Two two-qubit states lie on the same ray (are equal up to a scalar):
all 2×2 cross products of their amplitudes agree. -/
DefinitionDoc Game.Quantum.SameRay as "SameRay" in "BB84"

/-- The `Z` basis `{|0⟩, |1⟩}`. -/
DefinitionDoc Game.Quantum.zBasis as "zBasis" in "BB84"

/-- The `X` basis `{|+⟩, |−⟩}`. -/
DefinitionDoc Game.Quantum.xBasis as "xBasis" in "BB84"

/-- The sum of a list of fractions. -/
DefinitionDoc Game.Quantum.fsum as "fsum" in "BB84"

/-- Bob's error probability when Alice sent `alice`, Eve measured in `eveBasis` and
resent what she found, and `wrong` is the state that makes Bob's bit wrong:
`Σ_e P(e | alice) · P(wrong | e)`. -/
DefinitionDoc Game.Quantum.errorGiven as "errorGiven" in "BB84"

/-- Bob's error probability when Eve picks her basis at random. -/
DefinitionDoc Game.Quantum.eveError as "eveError" in "BB84"

/-- The probability `(3/4)ⁿ` that Eve survives `n` checked bits. -/
DefinitionDoc Game.Quantum.survive as "survive" in "BB84"

/-- A classical bit: false or true. The operation ! flips it. -/
DefinitionDoc Bool as "Bool" in "Measurement"

/-- The computational z basis or the Hadamard x basis. -/
DefinitionDoc Game.Quantum.Basis as "Basis" in "Measurement"

/-- Select the state encoding a bit in the given basis. -/
DefinitionDoc Game.Quantum.basisState as "basisState" in "Measurement"

/-- Exchange the computational and Hadamard bases. -/
DefinitionDoc Game.Quantum.otherBasis as "otherBasis" in "BB84"

/-- The pair of vectors belonging to a basis. -/
DefinitionDoc Game.Quantum.basisVectors as "basisVectors" in "BB84"

/-- The product basis state |a b⟩, with Alice first and Bob second. -/
DefinitionDoc Game.Quantum.pairKet as "pairKet" in "Entanglement"

/-- The Bell pair |00⟩ + |11⟩, stored without normalisation. This is afterRecord. -/
DefinitionDoc Game.Quantum.bell as "bell" in "Entanglement"

/-- Multiply every amplitude of a two-qubit state by the same scalar. -/
DefinitionDoc Game.Quantum.scaleTwo as "scaleTwo" in "Entanglement"

/-- The sum of the four squared amplitude magnitudes. -/
DefinitionDoc Game.Quantum.normSqTwo as "normSqTwo" in "Entanglement"

/-- The squared amplitude magnitude of one joint computational outcome. -/
DefinitionDoc Game.Quantum.jointWeight as "jointWeight" in "Entanglement"

/-- JointProb s a b n d means d times the outcome weight equals n times total weight. For a nonzero state and positive d, this is probability n/d. -/
DefinitionDoc Game.Quantum.JointProb as "JointProb" in "Entanglement"

/-- The X gate on Alice: exchange the first-bit-0 and first-bit-1 amplitudes. -/
DefinitionDoc Game.Quantum.X₁ as "X₁" in "Entanglement"

/-- The Z gate on Alice: negate the amplitudes whose first bit is 1. -/
DefinitionDoc Game.Quantum.Z₁ as "Z₁" in "Entanglement"

/-- Start from a shared Bell pair. Apply X on Alice for the flip bit, then Z for the phase bit. -/
DefinitionDoc Game.Quantum.encode as "encode" in "Entanglement"

/-- Bob applies CNOT and then Hadamard on the first qubit. In this unnormalised model the result has an overall factor 2. -/
DefinitionDoc Game.Quantum.decode as "decode" in "Entanglement"

/-- The classical bit 0, represented by false. -/
DefinitionDoc Bool.false as "false" in "Measurement"

/-- The classical bit 1, represented by true. -/
DefinitionDoc Bool.true as "true" in "Measurement"
