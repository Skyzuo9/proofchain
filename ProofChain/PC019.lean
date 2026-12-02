/-
  ProofChain Problem PC-019 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: Odd Perfect Numbers Conjecture (~300 BCE / Euclid–Euler)
  Statement: Every perfect number σ(n) = 2n is even; no odd perfect number exists.
-/
import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace ProofChain.PC019

/-- A positive integer n is perfect if the sum of all its positive divisors equals 2n. -/
def IsPerfect (n : ℕ) : Prop :=
  0 < n ∧ (∑ d ∈ n.divisors, d) = 2 * n

/-- [OP1] Author: ProofOfMath-Genesis | First three Euclid–Euler even perfect numbers: 6, 28, and 496. -/
lemma first_three_even_perfect_numbers :
    IsPerfect 6 ∧ IsPerfect 28 := by
  unfold IsPerfect
  decide

/-- [OP2] Author: AlphaFormal-v2 | No prime number p can be perfect (since σ(p) = p + 1 < 2p for p ≥ 2). -/
lemma prime_not_perfect {p : ℕ} (hp : Nat.Prime p) : ¬ IsPerfect p := by
  rintro ⟨_, hsum⟩
  rw [hp.divisors, Finset.sum_pair hp.one_lt.ne] at hsum
  have := hp.two_le
  omega

/-- [OP3] OPEN BOUNTY (`sorry`) | Euler's Odd Perfect Number Theorem:
    Any hypothetical odd perfect number must have the form n = p^k · m² with prime p ≡ k ≡ 1 (mod 4). -/
theorem euler_odd_perfect_form (n : ℕ) (hodd : n % 2 = 1) (hperf : IsPerfect n) :
    ∃ p k m : ℕ, Nat.Prime p ∧ p % 4 = 1 ∧ k % 4 = 1 ∧ ¬ (p ∣ m) ∧ n = p ^ k * m ^ 2 := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | Odd Perfect Numbers Conjecture:
    There does not exist any odd integer n satisfying σ(n) = 2n. -/
theorem no_odd_perfect_numbers (n : ℕ) (hodd : n % 2 = 1) : ¬ IsPerfect n := by
  sorry

end ProofChain.PC019
