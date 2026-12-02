/-
  ProofChain Problem PC-034 (TIER 4 · UNSOLVED COMBINATORIAL CONJECTURE)
  Conjecture: Singmaster's Binomial Multiplicity Conjecture (1971)
  Statement: There exists a universal bound B (conjectured B = 8) on how many times any integer t ≥ 2
             can appear inside Pascal's triangle as C(n, k) with 1 ≤ k ≤ n - 1.
-/
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic

namespace ProofChain.PC034

/-- [SM1] Author: ProofOfMath-Genesis | The world-record multiplicity-8 integer t = 3003:
    3003 = C(3003,1) = C(78,2) = C(15,5) = C(14,6) (plus their 4 symmetric reflections C(n, n-k))! -/
lemma singmaster_3003_eightfold_witness :
    Nat.choose 3003 1 = 3003 ∧ Nat.choose 78 2 = 3003 ∧
    Nat.choose 15 5 = 3003 ∧ Nat.choose 14 6 = 3003 := by
  refine ⟨Nat.choose_one_right 3003, by decide, by decide, by decide⟩

/-- [SM2] KNOWN RESULT TO FORMALIZE (`sorry`) | Row Upper Bound n ≤ t for Non-Trivial Entries:
    For every t ≥ 2 and every row n > t, every interior binomial coefficient 1 ≤ k ≤ n - 1 satisfies C(n, k) > t! -/
theorem choose_gt_of_row_gt (t n k : ℕ) (ht : 2 ≤ t) (hn : t < n) (hk1 : 1 ≤ k) (hk2 : k ≤ n - 1) :
    t < Nat.choose n k := by
  sorry

/-- [MAIN] UNSOLVED CONJECTURE (`sorry`) | Singmaster's Conjecture (1971):
    ∃ B, ∀ t ≥ 2, the number of interior occurrences {(n, k) | 1 ≤ k ≤ n - 1 ∧ C(n, k) = t} is ≤ B. -/
theorem singmaster_conjecture :
    ∃ B : ℕ, ∀ t : ℕ, 2 ≤ t →
      (((Finset.Icc 2 t).product (Finset.Icc 1 t)).filter
        (fun nk => nk.2 ≤ nk.1 - 1 ∧ Nat.choose nk.1 nk.2 = t)).card ≤ B := by
  sorry

end ProofChain.PC034
