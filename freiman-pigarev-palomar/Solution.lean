module

public import FreimanPigarev.Main

@[expose] public section

/-!
# The proved statement

The two theorems of `Challenge.lean`, proved from the development in `FreimanPigarev/`.
-/

open Finset Function
open scoped Pointwise

noncomputable section

namespace FP

open FinDist

/-- **The theorem.** For every finite set `A` with at least two elements in an abelian group,
`|A - A| ≤ |A + A| ^ (4/3 - 1/912)`. -/
theorem main_theorem {G : Type*} [AddCommGroup G] [DecidableEq G] (A : Finset G)
    (hA : 2 ≤ A.card) :
    ((A - A).card : ℝ) ≤ ((A + A).card : ℝ) ^ ((4 : ℝ) / 3 - 1 / 912) := by
  have hne : A.Nonempty := Finset.card_pos.1 (by omega)
  rw [show (4 : ℝ) / 3 - 1 / 912 = 1215 / 912 by norm_num]
  exact rpow_bound A hne

/-- Constant 3e: `1 ≤ C_3e ≤ 4/3 - 1/912 < 4/3`. -/
theorem C_3e_bounds : 1 ≤ FP.C_3e ∧ FP.C_3e ≤ 4 / 3 - 1 / 912 ∧ FP.C_3e < 4 / 3 :=
  ⟨one_le_C_3e, C_3e_le, lt_of_le_of_lt C_3e_le (by norm_num)⟩

end FP
