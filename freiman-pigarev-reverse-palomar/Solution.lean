module

public import FreimanPigarevReverse.CrossMain

@[expose] public section

/-!
# The proved statement

The two theorems of `Challenge.lean`, proved from the development in `FreimanPigarevReverse/`.
-/

open Finset Function
open scoped Pointwise

noncomputable section

namespace FP

open FinDist

/-- **The reverse direction.** For every finite set `A` with at least two elements in an
abelian group, `|A + A| ≤ |A - A| ^ (4/3 - 106/66495)`. -/
theorem reverse_theorem {G : Type*} [AddCommGroup G] [DecidableEq G] (A : Finset G)
    (hA : 2 ≤ A.card) :
    ((A + A).card : ℝ) ≤ ((A - A).card : ℝ) ^ ((4 : ℝ) / 3 - 106 / 66495) := by
  have hne : A.Nonempty := Finset.card_pos.1 (by omega)
  rw [show (4 : ℝ) / 3 - 106 / 66495 = 29518 / 22165 by norm_num]
  exact reverse_rpow A hne

/-- The companion constant of 3e: `1 ≤ C_3e_rev ≤ 4/3 - 106/66495 < 4/3`. -/
theorem C_3e_rev_bounds :
    1 ≤ FP.C_3e_rev ∧ FP.C_3e_rev ≤ 4 / 3 - 106 / 66495 ∧ FP.C_3e_rev < 4 / 3 := by
  have hle : FP.C_3e_rev ≤ 4 / 3 - 106 / 66495 := by
    rw [show (4 : ℝ) / 3 - 106 / 66495 = 29518 / 22165 by norm_num]
    exact csInf_le bddBelow_admissible_3e_rev admissible_3e_rev
  exact ⟨le_csInf ⟨_, admissible_3e_rev⟩ (fun _ hC => one_le_of_admissible_rev hC), hle,
    lt_of_le_of_lt hle (by norm_num)⟩

end FP
