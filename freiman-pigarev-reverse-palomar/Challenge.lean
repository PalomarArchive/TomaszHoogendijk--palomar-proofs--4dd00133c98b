module

public import Mathlib

@[expose] public section

/-!
# The statement

For every finite set `A` with at least two elements in an abelian group,
`|A + A| ≤ |A - A| ^ (4/3 - 106/66495)`. The exponent 4/3 is due to Freiman and Pigarev (1973).

`C_3e_rev` is the companion constant on page 3e of Tao's optimization-constants list
(https://teorth.github.io/optimizationproblems/constants/3e.html): for finite nonempty sets `A`
of integers, the least `C` with `|A + A| ≤ |A - A| ^ C`. The second theorem gives
`1 ≤ C_3e_rev ≤ 4/3 - 106/66495 < 4/3`. The two definitions are those of
`FreimanPigarevReverse/RStatement.lean`.
-/

open Pointwise

namespace FP

/-- `C` is admissible for the companion constant of 3e: `|A + A| ≤ |A - A| ^ C` for every finite
nonempty set `A` of integers. -/
def IsAdmissible3eRev (C : ℝ) : Prop :=
  ∀ A : Finset ℤ, A.Nonempty → ((A + A).card : ℝ) ≤ ((A - A).card : ℝ) ^ C

/-- The companion constant of 3e: the least admissible exponent, defined as an infimum. -/
noncomputable def C_3e_rev : ℝ := sInf {C : ℝ | IsAdmissible3eRev C}

example : (4 : ℝ) / 3 - 106 / 66495 = 29518 / 22165 := by norm_num

/-- **The reverse direction.** For every finite set `A` with at least two elements in an
abelian group, `|A + A| ≤ |A - A| ^ (4/3 - 106/66495)`. -/
theorem reverse_theorem {G : Type*} [AddCommGroup G] [DecidableEq G] (A : Finset G)
    (hA : 2 ≤ A.card) :
    ((A + A).card : ℝ) ≤ ((A - A).card : ℝ) ^ ((4 : ℝ) / 3 - 106 / 66495) := by
  sorry

/-- The companion constant of 3e: `1 ≤ C_3e_rev ≤ 4/3 - 106/66495 < 4/3`. -/
theorem C_3e_rev_bounds :
    1 ≤ FP.C_3e_rev ∧ FP.C_3e_rev ≤ 4 / 3 - 106 / 66495 ∧ FP.C_3e_rev < 4 / 3 := by
  sorry

end FP
