/-
  ProofChain Problem PC-029 (TIER 5 · $1,000 ERDŐS–SELFRIDGE PRIZE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/2
  Conjecture: Erdős–Selfridge Odd Distinct Covering Systems Conjecture ($1,000 Prize)
  Statement: There is no finite covering system of ℤ with pairwise distinct odd moduli > 1.
-/
import Mathlib.Tactic

open scoped BigOperators

namespace ProofChain.PC029

/-- A finite list of congruences `(a_i, m_i)` covers every integer `x : ℤ`. -/
def CoversAllIntegers {k : ℕ} (a : Fin k → ℤ) (m : Fin k → ℕ) : Prop :=
  ∀ x : ℤ, ∃ i : Fin k, (m i : ℤ) ∣ (x - a i)

/-- [CS1] Author: ProofOfMath-Genesis | Erdős's classic 5-congruence distinct covering system
    {0 mod 2, 0 mod 3, 1 mod 4, 5 mod 6, 7 mod 12} covers every integer! -/
lemma erdos_five_modulus_covering_system (x : ℤ) :
    (2 : ℤ) ∣ x ∨ (3 : ℤ) ∣ x ∨ (4 : ℤ) ∣ (x - 1) ∨ (6 : ℤ) ∣ (x - 5) ∨ (12 : ℤ) ∣ (x - 7) := by
  have h :
      x % 12 = 0 ∨ x % 12 = 1 ∨ x % 12 = 2 ∨ x % 12 = 3 ∨ x % 12 = 4 ∨ x % 12 = 5 ∨
      x % 12 = 6 ∨ x % 12 = 7 ∨ x % 12 = 8 ∨ x % 12 = 9 ∨ x % 12 = 10 ∨ x % 12 = 11 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h
  · exact Or.inl ⟨6 * (x / 12), by omega⟩
  · exact Or.inr (Or.inr (Or.inl ⟨3 * (x / 12), by omega⟩))
  · exact Or.inl ⟨6 * (x / 12) + 1, by omega⟩
  · exact Or.inr (Or.inl ⟨4 * (x / 12) + 1, by omega⟩)
  · exact Or.inl ⟨6 * (x / 12) + 2, by omega⟩
  · exact Or.inr (Or.inr (Or.inl ⟨3 * (x / 12) + 1, by omega⟩))
  · exact Or.inl ⟨6 * (x / 12) + 3, by omega⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨x / 12, by omega⟩)))
  · exact Or.inl ⟨6 * (x / 12) + 4, by omega⟩
  · exact Or.inr (Or.inl ⟨4 * (x / 12) + 3, by omega⟩)
  · exact Or.inl ⟨6 * (x / 12) + 5, by omega⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨2 * (x / 12) + 1, by omega⟩)))

/-- [CS2] KNOWN RESULT TO FORMALIZE (`sorry`) | Reciprocal Density Lower Bound ∑ (1 / m_i) ≥ 1:
    In any finite covering system of ℤ with positive moduli m_i ≥ 2, the sum of reciprocals is ≥ 1! -/
theorem covering_system_reciprocal_sum_ge_one {k : ℕ} (a : Fin k → ℤ) (m : Fin k → ℕ)
    (hm : ∀ i, 2 ≤ m i) (hcov : CoversAllIntegers a m) :
    (1 : ℚ) ≤ ∑ i : Fin k, (1 : ℚ) / (m i : ℚ) := by
  sorry

/-- [MAIN] $1,000 ERDŐS–SELFRIDGE CONJECTURE (`sorry`) | No Distinct Odd Covering System Exists:
    No finite covering system of ℤ can have pairwise distinct odd moduli ≥ 3. -/
theorem erdos_selfridge_no_odd_covering {k : ℕ} (a : Fin k → ℤ) (m : Fin k → ℕ)
    (hgt1 : ∀ i, 3 ≤ m i) (hodd : ∀ i, m i % 2 = 1) (hdist : Function.Injective m) :
    ¬ CoversAllIntegers a m := by
  sorry

end ProofChain.PC029
