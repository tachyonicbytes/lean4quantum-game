import Game.Support.Unfold

/-! Exact Gaussian-integer amplitudes and unnormalised states, without Mathlib.
Divide outcome weights by their total to obtain probabilities for a nonzero state.
Common nonzero rescaling preserves probabilities, but changes raw weights by its
squared magnitude; independently rescaling branches need not preserve mixtures.
Our Hadamard satisfies `H (H q) = scale 2 q`.
Support contains definitions and arithmetic bookkeeping; exercises live in levels. -/
namespace Game.Quantum

/-! ## Gaussian integers -/

/-- A Gaussian integer `a + b𝑖`, with real part `a` and imaginary part `b` integers
(fields `re` and `im`). Type `𝑖` as `\Mii`. These are the amplitudes of the game. Two
Gaussian integers are equal when both their components are equal (that is what the
`ext` tactic uses). -/
@[ext] structure GInt where
  re : Int
  im : Int
deriving DecidableEq, Repr

/-! `a ± b𝑖` denotes one `GInt.mk` literal. The unexpander preserves this notation in goals. -/
syntax:65 term:65 " + " term:70 "𝑖" : term
syntax:65 term:65 " - " term:70 "𝑖" : term
macro_rules
  | `($a + $b 𝑖) => `(GInt.mk $a $b)
  | `($a - $b 𝑖) => `(GInt.mk $a (-$b))

@[app_unexpander GInt.mk] def unexpandGInt : Lean.PrettyPrinter.Unexpander
  | `($_ $a $b) => match b with
    | `(-$c) => `(($a - $c 𝑖))
    | _ => `(($a + $b 𝑖))
  | _ => throw ()

/-- Addition of Gaussian integers, `(a + b𝑖) + (c + d𝑖) = (a + c) + (b + d)𝑖`. -/
def GInt.add (z w : GInt) : GInt := (z.re + w.re) + (z.im + w.im)𝑖
/-- Negation of Gaussian integers, `-(a + b𝑖) = -a + (-b)𝑖`. -/
def GInt.neg (z : GInt) : GInt := (-z.re) + (-z.im)𝑖
/-- Subtraction of Gaussian integers, `(a + b𝑖) - (c + d𝑖) = (a - c) + (b - d)𝑖`. -/
def GInt.sub (z w : GInt) : GInt := (z.re - w.re) + (z.im - w.im)𝑖
/-- Multiplication of Gaussian integers, `(a + b𝑖)(c + d𝑖) = (ac - bd) + (ad + bc)𝑖`. -/
def GInt.mul (z w : GInt) : GInt := (z.re * w.re - z.im * w.im) + (z.re * w.im + z.im * w.re)𝑖

instance : Add GInt := ⟨GInt.add⟩
instance : Neg GInt := ⟨GInt.neg⟩
instance : Sub GInt := ⟨GInt.sub⟩
instance : Mul GInt := ⟨GInt.mul⟩

/-! These let `unfold GInt.mul` (etc.) expand `z * w` in the goal, see `Unfold.lean`. -/
@[game_unfold] theorem GInt.add_eq (z w : GInt) : z + w = GInt.add z w := rfl
@[game_unfold] theorem GInt.neg_eq (z : GInt) : -z = GInt.neg z := rfl
@[game_unfold] theorem GInt.sub_eq (z w : GInt) : z - w = GInt.sub z w := rfl
@[game_unfold] theorem GInt.mul_eq (z w : GInt) : z * w = GInt.mul z w := rfl
instance (n : Nat) : OfNat GInt n := ⟨⟨n, 0⟩⟩

/-- The imaginary unit `I = 0 + 1𝑖`, with `I * I = -1`. -/
def I : GInt := 0 + 1𝑖

/-- The squared absolute value `|z|² = re² + im²` of a Gaussian integer. -/
def normSq (z : GInt) : Int := z.re * z.re + z.im * z.im

/-- Complex conjugation `re + im·i ↦ re - im·i`. -/
def conj (z : GInt) : GInt := z.re - z.im𝑖

/-! ### Component lemmas for `simp` -/

