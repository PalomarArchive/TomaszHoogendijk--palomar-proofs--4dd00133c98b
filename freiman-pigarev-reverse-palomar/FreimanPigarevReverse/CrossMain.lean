module

public import FreimanPigarevReverse.CrossFinal
public import FreimanPigarevReverse.RSetup
public import FreimanPigarevReverse.RStatement
public import FreimanPigarevReverse.Rev2Main

@[expose] public section

/-!
# The reverse direction: `|A + A| ≤ |A - A| ^ (4/3 - 106/66495)`

For every finite set `A` with at least two elements in an abelian group,
`|A + A| ≤ |A - A| ^ (4/3 - 106/66495)` (`reverse_theorem` in `Solution.lean`).

The law of `sum_law` and `θ ≥ 0` (`theta_nonneg`) feed `cross_log`:
`22165 log |A + A| ≤ 29518 log |A - A|`, and `29518 / 22165 = 4/3 - 106/66495`.  For the
companion constant of 3e (finite non-empty sets of integers):
`1 ≤ C_3e_rev ≤ 4/3 - 106/66495 < 4/3` (`C_3e_rev_bounds` in `Solution.lean`).
-/

open Finset Function
open scoped Pointwise

noncomputable section

namespace FP

open FinDist

variable {G : Type*} [AddCommGroup G] [DecidableEq G]

/-- `22165 log |A + A| ≤ 29518 log |A - A|` for every nonempty finite set. -/
theorem reverse_main_log (A : Finset G) (hA : A.Nonempty) :
    22165 * Real.log (A + A).card ≤ 29518 * Real.log (A - A).card := by
  obtain ⟨μ0, E, hE, hdec, hEA, hH⟩ := sum_law A hA
  exact cross_log (μ0 := μ0) hE hdec hEA hH (theta_nonneg A hA)

/-- `|A + A| ≤ |A - A| ^ (29518 / 22165)` for every nonempty finite set. -/
theorem reverse_rpow (A : Finset G) (hA : A.Nonempty) :
    ((A + A).card : ℝ) ≤ ((A - A).card : ℝ) ^ ((29518 : ℝ) / 22165) := by
  have h := reverse_main_log A hA
  have hD : (0 : ℝ) < (A - A).card := by exact_mod_cast (hA.sub hA).card_pos
  have hS : (0 : ℝ) < (A + A).card := by exact_mod_cast (hA.add hA).card_pos
  rw [← Real.log_le_log_iff hS (Real.rpow_pos_of_pos hD _), Real.log_rpow hD]
  linarith

/-! ### The companion constant of 3e -/

theorem admissible_3e_rev : FP.IsAdmissible3eRev (29518 / 22165) :=
  fun A hA => reverse_rpow A hA

end FP
