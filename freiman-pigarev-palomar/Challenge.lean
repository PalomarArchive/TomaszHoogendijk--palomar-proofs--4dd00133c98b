module

public import Mathlib

@[expose] public section

/-!
# The statement

For every finite set `A` with at least two elements in an abelian group,
`|A - A| ≤ |A + A| ^ (4/3 - 1/912)`. The exponent 4/3 is due to Freiman and Pigarev (1973).

`C_3e` is constant 3e of Tao's optimization-constants list
(https://teorth.github.io/optimizationproblems/constants/3e.html): for finite nonempty sets `A`
of integers, the least `C` with `|A - A| ≤ |A + A| ^ C`. The second theorem gives
`1 ≤ C_3e ≤ 4/3 - 1/912 < 4/3`. The definitions are those of `FreimanPigarev/Statement.lean`.
-/

open Pointwise

namespace FP

/-- `C` is admissible for constant 3e: `|A - A| ≤ |A + A| ^ C` for every finite nonempty set `A`
of integers. -/
def IsAdmissible3e (C : ℝ) : Prop :=
  ∀ A : Finset ℤ, A.Nonempty → ((A - A).card : ℝ) ≤ ((A + A).card : ℝ) ^ C

/-- Constant 3e: the least admissible exponent, defined as an infimum. -/
noncomputable def C_3e : ℝ := sInf {C : ℝ | IsAdmissible3e C}

example : (4 : ℝ) / 3 - 1 / 912 = 405 / 304 := by norm_num

/-- **The theorem.** For every finite set `A` with at least two elements in an abelian group,
`|A - A| ≤ |A + A| ^ (4/3 - 1/912)`. -/
theorem main_theorem {G : Type*} [AddCommGroup G] [DecidableEq G] (A : Finset G)
    (hA : 2 ≤ A.card) :
    ((A - A).card : ℝ) ≤ ((A + A).card : ℝ) ^ ((4 : ℝ) / 3 - 1 / 912) := by
  sorry

/-- Constant 3e: `1 ≤ C_3e ≤ 4/3 - 1/912 < 4/3`. -/
theorem C_3e_bounds : 1 ≤ FP.C_3e ∧ FP.C_3e ≤ 4 / 3 - 1 / 912 ∧ FP.C_3e < 4 / 3 := by
  sorry

end FP
