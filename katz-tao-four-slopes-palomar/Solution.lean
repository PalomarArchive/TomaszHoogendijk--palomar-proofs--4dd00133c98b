module

public import KatzTaoFourSlopes.Main

@[expose] public section

/-!
# The proved statement

The three theorems of `Challenge.lean`, proved from the development in `KatzTaoFourSlopes/`.
-/

open Finset Real

noncomputable section

namespace KT

open FinDist

/-- **The weighted bound.** In every abelian group,
`|A -_E B|^224 ≤ |A|^108 |B|^116 |A +_E B|^109 |A +_E 2B|^58`. -/
theorem weighted_bound {G : Type*} [AddCommGroup G] [DecidableEq G] (A B : Finset G)
    (E : Finset (G × G)) (hE : E ⊆ A ×ˢ B) :
    ((graphDiff E).card : ℝ) ^ 224 ≤ (A.card : ℝ) ^ 108 * (B.card : ℝ) ^ 116
      * ((graphSum E).card : ℝ) ^ 109 * ((graphSum2 E).card : ℝ) ^ 58 :=
  card_bound_391 A B E hE

/-- **The bound with exponent `391/224 = 7/4 - 1/224`.** In every abelian group,
`|A -_E B| ≤ max(|A|, |B|, |A +_E B|, |A +_E 2B|)^(391/224)`. -/
theorem max_bound {G : Type*} [AddCommGroup G] [DecidableEq G] (A B : Finset G)
    (E : Finset (G × G)) (hE : E ⊆ A ×ˢ B) :
    ((graphDiff E).card : ℝ) ≤ (max (A.card : ℝ) (max (B.card : ℝ)
      (max ((graphSum E).card : ℝ) ((graphSum2 E).card : ℝ)))) ^ ((391 : ℝ) / 224) :=
  max_bound_391 A B E hE

/-- **Constant 3c.** `1 ≤ C_3c ≤ 391/224 < 7/4`. -/
theorem C_3c_bounds : 1 ≤ C_3c ∧ C_3c ≤ 391 / 224 ∧ C_3c < 7 / 4 :=
  ⟨one_le_C_3c, C_3c_le_391, C_3c_lt_seven_fourths⟩

end KT
