/-
  ProofChain Problem PC-025 (TIER 5 · $5,000 ERDŐS PRIZE CONJECTURE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/3
  Conjecture: Erdős–Turán Conjecture on Arithmetic Progressions (Erdős Problem #3, $5,000 Prize)
  Statement: Any subset A ⊆ ℕ⁺ with ∑_{n ∈ A} 1/n = ∞ contains arbitrarily long arithmetic progressions.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

open scoped BigOperators

namespace ProofChain.PC025

/-- Set A contains a k-term arithmetic progression with positive common difference d > 0. -/
def HasAPOfLength (A : Set ℕ) (k : ℕ) : Prop :=
  ∃ a d : ℕ, 0 < d ∧ ∀ i : ℕ, i < k → (a + i * d) ∈ A

/-- Partial reciprocal sum of A up to N exceeds M for every real bound M. -/
def HasDivergentReciprocalSum (A : Set ℕ) [DecidablePred (· ∈ A)] : Prop :=
  ∀ M : ℝ, ∃ N : ℕ, M ≤ ∑ n ∈ (Finset.Icc 1 N).filter (· ∈ A), (1 : ℝ) / (n : ℝ)

/-- [ET1] Author: ProofOfMath-Genesis | Szekeres 3-AP-free witness {1, 2, 4, 5} inside {1..5}. -/
def szekeresSet4 (n : ℕ) : Bool :=
  n == 1 || n == 2 || n == 4 || n == 5

lemma szekeres_set4_no_3ap :
    ∀ a d : Fin 6, 1 ≤ a.val → 1 ≤ d.val → a.val + 2 * d.val ≤ 5 →
      ¬ (szekeresSet4 a.val = true ∧ szekeresSet4 (a.val + d.val) = true ∧ szekeresSet4 (a.val + 2 * d.val) = true) := by
  decide

/-- [ET2] KNOWN RESULT TO FORMALIZE (`sorry`) | Finite Roth/Szemerédi Threshold r₃(9) = 4:
    Every subset S ⊆ {1..9} of cardinality |S| ≥ 5 contains a 3-term arithmetic progression! -/
theorem r3_nine_five_elements_has_3ap (S : Finset ℕ)
    (hsub : ∀ x ∈ S, 1 ≤ x ∧ x ≤ 9) (hcard : 5 ≤ S.card) :
    ∃ a d : ℕ, 1 ≤ d ∧ a ∈ S ∧ (a + d) ∈ S ∧ (a + 2 * d) ∈ S := by
  sorry

/-- [MAIN] $5,000 ERDŐS PRIZE CONJECTURE (`sorry`) | Erdős Problem #3:
    Every decidable subset A ⊆ ℕ⁺ with divergent reciprocal sum contains k-APs for every k ≥ 3. -/
theorem erdos_problem_3_ap_conjecture (A : Set ℕ) [DecidablePred (· ∈ A)]
    (hdiv : HasDivergentReciprocalSum A) (k : ℕ) (hk : 3 ≤ k) :
    HasAPOfLength A k := by
  sorry

end ProofChain.PC025
