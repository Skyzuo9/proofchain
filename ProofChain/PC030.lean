/-
  ProofChain Problem PC-030 (TIER 5 · $500 ERDŐS–TURÁN BASIS PRIZE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/28
  Conjecture: Erdős–Turán Additive Basis Conjecture (1941, $500 Prize)
  Statement: If A + A contains all sufficiently large natural numbers, its representation function is unbounded.
-/
import Mathlib.Tactic

namespace ProofChain.PC030

/-- Number of ordered pairs (a, b) ∈ A × A with a + b = n (bounded by a ≤ n, b ≤ n). -/
def repCount (A : ℕ → Bool) (n : ℕ) : ℕ :=
  ((Finset.range (n + 1)).filter (fun a => A a && A (n - a))).card

/-- [AB1] Author: ProofOfMath-Genesis | Base-2 Moser split {0, 1, 2, 3} covers {0..4} with peak repCount = 4. -/
lemma small_basis_rep_witness :
    repCount (fun x => decide (x ≤ 3)) 3 = 4 := by
  unfold repCount
  decide

/-- [AB2] KNOWN RESULT TO FORMALIZE (`sorry`) | Finite Counting Pigeonhole Bound:
    If A ⊆ {0..N} satisfies A + A ⊇ {0..N}, then (|A ∩ {0..N}|)² ≥ N + 1! -/
theorem finite_sumset_cover_card_sq_bound (A : Finset ℕ) (N : ℕ)
    (hcover : ∀ m ≤ N, ∃ a ∈ A, ∃ b ∈ A, a + b = m) :
    N + 1 ≤ A.card * A.card := by
  sorry

/-- [MAIN] $500 ERDŐS–TURÁN CONJECTURE (`sorry`) | Unbounded Additive Representation Function:
    If A + A covers all n ≥ N₀, then for every bound B there exists n with repCount A n ≥ B. -/
theorem erdos_turan_additive_basis_conjecture (A : ℕ → Bool) (N₀ : ℕ)
    (hbasis : ∀ n ≥ N₀, 1 ≤ repCount A n) :
    ∀ B : ℕ, ∃ n : ℕ, B ≤ repCount A n := by
  sorry

end ProofChain.PC030