@[simp] theorem add_re (a b : GInt) : (a + b).re = a.re + b.re := rfl
@[simp] theorem add_im (a b : GInt) : (a + b).im = a.im + b.im := rfl
@[simp] theorem sub_re (a b : GInt) : (a - b).re = a.re - b.re := rfl
@[simp] theorem sub_im (a b : GInt) : (a - b).im = a.im - b.im := rfl
@[simp] theorem neg_re (a : GInt) : (-a).re = -a.re := rfl
@[simp] theorem neg_im (a : GInt) : (-a).im = -a.im := rfl
@[simp] theorem mul_re (a b : GInt) : (a * b).re = a.re * b.re - a.im * b.im := rfl
@[simp] theorem mul_im (a b : GInt) : (a * b).im = a.re * b.im + a.im * b.re := rfl
@[simp] theorem ofNat_re (n : Nat) : (no_index (OfNat.ofNat n) : GInt).re = (n : Int) := rfl
@[simp] theorem ofNat_im (n : Nat) : (no_index (OfNat.ofNat n) : GInt).im = 0 := rfl
@[simp] theorem I_re : I.re = 0 := rfl
@[simp] theorem I_im : I.im = 1 := rfl
@[simp] theorem conj_re (z : GInt) : (conj z).re = z.re := rfl
@[simp] theorem conj_im (z : GInt) : (conj z).im = -z.im := rfl

/-! ### Ring structure for `grind`

`GInt` is made a `Lean.Grind.CommRing` so that `grind` can do algebra with amplitudes. -/

instance : NatCast GInt := ⟨fun n => ⟨n, 0⟩⟩
instance : IntCast GInt := ⟨fun i => ⟨i, 0⟩⟩
instance : SMul Nat GInt := ⟨fun n a => ⟨n * a.re, n * a.im⟩⟩
instance : SMul Int GInt := ⟨fun i a => ⟨i * a.re, i * a.im⟩⟩

/-- Powers by repeated multiplication: `a ^ 0 = 1`, `a ^ (n+1) = a ^ n * a`. -/
def npow (a : GInt) : Nat → GInt
  | 0     => 1
  | n + 1 => npow a n * a
instance : HPow GInt Nat GInt := ⟨npow⟩

@[simp] theorem natCast_re (n : Nat) : (n : GInt).re = (n : Int) := rfl
@[simp] theorem natCast_im (n : Nat) : (n : GInt).im = 0 := rfl
@[simp] theorem intCast_re (i : Int) : (i : GInt).re = i := rfl
@[simp] theorem intCast_im (i : Int) : (i : GInt).im = 0 := rfl
@[simp] theorem nsmul_re (n : Nat) (a : GInt) : (n • a).re = n * a.re := rfl
@[simp] theorem nsmul_im (n : Nat) (a : GInt) : (n • a).im = n * a.im := rfl
@[simp] theorem zsmul_re (i : Int) (a : GInt) : (i • a).re = i * a.re := rfl
@[simp] theorem zsmul_im (i : Int) (a : GInt) : (i • a).im = i * a.im := rfl

instance : Lean.Grind.CommRing GInt where
  add_zero a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> grind
  add_assoc a b c := by ext <;> simp <;> grind
  mul_assoc a b c := by ext <;> simp <;> grind
  mul_one a := by ext <;> simp
  one_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  zero_mul a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> grind
  right_distrib a b c := by ext <;> simp <;> grind
  mul_comm a b := by ext <;> simp <;> grind
  pow_zero a := rfl
  pow_succ a n := rfl
  ofNat_succ n := by ext <;> simp
  nsmul_eq_natCast_mul n a := by ext <;> simp
  neg_add_cancel a := by ext <;> simp <;> grind
  sub_eq_add_neg a b := by ext <;> simp <;> grind
  neg_zsmul i a := by ext <;> simp <;> grind
  zsmul_natCast_eq_nsmul n a := rfl
  intCast_ofNat n := rfl
  intCast_neg i := rfl

/-! ## Qubits, gates, measurement -/

/-- A qubit `α|0⟩ + β|1⟩`, stored as the pair of amplitudes `(α, β)`.
Two qubits are equal when both amplitudes are equal (that is what `ext` uses). -/
@[ext, pp_using_anonymous_constructor] structure Qubit where
  α : GInt
  β : GInt
deriving DecidableEq, Repr

/-- The basis state `|0⟩ = (1, 0)`. -/
def ket0  : Qubit := ⟨1, 0⟩
/-- The basis state `|1⟩ = (0, 1)`. -/
def ket1  : Qubit := ⟨0, 1⟩
/-- The state `|+⟩ ∝ |0⟩ + |1⟩`, stored unnormalized as `(1, 1)`. -/
def plus  : Qubit := ⟨1, 1⟩
/-- The state `|−⟩ ∝ |0⟩ − |1⟩`, stored unnormalized as `(1, -1)`. -/
def minus : Qubit := ⟨1, -1⟩
/-- The state `|+i⟩ ∝ |0⟩ + i|1⟩`, stored unnormalized as `(1, i)`. -/
def plusI : Qubit := ⟨1, I⟩

