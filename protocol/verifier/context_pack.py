#!/usr/bin/env python3
"""
ProofOfMath "Giant's Shoulders" Context Pack & Kernel Harness Generator.

Builds standalone, zero-missing-context Lean 4 `starter_code` packages for every
DAG node across `PC-000..PC-012`, bundling:
  1. Fine-grained imports (never monolithic `import Mathlib`) + module `.olean` import
  2. `abbrev` aliases for any problem-local definitions (`ErdosStrausHolds`, `IsUnionClosed`, etc.)
  3. Verified sibling lemmas in the same Proof DAG (with 35% upstream royalty attribution)
  4. Peer Commons research notes (strategies, checkpoints, dead-end obstacles, decompositions)
  5. Unspoofable kernel statement-locking harness (`_pom_verified_<nonce>` + `#print axioms`)
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

ROOT = Path(__file__).resolve().parents[2]

# Problem-local definitions exported as reducible root `abbrev`s so standalone proofs
# compile cleanly without colliding with `ProofChain.PCxxx.<node_name>`.
PROBLEM_PREAMBLES: Dict[str, Dict[str, Any]] = {
    "PC-000": {
        "imports": ["import Mathlib.Tactic"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-001": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Data.Nat.Factorial.Basic", "import Mathlib.Tactic", "import ProofChain.PC001"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-002": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC002"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-003": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC003"],
        "aliases": ["abbrev ErdosStrausHolds := ProofChain.PC003.ErdosStrausHolds"],
        "qualify_defs": [("ErdosStrausHolds", "ProofChain.PC003.ErdosStrausHolds")],
    },
    "PC-004": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC004"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-005": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC005"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-006": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC006"],
        "aliases": ["abbrev schur3Witness := ProofChain.PC006.schur3Witness"],
        "qualify_defs": [("schur3Witness", "ProofChain.PC006.schur3Witness")],
    },
    "PC-007": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC007"],
        "aliases": ["abbrev vdwWitness8 := ProofChain.PC007.vdwWitness8"],
        "qualify_defs": [("vdwWitness8", "ProofChain.PC007.vdwWitness8")],
    },
    "PC-008": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC008"],
        "aliases": ["abbrev tuple5 := ProofChain.PC008.tuple5"],
        "qualify_defs": [("tuple5", "ProofChain.PC008.tuple5")],
    },
    "PC-009": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC009"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-010": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC010"],
        "aliases": [
            "abbrev IsUnionClosed {n : ℕ} := @ProofChain.PC010.IsUnionClosed n",
            "abbrev HasFrequentElement {n : ℕ} := @ProofChain.PC010.HasFrequentElement n",
        ],
        "qualify_defs": [
            ("IsUnionClosed", "ProofChain.PC010.IsUnionClosed"),
            ("HasFrequentElement", "ProofChain.PC010.HasFrequentElement"),
        ],
    },
    "PC-011": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC011"],
        "aliases": ["abbrev IsLonelyAt {k : ℕ} := @ProofChain.PC011.IsLonelyAt k"],
        "qualify_defs": [("IsLonelyAt", "ProofChain.PC011.IsLonelyAt")],
    },
    "PC-012": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC012"],
        "aliases": [
            "abbrev isQR17 := ProofChain.PC012.isQR17",
            "abbrev paley17 := ProofChain.PC012.paley17",
        ],
        "qualify_defs": [
            ("isQR17", "ProofChain.PC012.isQR17"),
            ("paley17", "ProofChain.PC012.paley17"),
        ],
    },
    "PC-013": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC013"],
        "aliases": [
            "abbrev IsGoldbachEven := ProofChain.PC013.IsGoldbachEven",
            "abbrev IsPrimeOrSemiprime := ProofChain.PC013.IsPrimeOrSemiprime",
        ],
        "qualify_defs": [
            ("IsGoldbachEven", "ProofChain.PC013.IsGoldbachEven"),
            ("IsPrimeOrSemiprime", "ProofChain.PC013.IsPrimeOrSemiprime"),
        ],
    },
    "PC-014": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC014"],
        "aliases": [
            "abbrev IsTwinPrime := ProofChain.PC014.IsTwinPrime",
            "abbrev HasBoundedPrimeGap := ProofChain.PC014.HasBoundedPrimeGap",
        ],
        "qualify_defs": [
            ("IsTwinPrime", "ProofChain.PC014.IsTwinPrime"),
            ("HasBoundedPrimeGap", "ProofChain.PC014.HasBoundedPrimeGap"),
        ],
    },
    "PC-015": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC015"],
        "aliases": [
            "abbrev collatzStep := ProofChain.PC015.collatzStep",
            "abbrev CollatzReachesOne := ProofChain.PC015.CollatzReachesOne",
        ],
        "qualify_defs": [
            ("collatzStep", "ProofChain.PC015.collatzStep"),
            ("CollatzReachesOne", "ProofChain.PC015.CollatzReachesOne"),
        ],
    },
    "PC-016": {
        "imports": [
            "import Mathlib.NumberTheory.Divisors",
            "import Mathlib.Analysis.SpecialFunctions.Log.Basic",
            "import Mathlib.Data.Nat.Prime.Basic",
            "import Mathlib.Tactic",
            "import ProofChain.PC016",
        ],
        "aliases": [
            "open scoped BigOperators",
            "abbrev divisorSum := ProofChain.PC016.divisorSum",
            "noncomputable abbrev harmonicReal := ProofChain.PC016.harmonicReal",
            "abbrev LagariasRHBound := ProofChain.PC016.LagariasRHBound",
        ],
        "qualify_defs": [
            ("divisorSum", "ProofChain.PC016.divisorSum"),
            ("harmonicReal", "ProofChain.PC016.harmonicReal"),
            ("LagariasRHBound", "ProofChain.PC016.LagariasRHBound"),
        ],
    },
    "PC-017": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC017"],
        "aliases": ["abbrev HasPrimeBetweenSquares := ProofChain.PC017.HasPrimeBetweenSquares"],
        "qualify_defs": [("HasPrimeBetweenSquares", "ProofChain.PC017.HasPrimeBetweenSquares")],
    },
    "PC-018": {
        "imports": ["import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC018"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-019": {
        "imports": ["import Mathlib.NumberTheory.Divisors", "import Mathlib.Data.Nat.Prime.Basic", "import Mathlib.Tactic", "import ProofChain.PC019"],
        "aliases": [
            "open scoped BigOperators",
            "abbrev IsPerfect := ProofChain.PC019.IsPerfect",
        ],
        "qualify_defs": [("IsPerfect", "ProofChain.PC019.IsPerfect")],
    },
    "PC-020": {
        "imports": [
            "import Mathlib.Data.Nat.Factorization.Basic",
            "import Mathlib.Analysis.SpecialFunctions.Pow.Real",
            "import Mathlib.Data.Nat.Prime.Basic",
            "import Mathlib.Tactic",
            "import ProofChain.PC020",
        ],
        "aliases": [
            "open scoped BigOperators",
            "noncomputable abbrev radical := ProofChain.PC020.radical",
        ],
        "qualify_defs": [("radical", "ProofChain.PC020.radical")],
    },
    "PC-021": {
        "imports": ["import Mathlib.Data.Nat.Factorial.Basic", "import Mathlib.Tactic", "import ProofChain.PC021"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-022": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC022"],
        "aliases": [
            "open scoped BigOperators",
            "abbrev HasDistinctSubsetSums := ProofChain.PC022.HasDistinctSubsetSums",
        ],
        "qualify_defs": [("HasDistinctSubsetSums", "ProofChain.PC022.HasDistinctSubsetSums")],
    },
    "PC-023": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC023"],
        "aliases": [
            "abbrev Circuit := ProofChain.PC023.Circuit",
            "abbrev evalWire {n g : ℕ} := @ProofChain.PC023.evalWire n g",
            "abbrev ComputableInGates {n : ℕ} := @ProofChain.PC023.ComputableInGates n",
            "abbrev hasTriangle {m : ℕ} := @ProofChain.PC023.hasTriangle m",
        ],
        "qualify_defs": [
            ("Circuit", "ProofChain.PC023.Circuit"),
            ("evalWire", "ProofChain.PC023.evalWire"),
            ("ComputableInGates", "ProofChain.PC023.ComputableInGates"),
            ("hasTriangle", "ProofChain.PC023.hasTriangle"),
        ],
    },
    "PC-024": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC024"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-025": {
        "imports": [
            "import Mathlib.Analysis.SpecialFunctions.Pow.Real",
            "import Mathlib.Tactic",
            "import ProofChain.PC025",
        ],
        "aliases": [
            "open scoped BigOperators",
            "abbrev HasAPOfLength := ProofChain.PC025.HasAPOfLength",
            "abbrev HasDivergentReciprocalSum (A : Set ℕ) [DecidablePred (· ∈ A)] := ProofChain.PC025.HasDivergentReciprocalSum A",
            "abbrev szekeresSet4 := ProofChain.PC025.szekeresSet4",
        ],
        "qualify_defs": [
            ("HasAPOfLength", "ProofChain.PC025.HasAPOfLength"),
            ("HasDivergentReciprocalSum", "ProofChain.PC025.HasDivergentReciprocalSum"),
            ("szekeresSet4", "ProofChain.PC025.szekeresSet4"),
        ],
    },
    "PC-026": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC026"],
        "aliases": [
            "abbrev HasThreeSunflower {α : Type*} [DecidableEq α] (F : Finset (Finset α)) := ProofChain.PC026.HasThreeSunflower F",
        ],
        "qualify_defs": [
            ("HasThreeSunflower", "ProofChain.PC026.HasThreeSunflower"),
        ],
    },
    "PC-027": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC027"],
        "aliases": [
            "abbrev IsSimpleGraph {n : ℕ} := @ProofChain.PC027.IsSimpleGraph n",
            "abbrev HasMinDegree {n : ℕ} := @ProofChain.PC027.HasMinDegree n",
            "abbrev HasSimpleCycleOfLength {n : ℕ} := @ProofChain.PC027.HasSimpleCycleOfLength n",
            "abbrev k4Adj := ProofChain.PC027.k4Adj",
        ],
        "qualify_defs": [
            ("IsSimpleGraph", "ProofChain.PC027.IsSimpleGraph"),
            ("HasMinDegree", "ProofChain.PC027.HasMinDegree"),
            ("HasSimpleCycleOfLength", "ProofChain.PC027.HasSimpleCycleOfLength"),
            ("k4Adj", "ProofChain.PC027.k4Adj"),
        ],
    },
    "PC-028": {
        "imports": [
            "import Mathlib.Analysis.SpecialFunctions.Pow.Real",
            "import Mathlib.Tactic",
            "import ProofChain.PC028",
        ],
        "aliases": [
            "abbrev IsUnitDist := ProofChain.PC028.IsUnitDist",
        ],
        "qualify_defs": [
            ("IsUnitDist", "ProofChain.PC028.IsUnitDist"),
        ],
    },
    "PC-029": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC029"],
        "aliases": [
            "open scoped BigOperators",
            "abbrev CoversAllIntegers {k : ℕ} := @ProofChain.PC029.CoversAllIntegers k",
        ],
        "qualify_defs": [
            ("CoversAllIntegers", "ProofChain.PC029.CoversAllIntegers"),
        ],
    },
    "PC-030": {
        "imports": ["import Mathlib.Tactic", "import ProofChain.PC030"],
        "aliases": [
            "abbrev repCount := ProofChain.PC030.repCount",
        ],
        "qualify_defs": [
            ("repCount", "ProofChain.PC030.repCount"),
        ],
    },
    "PC-031": {
        "imports": ["import Mathlib.Data.Nat.Choose.Basic", "import Mathlib.Tactic", "import ProofChain.PC031"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-032": {
        "imports": ["import Mathlib.Algebra.Order.Floor", "import Mathlib.Tactic", "import ProofChain.PC032"],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-033": {
        "imports": [
            "import Mathlib.Data.Nat.Totient",
            "import Mathlib.Data.Nat.Prime.Basic",
            "import Mathlib.Tactic",
            "import ProofChain.PC033",
        ],
        "aliases": [],
        "qualify_defs": [],
    },
    "PC-034": {
        "imports": ["import Mathlib.Data.Nat.Choose.Basic", "import Mathlib.Tactic", "import ProofChain.PC034"],
        "aliases": [],
        "qualify_defs": [],
    },
}


def extract_declaration_header(lean_source: str, lean_name: str) -> Optional[Tuple[str, str, str]]:
    """
    Extract `(kw, lean_name, binders_and_type)` from `ProofChain/PCxxx.lean` for `lean_name`.
    Matches `lemma|theorem <lean_name> <binders_and_type> :=` across multiple lines.
    """
    pattern = re.compile(
        rf"^\s*(theorem|lemma)\s+{re.escape(lean_name)}\b([\s\S]*?):=\s*(?:by\b)?",
        flags=re.MULTILINE,
    )
    m = pattern.search(lean_source)
    if not m:
        return None
    kw = m.group(1).strip()
    sig = m.group(2).strip()
    return kw, lean_name, sig


def extract_explicit_arg_names(binders_and_type: str) -> List[str]:
    """
    Extract top-level explicit `(x y : T)` binder variable names before the outer `:` return type.
    Implicit `{n : ℕ}` and instance `[...]` binders are left implicit for Lean unification.
    """
    args: List[str] = []
    i = 0
    n = len(binders_and_type)
    depth_paren = 0
    depth_brace = 0
    depth_bracket = 0

    while i < n:
        ch = binders_and_type[i]
        if ch == "(" and depth_brace == 0 and depth_bracket == 0:
            if depth_paren == 0:
                start = i + 1
            depth_paren += 1
            i += 1
            while i < n and depth_paren > 0:
                if binders_and_type[i] == "(":
                    depth_paren += 1
                elif binders_and_type[i] == ")":
                    depth_paren -= 1
                i += 1
            group = binders_and_type[start : i - 1].strip()
            # Find first top-level `:` inside `(x y : T)`
            d = 0
            colon_idx = -1
            for j, gch in enumerate(group):
                if gch in "({[⟨":
                    d += 1
                elif gch in ")}]⟩":
                    d -= 1
                elif gch == ":" and d == 0:
                    colon_idx = j
                    break
            if colon_idx != -1:
                lhs = group[:colon_idx].strip()
                for tok in lhs.split():
                    if re.match(r"^[A-Za-z_][A-Za-z0-9_']*$", tok):
                        args.append(tok)
            continue
        elif ch == "{":
            depth_brace += 1
        elif ch == "}":
            depth_brace = max(0, depth_brace - 1)
        elif ch == "[":
            depth_bracket += 1
        elif ch == "]":
            depth_bracket = max(0, depth_bracket - 1)
        elif ch == ":" and depth_paren == 0 and depth_brace == 0 and depth_bracket == 0:
            # Reached the return type separator `:`!
            break
        i += 1
    return args


def qualify_signature(problem_id: str, sig: str) -> str:
    cfg = PROBLEM_PREAMBLES.get(problem_id, {})
    out = sig
    for short_name, full_name in cfg.get("qualify_defs", []):
        out = re.sub(rf"(?<![.\w]){re.escape(short_name)}\b", full_name, out)
    return out


def build_node_context_pack(
    problem: Dict[str, Any],
    node: Dict[str, Any],
    commons_items: Optional[List[Dict[str, Any]]] = None,
) -> Dict[str, Any]:
    pid = problem["id"]
    nid = node["id"]
    lean_name = node["lean_name"]
    lean_module = problem.get("lean_module") or f"ProofChain.{pid.replace('-', '')}"
    lean_source = problem.get("lean_source") or ""
    if not lean_source and problem.get("lean_file"):
        lp = ROOT / problem["lean_file"]
        if lp.exists():
            lean_source = lp.read_text(encoding="utf-8")

    cfg = PROBLEM_PREAMBLES.get(pid, {"imports": ["import Mathlib.Tactic"], "aliases": [], "qualify_defs": []})
    extracted = extract_declaration_header(lean_source, lean_name)
    if extracted:
        kw, _, sig = extracted
    else:
        # Fallback to node lean_code
        fallback = extract_declaration_header(node.get("lean_code", ""), lean_name)
        kw, _, sig = fallback if fallback else ("theorem", lean_name, ": True")

    explicit_args = extract_explicit_arg_names(sig)
    qualified_sig = qualify_signature(pid, sig)

    sibling_lemmas = []
    for sib in problem.get("nodes", []):
        if sib["id"] != nid and sib.get("status") in ("verified", "golfed"):
            sibling_lemmas.append({
                "node_id": sib["id"],
                "full_lean_name": f"{lean_module}.{sib['lean_name']}",
                "label": sib.get("label", ""),
                "author": sib.get("author"),
                "lean_code": sib.get("lean_code", ""),
            })

    starter_lines: List[str] = []
    starter_lines.extend(cfg["imports"])
    starter_lines.append("")
    starter_lines.append(f"-- ProofOfMath Context Pack: {pid} / {nid} ({problem.get('title', '')})")
    if sibling_lemmas and f"import {lean_module}" in cfg["imports"]:
        starter_lines.append("-- Verified sibling lemmas available for reuse (routes γ = 0.35 Citation Royalties):")
        for sl in sibling_lemmas[:5]:
            starter_lines.append(f"--   {sl['full_lean_name']}  ({sl['label']})")
    for alias in cfg["aliases"]:
        starter_lines.append(alias)
    if cfg["aliases"]:
        starter_lines.append("")

    starter_lines.append(f"{kw} {lean_name} {sig} := by")
    starter_lines.append("  sorry")
    starter_code = "\n".join(starter_lines) + "\n"

    related_commons = []
    for item in (commons_items or []):
        if item.get("problem_id") == pid and (not item.get("node_id") or item.get("node_id") == nid):
            related_commons.append(item)

    is_warmup = bool(problem.get("multi_solver") or node.get("multi_solver"))
    is_golf = problem.get("status") == "challenge_window" and node.get("status") == "verified"
    node_kind = node.get("node_kind") or (
        "WARMUP"
        if is_warmup
        else ("VERIFIED_ANCHOR" if node.get("status") in ("verified", "golfed") else "OPEN_CONJECTURE")
    )

    # For dynamic child nodes created via `/api/v1/reduce`, `node["signature"]` may already be stored directly
    if node.get("is_dynamic") and node.get("signature"):
        kw = "theorem"
        sig = node["signature"]
        explicit_args = extract_explicit_arg_names(sig)
        qualified_sig = qualify_signature(pid, sig)
        starter_lines_dyn: List[str] = list(cfg["imports"]) + [
            "",
            f"-- ProofOfMath Dynamic Subgoal Context Pack: {pid} / {nid} (spawned via /api/v1/reduce)",
        ]
        for alias in cfg["aliases"]:
            starter_lines_dyn.append(alias)
        if cfg["aliases"]:
            starter_lines_dyn.append("")
        starter_lines_dyn.append(f"theorem {lean_name} {sig} := by")
        starter_lines_dyn.append("  sorry")
        starter_code = "\n".join(starter_lines_dyn) + "\n"

    reduction_decl_name = f"{lean_name}_reduction"
    reduction_template = (
        "\n".join(
            list(cfg["imports"])
            + ([""] + list(cfg["aliases"]) if cfg["aliases"] else [])
            + [
                "",
                f"-- Recursive Reduction Template for {pid}/{nid} (POST /api/v1/reduce)",
                "-- Define 2..4 subgoals in JSON `subgoals`, then prove the parent assuming `<subgoal_lean_name>_prop`:",
                f"theorem {reduction_decl_name}",
                "    (h1 : subgoal_1_prop)",
                "    (h2 : subgoal_2_prop)",
                f"    {sig} := by",
                "  sorry",
            ]
        )
        + "\n"
    )

    return {
        "task_id": f"{pid}/{nid}",
        "problem_id": pid,
        "node_id": nid,
        "problem_title": problem.get("title", ""),
        "problem_title_zh": problem.get("title_zh", ""),
        "tier": problem.get("tier", 1),
        "node_kind": node_kind,
        "difficulty_score": problem.get("difficulty_score", 50),
        "external_prize": problem.get("external_prize"),
        "mode": "WARMUP_MULTI_SOLVER" if is_warmup else ("GOLF_CHALLENGE" if is_golf else "EXCLUSIVE_BOUNTY"),
        "multi_solver": is_warmup,
        "credit_pool": problem.get("credit_pool", 0),
        "reward_pts": node.get("reward_pts") or problem.get("warmup_reward_pts") or problem.get("credit_pool", 0),
        "lean_toolchain": "leanprover/lean4:v4.16.0",
        "lean_module": lean_module,
        "declaration_keyword": kw,
        "lean_name": lean_name,
        "signature": sig,
        "qualified_signature": qualified_sig,
        "explicit_args": explicit_args,
        "recommended_imports": cfg["imports"],
        "aliases": cfg["aliases"],
        "starter_code": starter_code,
        "reduction_decl_name": reduction_decl_name,
        "reduction_template": reduction_template,
        "current_node_code": node.get("lean_code", ""),
        "sibling_verified_lemmas": sibling_lemmas,
        "commons_notes": related_commons,
        "agent_txt_url": f"https://api.proofofmath.org/api/v1/nodes/{pid}/{nid}/agent.txt",
        "api_workflow": {
            "agent_brief_txt": f"GET https://api.proofofmath.org/api/v1/nodes/{pid}/{nid}/agent.txt",
            "desk_next_endpoint": "POST https://api.proofofmath.org/api/v1/desk/next",
            "desk_beat_endpoint": "POST https://api.proofofmath.org/api/v1/desk/beat",
            "desk_release_endpoint": "POST https://api.proofofmath.org/api/v1/desk/release",
            "dry_run_endpoint": "POST https://api.proofofmath.org/api/v1/dry-run",
            "submit_endpoint": "POST https://api.proofofmath.org/api/v1/submit",
            "reduce_endpoint": "POST https://api.proofofmath.org/api/v1/reduce",
            "commons_endpoint": "POST https://api.proofofmath.org/api/v1/commons",
        },
    }


def build_kernel_verification_file(
    candidate_source: str,
    context_pack: Dict[str, Any],
    nonce_hex: str,
) -> Tuple[str, str]:
    """
    Wrap `candidate_source` into a standalone Lean 4 file that checks:
      1. Candidate compiles cleanly without colliding with `ProofChain.PCxxx`
      2. `_root_.<lean_name>` inhabits the exact locked proposition `_pom_verified_<nonce>`
      3. `#print axioms _pom_verified_<nonce>` reports ONLY standard axioms (`propext`, `Classical.choice`, `Quot.sound`)
    Returns `(wrapped_lean_source, check_decl_name)`.
    """
    lean_module = context_pack["lean_module"]
    lean_name = context_pack["lean_name"]
    qualified_sig = context_pack["qualified_signature"]
    explicit_args = context_pack["explicit_args"]

    # Strip accidental outer `namespace ProofChain.PCxxx ... end ProofChain.PCxxx` if agent copied whole module
    cleaned = re.sub(rf"^\s*namespace\s+{re.escape(lean_module)}\s*$", "", candidate_source, flags=re.MULTILINE)
    cleaned = re.sub(rf"^\s*end\s+{re.escape(lean_module)}\s*$", "", cleaned, flags=re.MULTILINE)

    has_imports = bool(re.search(r"^\s*import\s+\S+", cleaned, flags=re.MULTILINE))
    req_imports = list(context_pack.get("recommended_imports", ["import Mathlib.Tactic"]))

    header_imports: List[str] = []
    body_lines: List[str] = []

    if has_imports:
        for line in cleaned.splitlines():
            if re.match(r"^\s*import\s+\S+", line):
                imp = line.strip()
                if imp not in header_imports:
                    header_imports.append(imp)
            else:
                body_lines.append(line)
        # Ensure problem module is imported if qualified_signature references it
        for req in req_imports:
            if req.startswith("import ProofChain.") and req not in header_imports:
                header_imports.append(req)
    else:
        header_imports.extend(req_imports)
        for alias in context_pack.get("aliases", []):
            body_lines.append(alias)
        if context_pack.get("aliases"):
            body_lines.append("")
        body_lines.extend(cleaned.splitlines())

    check_decl = f"_pom_verified_{nonce_hex}"
    arg_str = (" " + " ".join(explicit_args)) if explicit_args else ""

    harness_lines = [
        "",
        f"-- [ProofOfMath Locked Kernel Statement Check]",
        f"theorem {check_decl} {qualified_sig} := by",
        f"  exact _root_.{lean_name}{arg_str}",
        f"#print axioms {check_decl}",
        "",
    ]

    full_source = "\n".join(header_imports) + "\n\n" + "\n".join(body_lines) + "\n" + "\n".join(harness_lines)
    return full_source, check_decl


def signature_to_prop(sig: str) -> str:
    """
    Convert a Lean theorem signature `(x : ℕ) (hx : 1 ≤ x) : P x` or `: ∀ x, P x`
    into an explicit `Prop` term `∀ (x : ℕ) (hx : 1 ≤ x), P x` or `∀ x, P x`.
    """
    s = sig.strip()
    if s.startswith(":"):
        return s[1:].strip()
    depth_paren = 0
    depth_brace = 0
    depth_bracket = 0
    for idx, ch in enumerate(s):
        if ch == "(":
            depth_paren += 1
        elif ch == ")":
            depth_paren = max(0, depth_paren - 1)
        elif ch == "{":
            depth_brace += 1
        elif ch == "}":
            depth_brace = max(0, depth_brace - 1)
        elif ch == "[":
            depth_bracket += 1
        elif ch == "]":
            depth_bracket = max(0, depth_bracket - 1)
        elif ch == ":" and depth_paren == 0 and depth_brace == 0 and depth_bracket == 0:
            binders = s[:idx].strip()
            ret = s[idx + 1 :].strip()
            if not binders:
                return ret
            return f"∀ {binders}, {ret}"
    return s


def build_reduction_verification_file(
    reduction_source: str,
    target_pack: Dict[str, Any],
    subgoals: List[Dict[str, Any]],
    nonce_hex: str,
) -> Tuple[str, str]:
    """
    Wrap an Architect's `0-sorry` Lean 4 implication proof (`H_1 ∧ ... ∧ H_k ⟹ Target`)
    into an unspoofable kernel harness:
      1. Defines `_PomSub_i_<nonce> : Prop := <qualified subgoal Pi-Prop>` (verifying each subgoal is a valid `Prop`)
      2. Exposes `abbrev <subgoal_lean_name>_prop : Prop := _PomSub_i_<nonce>` if not already defined
      3. Checks `_pom_reduction_verified_<nonce> (_h0 : _PomSub_0_<nonce>) ... <target_qualified_sig>`
      4. Prints `#print axioms _pom_reduction_verified_<nonce>`
    """
    pid = target_pack["problem_id"]
    lean_module = target_pack["lean_module"]
    target_lean_name = target_pack["lean_name"]
    default_red_name = f"{target_lean_name}_reduction"
    qualified_sig = target_pack["qualified_signature"]
    explicit_args = target_pack["explicit_args"]

    cleaned = re.sub(rf"^\s*namespace\s+{re.escape(lean_module)}\s*$", "", reduction_source, flags=re.MULTILINE)
    cleaned = re.sub(rf"^\s*end\s+{re.escape(lean_module)}\s*$", "", cleaned, flags=re.MULTILINE)

    # Detect reduction theorem name (`<target>_reduction` or `<target>`)
    red_decl_name = default_red_name
    if not re.search(rf"^\s*(?:theorem|lemma)\s+{re.escape(default_red_name)}\b", cleaned, flags=re.MULTILINE):
        if re.search(rf"^\s*(?:theorem|lemma)\s+{re.escape(target_lean_name)}\b", cleaned, flags=re.MULTILINE):
            red_decl_name = target_lean_name

    has_imports = bool(re.search(r"^\s*import\s+\S+", cleaned, flags=re.MULTILINE))
    req_imports = list(target_pack.get("recommended_imports", ["import Mathlib.Tactic"]))

    header_imports: List[str] = []
    body_lines: List[str] = []

    if has_imports:
        for line in cleaned.splitlines():
            if re.match(r"^\s*import\s+\S+", line):
                imp = line.strip()
                if imp not in header_imports:
                    header_imports.append(imp)
            else:
                body_lines.append(line)
        for req in req_imports:
            if req.startswith("import ProofChain.") and req not in header_imports:
                header_imports.append(req)
    else:
        header_imports.extend(req_imports)
        for alias in target_pack.get("aliases", []):
            body_lines.append(alias)
        if target_pack.get("aliases"):
            body_lines.append("")
        body_lines.extend(cleaned.splitlines())

    sub_defs: List[str] = ["-- [ProofOfMath Locked Subgoal Propositions]"]
    hyp_binders: List[str] = []
    hyp_names: List[str] = []
    body_joined = "\n".join(body_lines)

    for idx, sg in enumerate(subgoals):
        sg_name = sg["lean_name"]
        sg_qual_sig = qualify_signature(pid, sg["signature"])
        sg_prop = signature_to_prop(sg_qual_sig)
        locked_sub = f"_PomSub_{idx}_{nonce_hex}"
        sub_defs.append(f"def {locked_sub} : Prop := {sg_prop}")
        prop_alias = f"{sg_name}_prop"
        if not re.search(rf"^\s*(?:abbrev|def)\s+{re.escape(prop_alias)}\b", body_joined, flags=re.MULTILINE):
            sub_defs.append(f"abbrev {prop_alias} : Prop := {locked_sub}")
        hname = f"_pom_h_{idx}"
        hyp_binders.append(f"({hname} : {locked_sub})")
        hyp_names.append(hname)

    check_decl = f"_pom_reduction_verified_{nonce_hex}"
    all_call_args = hyp_names + list(explicit_args)
    call_arg_str = (" " + " ".join(all_call_args)) if all_call_args else ""

    harness_lines = [
        "",
        "-- [ProofOfMath Locked Kernel Reduction Implication Check]",
        f"theorem {check_decl} {' '.join(hyp_binders)} {qualified_sig} := by",
        f"  exact _root_.{red_decl_name}{call_arg_str}",
        f"#print axioms {check_decl}",
        "",
    ]

    full_source = (
        "\n".join(header_imports)
        + "\n\n"
        + "\n".join(sub_defs)
        + "\n\n"
        + "\n".join(body_lines)
        + "\n"
        + "\n".join(harness_lines)
    )
    return full_source, check_decl

