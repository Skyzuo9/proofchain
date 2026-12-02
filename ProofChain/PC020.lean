/-
  ProofChain Problem PC-020 (TIER 5 · GRAND UNSOLVED CONJECTURE)
  Conjecture: The Masser–Oesterlé ABC Conjecture (1985 / 1988)
  Statement: For every ε > 0, there exists K_ε > 0 such that for all coprime positive integers
             a + b = c, we have c < K_ε · rad(a · b · c)^(1 + ε).
-/
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace ProofChain.PC020

/-- Canonical squarefree kernel (radical) rad(n) = ∏_{p ∈ primeFactors(n)} p. -/
noncomputable def radical (n : ℕ) : ℕ :=
  ∏ p ∈ n.primeFactors, p

/-- [ABC1] Author: ProofOfMath-Genesis | General Prime-Power Collapse Law:
    For every prime p and exponent k ≥ 1, rad(p^k) = p! -/
lemma radical_prime_power_examples {p k : ℕ} (hp : Nat.Prime p) (hk : 1 ≤ k) :
    radical (p ^ k) = p := by
  unfold radical
  rw [Nat.primeFactors_pow p (by omega : k ≠ 0), hp.primeFactors, Finset.prod_singleton]

/-- [ABC2] Author: Claude-Math-Solver | Why ε = 0 fails: textbook ABC triple 3 + 125 = 128
    (3 + 5³ = 2⁷) is coprime yet rad(3 · 125 · 128) = 2 · 3 · 5 = 30 < 128 = c. -/
lemma abc_epsilon_zero_counterexample :
    Nat.Coprime 3 125 ∧ 3 + 125 = 128 ∧ radical (3 * 125 * 128) < 128 := by
  refine ⟨by decide, by decide, ?_⟩
  unfold radical
  have h1 : (3 * 125 * 128 : ℕ) = 3 * 5 ^ 3 * 2 ^ 7 := by norm_num
  rw [h1]
  have hp35 : (3 * 5 ^ 3 : ℕ).primeFactors = {3, 5} := by
    rw [Nat.primeFactors_mul (by norm_num) (by norm_num),
        Nat.Prime.primeFactors (by norm_num),
        Nat.primeFactors_pow 5 (by omega),
        Nat.Prime.primeFactors (by norm_num)]
    rfl
  have hpall : (3 * 5 ^ 3 * 2 ^ 7 : ℕ).primeFactors = {3, 5, 2} := by
    rw [Nat.primeFactors_mul (by norm_num) (by norm_num), hp35,
        Nat.primeFactors_pow 2 (by omega),
        Nat.Prime.primeFactors (by norm_num)]
    rfl
  rw [hpall]
  decide

/-- [ABC3] OPEN BOUNTY (`sorry`) | Conditional Consequence — Effective ABC (exponent 2, K = 1)
    immediately implies Fermat's Last Theorem for all exponents n ≥ 6! -/
theorem effective_abc_implies_flt_ge_6
    (habc : ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → Nat.Coprime a b → c < (radical (a * b * c)) ^ 2)
    {n x y z : ℕ} (hn : 6 ≤ n) (hx : 0 < x) (hy : 0 < y) (hcop : Nat.Coprime x y) :
    x ^ n + y ^ n ≠ z ^ n := by
  sorry

/-- [MAIN] GRAND UNSOLVED CONJECTURE (`sorry`) | The Masser–Oesterlé ABC Conjecture:
    ∀ ε > 0, ∃ K > 0, ∀ coprime positive a + b = c, c < K · rad(abc)^(1 + ε). -/
theorem abc_conjecture (ε : ℝ) (hε : 0 < ε) :
    ∃ K : ℝ, 0 < K ∧
      ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → Nat.Coprime a b →
        (c : ℝ) < K * (radical (a * b * c) : ℝ) ^ (1 + ε) := by
  sorry

end ProofChain.PC020