/-- Multiply a whole state by a scalar `c` (used for global phases):
`scale c (α, β) = (c·α, c·β)`. -/
def scale (c : GInt) (q : Qubit) : Qubit := ⟨c * q.α, c * q.β⟩

/-- Componentwise sum of two states: `vadd (α, β) (α', β') = (α + α', β + β')`. -/
def vadd (u v : Qubit) : Qubit := ⟨u.α + v.α, u.β + v.β⟩
/-- Componentwise difference of two states: `vsub (α, β) (α', β') = (α - α', β - β')`. -/
def vsub (u v : Qubit) : Qubit := ⟨u.α - v.α, u.β - v.β⟩

/-- The unnormalized Hadamard gate: `H (α, β) = (α + β, α - β)`. -/
def H (q : Qubit) : Qubit := ⟨q.α + q.β, q.α - q.β⟩
/-- The Pauli `X` gate (bit flip): `X (α, β) = (β, α)`. -/
def X (q : Qubit) : Qubit := ⟨q.β, q.α⟩
/-- The Pauli `Z` gate (phase flip): `Z (α, β) = (α, -β)`. -/
def Z (q : Qubit) : Qubit := ⟨q.α, -q.β⟩

/-- Born weight of outcome `0` when measuring in the computational (`Z`) basis: `|α|²`. -/
def w0 (q : Qubit) : Int := normSq q.α
/-- Born weight of outcome `1` when measuring in the computational (`Z`) basis: `|β|²`. -/
def w1 (q : Qubit) : Int := normSq q.β

/-- Weight of outcome `+` when measuring in the `X` basis: apply `H`, then measure `0`. -/
def w0X (q : Qubit) : Int := w0 (H q)
/-- Weight of outcome `−` when measuring in the `X` basis: apply `H`, then measure `1`. -/
def w1X (q : Qubit) : Int := w1 (H q)

/-- A classical "hidden coin": an equal-weight list of states, one of which was
secretly prepared. Its weight for an outcome is the sum over the branches. -/
abbrev Mixture := List Qubit
/-- The hidden coin: secretly `|0⟩` or secretly `|1⟩`, each half the time. -/
def coin : Mixture := [ket0, ket1]
/-- Total weight of outcome `+` (`X` basis) over all branches of a mixture. -/
def mixW0X (m : Mixture) : Int := (m.map w0X).foldl (· + ·) 0
/-- Total weight of outcome `−` (`X` basis) over all branches of a mixture. -/
def mixW1X (m : Mixture) : Int := (m.map w1X).foldl (· + ·) 0

/-! ## The interferometer -/

/-- The Mach–Zehnder interferometer: beam splitter, free flight, beam splitter.
Both beam splitters act as `H`, so `mzi q = H (H q)`. -/
def mzi (q : Qubit) : Qubit := H (H q)

/-- A two-qubit state (photon ⊗ detector chip). The amplitude `aXY` belongs to
photon in `|X⟩` and chip in `|Y⟩`. -/
@[ext, pp_using_anonymous_constructor] structure Two where
  a00 : GInt
  a01 : GInt
  a10 : GInt
  a11 : GInt
deriving DecidableEq, Repr

/-- The product state `p ⊗ c`: `a[i][j] = p[i] · c[j]`. -/
def tensor (p c : Qubit) : Two := ⟨p.α * c.α, p.α * c.β, p.β * c.α, p.β * c.β⟩

/-- A beam splitter (`H`) acting on the photon only. -/
def H₁ (s : Two) : Two := ⟨s.a00 + s.a10, s.a01 + s.a11, s.a00 - s.a10, s.a01 - s.a11⟩

/-- The which-path detector: flips the chip iff the photon is on the lower path (a CNOT). -/
def record (s : Two) : Two := ⟨s.a00, s.a01, s.a11, s.a10⟩

/-- A bit flip `X` on the chip only. -/
def X₂ (s : Two) : Two := ⟨s.a01, s.a00, s.a11, s.a10⟩
/-- A phase flip `Z` on the chip only. -/
def Z₂ (s : Two) : Two := ⟨s.a00, -s.a01, s.a10, -s.a11⟩

/-- Weight of a click at detector `D0` (photon in `|0⟩`), summed over both chip states. -/
def pD0 (s : Two) : Int := normSq s.a00 + normSq s.a01
/-- Weight of a click at detector `D1` (photon in `|1⟩`), summed over both chip states. -/
def pD1 (s : Two) : Int := normSq s.a10 + normSq s.a11

