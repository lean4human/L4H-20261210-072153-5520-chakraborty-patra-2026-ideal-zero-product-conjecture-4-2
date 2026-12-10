import Mathlib

open scoped BigOperators

/-- The proportion of ordered ideal tuples with zero product. -/
noncomputable def chakrabortyPatraIdealZeroProductProbability
    (R : Type) [CommRing R] (k : ℕ) : ℚ :=
  (Nat.card {I : Fin k → Ideal R // (∏ i, I i) = ⊥} : ℚ) /
    (Nat.card (Ideal R) : ℚ) ^ k

/-- The implication in Chakraborty and Patra's Conjecture 4.2. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] [Finite R] (k : ℕ),
    2 ≤ k → chakrabortyPatraIdealZeroProductProbability R k = 1 - (1 : ℚ) / (2 : ℚ) ^ k →
      IsField R
