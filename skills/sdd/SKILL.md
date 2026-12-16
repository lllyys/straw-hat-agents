---
name: sdd
description: "Lightweight 5-step Spec-Driven Development (SDD) workflow (Scope -> Specify -> Execute -> Verify & Accept -> Archive) for producing a frozen 1-page living delta spec before implementation. Trigger for multi-module/cross-module logic, API/schema/protocol/contract changes, high-risk migrations, controlled upstream OSS contributions, or ambiguous requirements; skip only for small, clear changes when none of those mandatory triggers apply."
---

# Spec-Driven Development (SDD)

Converged 5-step backbone (`Scope -> Specify -> Execute -> Verify & Accept -> Archive`) to lock an exact contract before coding without micromanaging `How`.

## 1. Scope

- **Entry Gate**: trigger by **modules, contracts/protocols, or risk** (file count is only a reference, never a substitute for module count). Mandatory triggers — multi-module/cross-module logic, API/schema/protocol/contract changes, high-risk migrations, controlled upstream OSS contributions, or ambiguous requirements — override any small-change exemption.
- **Dynamic Repo Constraint Mount (Gate 0)**: read repo governance (`CONTRIBUTING.md`, local `AGENTS.md`/`CLAUDE.md`, CI/linter rules) and private L2 notes (`<workspace>/.agents/straw-hat/memory/<project-slug>.md`, if present); distill only task-relevant rules into `Not-What`.

## 2. Specify

- **1-Page Living Delta Spec (`<= 120` lines)**: include explicit AC IDs (`AC-01`, `AC-02`, ...), `What / Not-What / Invariants` (zero pseudocode), Blast Radius allowlist and forbidden paths, `>= 1` executable counterexample, and a `Surprises & Decision Log`.
- **Granularity Stress Tests**: *Cheat* (can a wrong build pass? tighten invariant/counterexample), *Divergence* (could two readers build incompatible contracts? pin boundary), *Trade-off* (locks an arbitrary `How`? relax it), *Deletion* (removing this line still blocks wrong builds? delete it).
- **Spec Location**: in-repo (`<repo>/docs/specs/` or `<repo>/.agents/specs/`) for owned repos; `<workspace>/.agents/straw-hat/specs/<project>-<slug>.md` for upstream OSS (never pollute upstream `git status`).
- **Upstream OSS Alignment Timing**: for external OSS contributions, align lightly with maintainers **after repo research and drafting the 1-page spec, and BEFORE freezing `Spec v1` and writing code** (always obtain `mr.0` review before posting any external Issue/PR/comment).
- **Freeze Lock & Versioning**: record `Spec vN` and **`Baseline Commit SHA`** in the spec header. **Only changes to contract, scope, or ACs bump `Spec vN`**; appending decision-log entries or observed evidence does NOT bump the version.

## 3. Execute

- **Controlled Implementation**: implement strictly against frozen ACs and the Blast Radius allowlist (Soft Space: satisfy `What / Not-What / Invariants`, never micromanage `How`).
- **Incremental Verification & Test Ratchet**: test incrementally as you build; never weaken, skip, or delete test assertions without `mr.0` approval.
- **`Drift = Stop`**: if implementation exposes a contract conflict or scope expansion, stop immediately, log 1 line in *Surprises & Decision Log*, and escalate to re-freeze `Spec vN+1`.

## 4. Verify & Accept

- **Execute the Counterexample**: run it directly — reproduce failure on broken/old behavior when applicable, and prove pass on the fixed implementation.
- **SHA-Bound Blind Review**: bind delivery and cross-model blind review to the frozen `Spec vN`, `Baseline Commit SHA`, branch, and **`Head Commit SHA`** (any new commit after approval invalidates prior review).
- **Acceptance Table** (put `Spec vN`, `Baseline Commit SHA`, and `Head Commit SHA` in the header, not extra columns):

| AC | Expected | Observed Evidence | Verdict |
| :--- | :--- | :--- | :--- |
| AC-01 | Concrete expectation | Exact command + observed output | PASS / FAIL / UNVERIFIED |

- **Independent Judgment**: implementer supplies reproducible evidence; reviewer independently verifies and assigns Verdict.
- **No Unverified Pass**: Verdict is strictly `PASS | FAIL | UNVERIFIED`; `FAIL` and `UNVERIFIED` block merge. Final merge and external OSS posting remain `mr.0` sovereignty.

## 5. Archive

- Post-merge, archive or delete the ephemeral working spec to prevent zombie docs.
- Distill only `1–3` lasting redlines or invariants into private L2 repo notes or automated tests.