/-- Photon in `|0⟩`, chip in `|0⟩`. -/
def start        : Two := tensor ket0 ket0
/-- The interferometer with no which-path detector. -/
def noDetector   : Two := H₁ (H₁ start)
/-- The state right after the which-path detector has written its record. -/
def afterRecord  : Two := record (H₁ start)
/-- The interferometer with the which-path detector in the middle. -/
def withDetector : Two := H₁ afterRecord

/-- The "determinant test" `a00·a11 = a01·a10`. Every product state passes it. -/
def detZero (s : Two) : Prop := s.a00 * s.a11 = s.a01 * s.a10
instance (s : Two) : Decidable (detZero s) := by unfold detZero; infer_instance

/-- The squared length `|α|² + |β|²` of a state. -/
def normSqV (u : Qubit) : Int := w0 u + w1 u
/-- Real part of the inner product `⟨u|v⟩`. -/
def overlapRe (u v : Qubit) : Int := (conj u.α * v.α + conj u.β * v.β).re

/-- `D0` weight of the sloppy-detector interferometer: `‖u + v‖²`. -/
def sD0 (u v : Qubit) : Int := normSqV (vadd u v)
/-- `D1` weight of the sloppy-detector interferometer: `‖u − v‖²`. -/
def sD1 (u v : Qubit) : Int := normSqV (vsub u v)

/-! ## Brackets and the Born rule -/

/-- The bracket `⟨φ|ψ⟩ = conj(φ.α)·ψ.α + conj(φ.β)·ψ.β` (the bra is conjugated). -/
def bracket (φ ψ : Qubit) : GInt := conj φ.α * ψ.α + conj φ.β * ψ.β

/-- The "bracket" without conjugation, `φ.α·ψ.α + φ.β·ψ.β`. A tempting mistake. -/
def noConj (φ ψ : Qubit) : GInt := φ.α * ψ.α + φ.β * ψ.β

/-- `|⟨φ|ψ⟩|²`, the unnormalized Born weight of finding `φ` when `ψ` is measured. -/
def born (φ ψ : Qubit) : Int := normSq (bracket φ ψ)

/-- `Prob φ ψ num den` says: the probability that `ψ` passes the test "is it `φ`?"
is `num/den`, i.e. `|⟨φ|ψ⟩|² / (‖φ‖²·‖ψ‖²) = num/den`, written cross-multiplied. -/
def Prob (φ ψ : Qubit) (num den : Int) : Prop :=
  den * born φ ψ = num * (normSqV φ * normSqV ψ)
instance (φ ψ : Qubit) (n d : Int) : Decidable (Prob φ ψ n d) := by
  unfold Prob; infer_instance

/-- Measuring in `Z` with outcome `0`: keep `α`, delete `β`. -/
def collapse0 (q : Qubit) : Qubit := ⟨q.α, 0⟩
/-- Measuring in `Z` with outcome `1`: delete `α`, keep `β`. -/
def collapse1 (q : Qubit) : Qubit := ⟨0, q.β⟩

/-! ## Fractions -/

/-- A fraction `num/den` (denominators are always positive in this game). -/
@[pp_using_anonymous_constructor] structure Frac where
  num : Int
  den : Int
deriving Repr

namespace Frac
instance : Add Frac := ⟨fun p q => ⟨p.num * q.den + q.num * p.den, p.den * q.den⟩⟩
instance : Mul Frac := ⟨fun p q => ⟨p.num * q.num, p.den * q.den⟩⟩
/-- Division of fractions. -/
def div (p q : Frac) : Frac := ⟨p.num * q.den, p.den * q.num⟩
/-- `Frac.Eqv p q`: `p` and `q` are equal as rational numbers. -/
def Eqv (p q : Frac) : Prop := p.num * q.den = q.num * p.den
/-- `Frac.Lt p q`: `p` is strictly smaller than `q` as rational numbers. -/
def Lt (p q : Frac) : Prop := p.num * q.den < q.num * p.den
instance (p q : Frac) : Decidable (Eqv p q) := by unfold Eqv; infer_instance
instance (p q : Frac) : Decidable (Lt p q) := by unfold Lt; infer_instance
@[simp] theorem add_num (p q : Frac) : (p + q).num = p.num * q.den + q.num * p.den := rfl
@[simp] theorem add_den (p q : Frac) : (p + q).den = p.den * q.den := rfl
@[simp] theorem mul_num (p q : Frac) : (p * q).num = p.num * q.num := rfl
@[simp] theorem mul_den (p q : Frac) : (p * q).den = p.den * q.den := rfl
end Frac

