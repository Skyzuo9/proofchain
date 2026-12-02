/-
  ProofChain Problem PC-031 (TIER 5 · $1,000 ERDŐS–GRAHAM PRIZE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/376
  Conjecture: Erdős–Graham Central Binomial Coprimality Conjecture ($1,000 Prize)
  Statement: Infinitely many n ≥ 1 satisfy gcd(C(2n, n), 105) = 1 (simultaneous base 3, 5, 7 digit constraint!).
-/
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic

namespace ProofChain.PC031

/-- [CB1] Author: ProofOfMath-Genesis | Explicit verified solutions n = 1 and n = 10:
    C(2, 1) = 2 and C(20, 10) = 184,756 are both coprime to 105 = 3 · 5 · 7! -/
lemma central_binom_coprime_105_witnesses :
    Nat.Coprime (Nat.choose 2 1) 105 ∧ Nat.Coprime (Nat.choose 20 10) 105 := by
  decide

/-- [CB2] KNOWN RESULT TO FORMALIZE (`sorry`) | Evenness of All Central Binomial Coefficients:
    Why 105 = 3·5·7 is the smallest odd primorial of interest: for ALL n ≥ 1, 2 divides C(2n, n)! -/
theorem two_dvd_central_binom (n : ℕ) (hn : 1 ≤ n) :
    2 ∣ Nat.choose (2 * n) n := by
  sorry

/-- [MAIN] $1,000 ERDŐS–GRAHAM CONJECTURE (`sorry`) | Infinitely Many Central Binomials Coprime to 105:
    ∀ N, ∃ n ≥ N, gcd(C(2n, n), 105) = 1. -/
theorem erdos_graham_central_binom_105 :
    ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ 1 ≤ n ∧ Nat.Coprime (Nat.choose (2 * n) n) 105 := by
  sorry

end ProofChain.PC031
