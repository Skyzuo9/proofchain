/-
  ProofChain Problem PC-026 (TIER 5 · $1,000 ERDŐS SUNFLOWER PRIZE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/20
  Conjecture: Erdős–Rado Sunflower (Δ-System) Conjecture (Erdős Problem #20, $1,000 Prize)
-/
import Mathlib.Tactic

namespace ProofChain.PC026

/-- Three distinct sets A, B, C form a 3-sunflower if all three pairwise intersections coincide. -/
def HasThreeSunflower {α : Type*} [DecidableEq α] (F : Finset (Finset α)) : Prop :=
  ∃ A ∈ F, ∃ B ∈ F, ∃ C ∈ F,
    A ≠ B ∧ B ≠ C ∧ A ≠ C ∧ (A ∩ B = B ∩ C) ∧ (B ∩ C = A ∩ C)

/-- [SF1] Author: ProofOfMath-Genesis | Tight 1-uniform witness: any 2 singleton sets cannot form a 3-sunflower,
    while {{0}, {1}, {2}} is an explicit 3-sunflower with empty core! -/
lemma three_singletons_form_sunflower :
    HasThreeSunflower ({{(0 : Fin 3)}, {1}, {2}} : Finset (Finset (Fin 3))) := by
  refine ⟨{0}, by decide, {1}, by decide, {2}, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- [SF2] KNOWN RESULT TO FORMALIZE (`sorry`) | Erdős–Rado Sunflower Lemma for 1-uniform families:
    Any family F of at least 3 distinct 1-element subsets of Fin n contains a 3-sunflower (with core ∅)! -/
theorem sunflower_1uniform_three_sets {n : ℕ} (F : Finset (Finset (Fin n)))
    (hunif : ∀ S ∈ F, S.card = 1) (hcard : 3 ≤ F.card) :
    HasThreeSunflower F := by
  sorry

/-- [MAIN] $1,000 ERDŐS PRIZE CONJECTURE (`sorry`) | Erdős–Rado 3-Sunflower Exponential Bound:
    There exists an absolute constant C ≥ 1 such that every k-uniform family of > C^k sets has a 3-sunflower. -/
theorem erdos_sunflower_conjecture :
    ∃ C : ℕ, 1 ≤ C ∧ ∀ (n k : ℕ) (F : Finset (Finset (Fin n))),
      1 ≤ k → (∀ S ∈ F, S.card = k) → C ^ k < F.card → HasThreeSunflower F := by
  sorry

end ProofChain.PC026