/-- The Born probability `P(φ | ψ)` as a fraction. -/
def pr (φ ψ : Qubit) : Frac := ⟨born φ ψ, normSqV φ * normSqV ψ⟩
/-- The fraction `1/2`. -/
def half : Frac := ⟨1, 2⟩

/-! ## Distinguishing `|0⟩` from `|+⟩` -/

/-- The direction perpendicular to a real state `m = (a, b)`: `(-b, a)`. -/
def perp (m : Qubit) : Qubit := ⟨-m.β, m.α⟩

/-- Success probability of the strategy "measure in the basis `{m, m⊥}`, guess `|0⟩` on
outcome `m`, guess `|+⟩` on outcome `m⊥`", when Alice sends `|0⟩` or `|+⟩` half the time. -/
def success (m : Qubit) : Frac := half * pr m ket0 + half * pr (perp m) plus

/-- The plain `Z`-basis strategy: guess `|0⟩` on outcome `0`, `|+⟩` on outcome `1`. -/
def zStrategy : Frac := half * pr ket0 ket0 + half * pr ket1 plus

/-- The squared bias `(2P − 1)²` of a strategy with success probability `P`. -/
def biasSq (p : Frac) : Frac := ⟨(2 * p.num - p.den) * (2 * p.num - p.den), p.den * p.den⟩

/-! ## No-cloning -/

/-- What linearity forces a `Z`-basis cloner to output on `q ⊗ |0⟩`: `α|00⟩ + β|11⟩`. -/
def cloneLinear (q : Qubit) : Two := ⟨q.α, 0, 0, q.β⟩

/-- The output a perfect copy would need: `q ⊗ q`. -/
def perfectCopy (q : Qubit) : Two := tensor q q

/-- Two two-qubit states lie on the same ray (are equal up to a scalar):
all 2×2 cross products of their amplitudes agree. -/
def SameRay (s t : Two) : Prop :=
  s.a00 * t.a01 = s.a01 * t.a00 ∧ s.a00 * t.a10 = s.a10 * t.a00 ∧
  s.a00 * t.a11 = s.a11 * t.a00 ∧ s.a01 * t.a10 = s.a10 * t.a01 ∧
  s.a01 * t.a11 = s.a11 * t.a01 ∧ s.a10 * t.a11 = s.a11 * t.a10
instance (s t : Two) : Decidable (SameRay s t) := by unfold SameRay; infer_instance

/-! ## The two BB84 bases -/

/-- The computational basis `z` and the Hadamard basis `x`. -/
inductive Basis where
  | z | x
  deriving DecidableEq, Repr

/-- The state for a classical bit: false is 0 or +, true is 1 or −.
These are unnormalised amplitude vectors. -/
def basisState (basis : Basis) (bit : Bool) : Qubit :=
  match basis with
  | .z => if bit then ket1 else ket0
  | .x => if bit then minus else plus

/-- Switch between the two BB84 bases. -/
def otherBasis : Basis → Basis
  | .z => .x
  | .x => .z

/-! ## BB84 -/

/-- The `Z` basis `{|0⟩, |1⟩}`. -/
def zBasis : List Qubit := [ket0, ket1]
/-- The `X` basis `{|+⟩, |−⟩}`. -/
def xBasis : List Qubit := [plus, minus]

/-- The two vectors belonging to a BB84 basis. -/
def basisVectors : Basis → List Qubit
  | .z => zBasis
  | .x => xBasis

/-- The sum of a list of fractions. -/
def fsum (l : List Frac) : Frac := l.foldl (· + ·) ⟨0, 1⟩

/-- Bob's error probability when Alice sent `alice`, Eve measured in `eveBasis` and
resent what she found, and `wrong` is the state that makes Bob's bit wrong:
`Σ_e P(e | alice) · P(wrong | e)`. -/
def errorGiven (alice wrong : Qubit) (eveBasis : List Qubit) : Frac :=
  fsum (eveBasis.map (fun e => pr e alice * pr wrong e))

/-- Bob's error probability when Eve picks her basis at random. -/
def eveError (alice wrong : Qubit) : Frac :=
  half * errorGiven alice wrong zBasis + half * errorGiven alice wrong xBasis

/-- The probability `(3/4)ⁿ` that Eve survives `n` checked bits. -/
def survive (n : Nat) : Frac := ⟨3 ^ n, 4 ^ n⟩

end Game.Quantum
