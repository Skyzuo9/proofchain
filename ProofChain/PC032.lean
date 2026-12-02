/-
  ProofChain Problem PC-032 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: Littlewood's Simultaneous Diophantine Approximation Conjecture (c. 1930)
  Statement: For all α, β ∈ ℝ and ε > 0, there exist n ≥ 1 and m₁, m₂ ∈ ℤ with
             n · |nα - m₁| · |nβ - m₂| < ε.
-/
import Mathlib.Algebra.Order.Floor
import Mathlib.Tactic

namespace ProofChain.PC032

/-- [LW1] Author: ProofOfMath-Genesis | Trivial rational case: if α = 0, choosing n = 1, m₁ = 0 gives product 0 < ε. -/
lemma littlewood_at_zero_alpha (β ε : ℝ) (hε : 0 < ε) :
    ∃ (n : ℕ) (m₁ m₂ : ℤ), 1 ≤ n ∧ (n : ℝ) * |(n : ℝ) * 0 - (m₁ : ℝ)| * |(n : ℝ) * β - (m₂ : ℝ)| < ε := by
  refine ⟨1, 0, 0, le_rfl, ?_⟩
  simp [hε]

/-- [LW2] KNOWN RESULT TO FORMALIZE (`sorry`) | Nearest-Integer Distance Bound ≤ 1/2:
    For every real number x : ℝ, there exists an integer m : ℤ such that |x - m| ≤ 1/2! -/
theorem exists_int_abs_sub_le_half (x : ℝ) :
    ∃ m : ℤ, |x - (m : ℝ)| ≤ (1 : ℝ) / 2 := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | Littlewood's Conjecture (1930):
    liminf_{n → ∞} n · ‖nα‖ · ‖nβ‖ = 0 for every pair of real numbers (α, β). -/
theorem littlewood_conjecture (α β ε : ℝ) (hε : 0 < ε) :
    ∃ (n : ℕ) (m₁ m₂ : ℤ), 1 ≤ n ∧
      (n : ℝ) * |(n : ℝ) * α - (m₁ : ℝ)| * |(n : ℝ) * β - (m₂ : ℝ)| < ε := by
  sorry

end ProofChain.PC032
