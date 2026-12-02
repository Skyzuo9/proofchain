/-
  ProofChain Problem PC-033 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: Lehmer's Totient Problem (D. H. Lehmer, 1932)
  Statement: For every integer n ≥ 2, Euler's totient φ(n) divides n - 1 if and only if n is prime.
-/
import Mathlib.Data.Nat.Totient
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

namespace ProofChain.PC033

/-- [LT1] Author: ProofOfMath-Genesis | Sufficiency: every prime p satisfies φ(p) = p - 1 ∣ (p - 1). -/
lemma prime_satisfies_lehmer_totient {p : ℕ} (hp : Nat.Prime p) :
    Nat.totient p ∣ (p - 1) := by
  rw [Nat.totient_prime hp]

/-- [LT2] KNOWN RESULT TO FORMALIZE (`sorry`) | Parity Elimination (Provable in ~8 lines!):
    Every integer n ≥ 3 satisfying φ(n) ∣ (n - 1) must be ODD (since φ(n) is even for n ≥ 3)! -/
theorem lehmer_candidate_must_be_odd (n : ℕ) (hn : 3 ≤ n) (hdvd : Nat.totient n ∣ (n - 1)) :
    n % 2 = 1 := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | Lehmer's Totient Problem (1932):
    No composite integer n ≥ 2 satisfies φ(n) ∣ (n - 1). -/
theorem lehmer_totient_conjecture (n : ℕ) (hn : 2 ≤ n) (hdvd : Nat.totient n ∣ (n - 1)) :
    Nat.Prime n := by
  sorry

end ProofChain.PC033
