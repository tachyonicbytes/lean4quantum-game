import Game.Support.Quantum

/-! Bell pairs and dense coding in the same integer-amplitude model as the
interferometer. The missing Hadamard normalisation appears as an overall factor 2
in the decoder, which leaves measurement probabilities unchanged. -/
namespace Game.Quantum

/-- The basis pair |a b⟩, ordered (Alice, Bob). -/
def pairKet (a b : Bool) : Two := tensor (basisState .z a) (basisState .z b)

/-- The unnormalised Bell pair |00⟩ + |11⟩, already prepared by the path recorder. -/
def bell : Two := afterRecord

/-- Multiply all four amplitudes by one scalar. -/
def scaleTwo (c : GInt) (s : Two) : Two :=
  ⟨c * s.a00, c * s.a01, c * s.a10, c * s.a11⟩

/-- The total weight of a two-qubit state. -/
def normSqTwo (s : Two) : Int := pD0 s + pD1 s

/-- The weight of one joint computational outcome. -/
def jointWeight (s : Two) (a b : Bool) : Int :=
  normSq (if a then (if b then s.a11 else s.a10)
    else (if b then s.a01 else s.a00))

/-- Joint probability n/d, written without division. Interpret as a probability
for nonzero states and positive d. -/
def JointProb (s : Two) (a b : Bool) (n d : Int) : Prop :=
  d * jointWeight s a b = n * normSqTwo s

instance (s : Two) (a b : Bool) (n d : Int) : Decidable (JointProb s a b n d) := by
  unfold JointProb
  infer_instance

/-- Alice's X gate swaps the first-qubit-0 and first-qubit-1 amplitudes. -/
def X₁ (s : Two) : Two := ⟨s.a10, s.a11, s.a00, s.a01⟩

/-- Alice's Z gate negates amplitudes whose first bit is 1. -/
def Z₁ (s : Two) : Two := ⟨s.a00, s.a01, -s.a10, -s.a11⟩

/-- Encode two classical bits locally on Alice's half of a shared Bell pair:
apply X for the flip bit, then Z for the phase bit. -/
def encode (phase flip : Bool) : Two :=
  let flipped := match flip with
    | false => bell
    | true => X₁ bell
  match phase with
  | false => flipped
  | true => Z₁ flipped

/-- Bob's decoder: CNOT followed by Hadamard on the first qubit.
The existing path recorder is precisely this CNOT. -/
def decode (s : Two) : Two := H₁ (record s)

end Game.Quantum
