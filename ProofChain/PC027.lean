/-
  ProofChain Problem PC-027 (TIER 5 · $1,000 ERDŐS–GYÁRFÁS PRIZE)
  Source: google-deepmind/formal-conjectures & erdosproblems.com/64
  Conjecture: Erdős–Gyárfás Power-of-Two Cycle Conjecture (Erdős Problem #64, $1,000 Prize)
  Statement: Every finite simple graph with minimum degree ≥ 3 contains a simple cycle of length 2^k (k ≥ 2).
-/
import Mathlib.Tactic

namespace ProofChain.PC027

/-- Simple undirected graph on Fin n represented by symmetric irreflexive adjacency `adj`. -/
def IsSimpleGraph {n : ℕ} (adj : Fin n → Fin n → Bool) : Prop :=
  (∀ u, adj u u = false) ∧ (∀ u v, adj u v = adj v u)

/-- Graph has minimum degree at least d. -/
def HasMinDegree {n : ℕ} (adj : Fin n → Fin n → Bool) (d : ℕ) : Prop :=
  ∀ u : Fin n, d ≤ (Finset.univ.filter (fun v => adj u v = true)).card

/-- Graph contains a simple cycle of exact length L ≥ 3. -/
def HasSimpleCycleOfLength {n : ℕ} (adj : Fin n → Fin n → Bool) (L : ℕ) : Prop :=
  3 ≤ L ∧ ∃ f : Fin L → Fin n, Function.Injective f ∧
    ∀ i : Fin L, adj (f i) (f ⟨(i.val + 1) % L, Nat.mod_lt _ (Fin.pos i)⟩) = true

/-- [EG1] Author: ProofOfMath-Genesis | Complete graph K₄ (min degree 3) contains a 4-cycle (4 = 2²). -/
def k4Adj (u v : Fin 4) : Bool := u != v

lemma k4_has_power_of_two_4cycle :
    IsSimpleGraph k4Adj ∧ HasMinDegree k4Adj 3 ∧ HasSimpleCycleOfLength k4Adj 4 := by
  refine ⟨⟨by decide, by decide⟩, ?_, by omega, ⟨id, Function.injective_id, by decide⟩⟩
  unfold HasMinDegree
  decide

/-- [EG2] KNOWN RESULT TO FORMALIZE (`sorry`) | Complete Graph K_n (n ≥ 4) Always Contains a 4-Cycle! -/
theorem complete_graph_has_4cycle (n : ℕ) (hn : 4 ≤ n) :
    HasSimpleCycleOfLength (fun u v : Fin n => u != v) 4 := by
  sorry

/-- [MAIN] $1,000 ERDŐS PRIZE CONJECTURE (`sorry`) | Erdős–Gyárfás Conjecture:
    Every simple graph on n ≥ 4 vertices with minimum degree ≥ 3 contains a cycle of length 2^k (k ≥ 2). -/
theorem erdos_gyarfas_power_of_two_cycle (n : ℕ) (hn : 4 ≤ n)
    (adj : Fin n → Fin n → Bool) (hsg : IsSimpleGraph adj) (hdeg : HasMinDegree adj 3) :
    ∃ k : ℕ, 2 ≤ k ∧ HasSimpleCycleOfLength adj (2 ^ k) := by
  sorry

end ProofChain.PC027
