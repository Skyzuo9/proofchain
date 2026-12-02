/-
  ProofChain Problem PC-022 (TIER 5 · ERDŐS $500 PRIZE CONJECTURE & RECORD RACE)
  Conjecture: Erdős Distinct Subset Sums Conjecture (1931)
  Statement: Every set A ⊂ ℕ⁺ of size n ≥ 3 with all 2ⁿ subset sums distinct satisfies max(A) ≥ c · 2ⁿ
             (specifically Erdős conjectured max(A) ≥ 2^(n-2), while Conway–Guy gives max(A) ≤ 0.22002 · 2ⁿ).
-/
import Mathlib.Tactic

open scoped BigOperators

namespace ProofChain.PC022

/-- All 2^|A| subsets of A have pairwise distinct subset sums. -/
def HasDistinctSubsetSums (A : Finset ℕ) : Prop :=
  ∀ S ∈ A.powerset, ∀ T ∈ A.powerset, (∑ x ∈ S, x) = (∑ x ∈ T, x) → S = T

/-- [DS1] Author: ProofOfMath-Genesis | Non-trivial Conway–Guy n = 4 witness {3, 5, 6, 7} achieves
    all 16 distinct subset sums with max(A) = 7 < 8 = 2^(4-1), beating powers of two! -/
lemma conway_guy_n4_witness :
    HasDistinctSubsetSums ({3, 5, 6, 7} : Finset ℕ) := by
  unfold HasDistinctSubsetSums
  decide

/-- [DS2] OPEN BOUNTY (`sorry`) | Elementary Pigeonhole Sum Bound (Provable in Mathlib!):
    2^|A| - 1 ≤ |A| · max(A) for every positive set with distinct subset sums. -/
theorem subset_sums_pigeonhole_bound (A : Finset ℕ)
    (hpos : ∀ x ∈ A, 0 < x) (hdist : HasDistinctSubsetSums A) :
    2 ^ A.card ≤ A.card * A.sup id + 1 := by
  sorry

/-- [MAIN] ERDŐS PRIZE CONJECTURE (`sorry`) | Erdős Distinct Subset Sums Exponential Lower Bound:
    For every set A ⊂ ℕ⁺ of size |A| ≥ 3 with distinct subset sums, 4 · max(A) ≥ 2^|A|. -/
theorem erdos_distinct_subset_sums_conjecture (A : Finset ℕ)
    (hcard : 3 ≤ A.card) (hpos : ∀ x ∈ A, 0 < x) (hdist : HasDistinctSubsetSums A) :
    2 ^ A.card ≤ 4 * A.sup id := by
  sorry

end ProofChain.PC022
