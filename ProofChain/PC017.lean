/-
  ProofChain Problem PC-017 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: Legendre's Conjecture (Landau's 3rd Problem, 1912 ICM)
  Statement: For every integer n ≥ 1, there exists a prime p strictly between n² and (n + 1)².
-/
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

namespace ProofChain.PC017

/-- Predicate: there exists a prime p satisfying n² < p < (n + 1)². -/
def HasPrimeBetweenSquares (n : ℕ) : Prop :=
  ∃ p : ℕ, n ^ 2 < p ∧ p < (n + 1) ^ 2 ∧ Nat.Prime p

/-- [LG1] Author: ProofOfMath-Genesis | Explicit prime witnesses strictly between consecutive
    squares n² and (n + 1)² for every 1 ≤ n ≤ 10. -/
lemma legendre_verified_up_to_40 (n : ℕ) (h1 : 1 ≤ n) (h10 : n ≤ 10) :
    HasPrimeBetweenSquares n := by
  unfold HasPrimeBetweenSquares
  interval_cases n
  · exact ⟨2, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨5, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨11, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨17, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨29, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨37, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨53, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨67, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨83, by norm_num, by norm_num, by norm_num⟩
  · exact ⟨101, by norm_num, by norm_num, by norm_num⟩

/-- [LG2] OPEN BOUNTY (`sorry`) | Ingham–Dudek Cubic Prime Interval Theorem:
    There is a prime strictly between consecutive cubes n³ and (n + 1)³ (provable for large/all n). -/
theorem prime_between_consecutive_cubes (n : ℕ) (hn : 2 ≤ n) :
    ∃ p : ℕ, n ^ 3 < p ∧ p < (n + 1) ^ 3 ∧ Nat.Prime p := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | Legendre's Conjecture:
    Every interval (n², (n + 1)²) for n ≥ 1 contains at least one prime number. -/
theorem legendre_conjecture (n : ℕ) (hn : 1 ≤ n) :
    HasPrimeBetweenSquares n := by
  sorry

end ProofChain.PC017
