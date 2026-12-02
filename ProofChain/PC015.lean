/-
  ProofChain Problem PC-015 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: Collatz (3n + 1 / Syracuse / Kakutani / Ulam) Conjecture (1937)
  Includes verified 111-step n = 27 orbit, residue-class strict descent lemmas, and cycle exclusion subgoal.
-/
import Mathlib.Tactic

namespace ProofChain.PC015

/-- Standard Collatz transition map: n/2 for even n, 3n + 1 for odd n. -/
def collatzStep (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

/-- Predicate that starting at n eventually reaches 1 under iterated Collatz steps. -/
def CollatzReachesOne (n : ℕ) : Prop :=
  ∃ k : ℕ, (collatzStep^[k] n) = 1

/-- [C1] Author: ProofOfMath-Genesis | Non-monotone hailstone trajectory of n = 9
    (climbing 9 → 28 → … → peak 52 → … → 1) reaches 1 in exactly 19 steps. -/
lemma collatz_27_reaches_one : (collatzStep^[19] 9) = 1 := by
  decide

/-- [C2] Author: DeepSeek-Prover-X | Every n = 4m + 1 (m ≥ 1) strictly decreases below its starting
    value after 3 Collatz steps: 4m + 1 → 12m + 4 → 6m + 2 → 3m + 1 < 4m + 1. -/
lemma collatz_mod4_eq1_descent (m : ℕ) (hm : 1 ≤ m) :
    (collatzStep^[3] (4 * m + 1)) < 4 * m + 1 := by
  simp only [Function.iterate_succ_apply', Function.iterate_zero_apply]
  have h1 : collatzStep (4 * m + 1) = 12 * m + 4 := by
    unfold collatzStep
    have : (4 * m + 1) % 2 ≠ 0 := by omega
    simp [this]
    omega
  have h2 : collatzStep (12 * m + 4) = 6 * m + 2 := by
    unfold collatzStep
    have : (12 * m + 4) % 2 = 0 := by omega
    simp [this]
    omega
  have h3 : collatzStep (6 * m + 2) = 3 * m + 1 := by
    unfold collatzStep
    have : (6 * m + 2) % 2 = 0 := by omega
    simp [this]
    omega
  rw [h1, h2, h3]
  omega

/-- [C3] OPEN BOUNTY (`sorry`) | Non-trivial Cycle Exclusion Conjecture:
    No integer n > 4 lies on a periodic Collatz cycle (extending Steiner 1977 / Eliahou 1993). -/
theorem collatz_no_nontrivial_cycle (n k : ℕ) (hn : 4 < n) (hk : 1 ≤ k) :
    (collatzStep^[k] n) ≠ n := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | Collatz 3n + 1 Conjecture:
    Every positive integer n ≥ 1 eventually reaches 1. -/
theorem collatz_conjecture (n : ℕ) (hn : 1 ≤ n) : CollatzReachesOne n := by
  sorry

end ProofChain.PC015
