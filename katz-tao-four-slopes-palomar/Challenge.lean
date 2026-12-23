module

public import Mathlib

@[expose] public section

/-!
# The statement

Let `A` and `B` be finite sets in an abelian group and `E ⊆ A × B` a set of pairs. Write
`A -_E B`, `A +_E B` and `A +_E 2B` for the sets of values `a - b`, `a + b` and `a + 2b` over the
pairs `(a, b) ∈ E` (`graphDiff`, `graphSum`, `graphSum2`). Katz and Tao (1999) proved
`|A -_E B| ≤ max(|A|, |B|, |A +_E B|, |A +_E 2B|)^(7/4)`.

The three theorems give the weighted bound
`|A -_E B|^224 ≤ |A|^108 |B|^116 |A +_E B|^109 |A +_E 2B|^58` in every abelian group
(`weighted_bound`), the bound above with exponent `391/224 = 7/4 - 1/224` (`max_bound`), and
`1 ≤ C_3c ≤ 391/224 < 7/4` (`C_3c_bounds`) for constant 3c of Tao's optimization-constants list
(https://teorth.github.io/optimizationproblems/constants/3c.html), the infimum of the admissible
exponents for finite sets of reals. The definitions are those of
`KatzTaoFourSlopes/Bridge.lean` and `KatzTaoFourSlopes/Main.lean`.
-/

open Finset Real

noncomputable section

namespace KT

section graphs

open Function

variable {G : Type*} [AddCommGroup G] [DecidableEq G]

/-- `A -_E B = {a - b : (a, b) ∈ E}`. -/
def graphDiff (E : Finset (G × G)) : Finset G := E.image (fun p => p.1 - p.2)

/-- `A +_E B = {a + b : (a, b) ∈ E}`. -/
def graphSum (E : Finset (G × G)) : Finset G := E.image (fun p => p.1 + p.2)

/-- `A +_E 2B = {a + 2b : (a, b) ∈ E}`. -/
def graphSum2 (E : Finset (G × G)) : Finset G := E.image (fun p => p.1 + 2 • p.2)

end graphs

/-- `c` is admissible if `|A -_E B| ≤ max(|A|, |B|, |A +_E B|, |A +_E 2B|)^c` for all finite
`A, B ⊂ ℝ` and `E ⊆ A × B`. -/
def IsAdmissible3c (c : ℝ) : Prop :=
  ∀ (A B : Finset ℝ) (E : Finset (ℝ × ℝ)), E ⊆ A ×ˢ B →
    ((graphDiff E).card : ℝ) ≤ (max (A.card : ℝ) (max (B.card : ℝ)
      (max ((graphSum E).card : ℝ) ((graphSum2 E).card : ℝ)))) ^ c

/-- `C_3c = SD({0, 1, 2, ∞}; -1)`: the infimum of the admissible exponents. -/
def C_3c : ℝ := sInf {c : ℝ | IsAdmissible3c c}

/-- **The weighted bound.** In every abelian group,
`|A -_E B|^224 ≤ |A|^108 |B|^116 |A +_E B|^109 |A +_E 2B|^58`. -/
theorem weighted_bound {G : Type*} [AddCommGroup G] [DecidableEq G] (A B : Finset G)
    (E : Finset (G × G)) (hE : E ⊆ A ×ˢ B) :
    ((graphDiff E).card : ℝ) ^ 224 ≤ (A.card : ℝ) ^ 108 * (B.card : ℝ) ^ 116
      * ((graphSum E).card : ℝ) ^ 109 * ((graphSum2 E).card : ℝ) ^ 58 := by
  sorry

/-- **The bound with exponent `391/224 = 7/4 - 1/224`.** In every abelian group,
`|A -_E B| ≤ max(|A|, |B|, |A +_E B|, |A +_E 2B|)^(391/224)`. -/
theorem max_bound {G : Type*} [AddCommGroup G] [DecidableEq G] (A B : Finset G)
    (E : Finset (G × G)) (hE : E ⊆ A ×ˢ B) :
    ((graphDiff E).card : ℝ) ≤ (max (A.card : ℝ) (max (B.card : ℝ)
      (max ((graphSum E).card : ℝ) ((graphSum2 E).card : ℝ)))) ^ ((391 : ℝ) / 224) := by
  sorry

/-- **Constant 3c.** `1 ≤ C_3c ≤ 391/224 < 7/4`. -/
theorem C_3c_bounds : 1 ≤ C_3c ∧ C_3c ≤ 391 / 224 ∧ C_3c < 7 / 4 := by
  sorry

end KT
