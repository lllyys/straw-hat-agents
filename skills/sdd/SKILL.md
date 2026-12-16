---
name: sdd
description: "Lightweight Spec-Driven Development (SDD) workflow for producing a 1-page living delta spec before implementation. Trigger for cross-module (>= 3 files) changes, protocol/data-contract changes, controlled upstream OSS contributions, or ambiguous boundaries. Skip for single-file fixes or clear small refactors (< 3 files) only when none of those mandatory triggers apply."
---

# Spec-Driven Development (SDD)

Produce a frozen, verifiable **1-Page Living Delta Spec** before coding so implementation and cross-model review share an exact contract without micromanaging `How`.

## 1. Tiered Entry Gate

- **Mandatory Triggers** (override exemptions): cross-module (`>= 3` files) changes, protocol/data-contract changes, controlled upstream OSS contributions, or ambiguous scope boundaries.
- **Skip SDD**: single-file fixes or clear small refactors (`< 3` files) **only when none of the mandatory triggers apply** (e.g., never skip a single-file protocol/contract change or controlled upstream OSS contribution).

## 2. Dynamic Repo Constraint Mount (Gate 0)

Before drafting the spec, read:
- Target repo governance (`CONTRIBUTING.md`, CI/linter configs, repo conventions).
- Local private L2 notes (`.agents/straw-hat/memory/<project-slug>.md`), if present.

Distill **only task-relevant rules** into `Not-What` redlines. Never copy-paste directory trees or obvious boilerplate.

## 3. 1-Page Living Delta Spec (`<= 120` Lines, 5 Hard Slots)

Keep the working spec concise (`<= 120` lines) with these five mandatory slots:

1. **Goal & Non-Goals**: one-line goal plus explicit out-of-scope boundaries.
2. **Delta Contract & Invariants**: `Added / Modified / Removed` interfaces or states plus system invariants. Zero pseudocode.
3. **Blast Radius (File Allowlist & Forbidden Paths)**: mutually exclusive file scope for safe parallel work.
4. **Verification & Test Ratchet**:
   - Exact verification commands and concrete boundary cases.
   - **At least 1 independent counterexample** that breaks a naive or wrong implementation.
   - **Test Ratchet**: never weaken, skip, or delete existing test assertions without `mr.0` approval.
   - **Criteria-to-Evidence mapping**: delivery and review must map each acceptance criterion to observed command/test evidence.
5. **Surprises & Decision Log**: **Drift = Stop** — if code reality contradicts the frozen spec, log 1 line here and escalate instead of silently expanding scope.

## 4. Spec Location & Version Lock (`Spec vN`)

- **Owned repos**: in-repo at `<repo>/docs/specs/` or `<repo>/.agents/specs/`.
- **Upstream OSS repos (external)**: `<workspace>/.agents/straw-hat/specs/<project>-<slug>.md` (shared across isolated git worktrees with zero sub-repo git pollution).
- **Version Lock**: always pass the spec's absolute path and frozen version (`Spec vN`) to both implementers and cross-model reviewers. Any mid-flight change requires re-freezing as `Spec vN+1`.
- **Commit SHA Binding**: record **`Baseline Commit SHA`** in the frozen spec header (preventing stale-snapshot analysis and baseline drift), and bind delivery plus cross-model blind review to the branch and **`Head Commit SHA`** (any new commit after approval invalidates the review and requires re-review).

## 5. Ephemeral Plan, Permanent Invariants

- Archive or remove the working spec once merged to prevent zombie docs.
- Distill only lasting, non-obvious architectural redlines (`1–3` lines) into L2 private project notes or automated tests.

## 6. Soft Space & Sovereignty (Bitter Lesson)

- Apply the **4 granularity stress tests** (*"Block wrong successes, leave right paths open, delete useless constraints."*):
  - **Cheat**: Can a wrong implementation still pass every check? (If yes, tighten the invariant or add a counterexample.)
  - **Divergence**: Could two engineers read this spec and build incompatible contracts? (If yes, pin the boundary.)
  - **Trade-off**: Does this line lock in an arbitrary `How` instead of a real requirement? (If yes, relax it.)
  - **Deletion**: If this line is deleted, could a wrong implementation suddenly pass? (If no, delete it.)
- Specify only **What / Not-What / Invariants / Verify**; never write pseudocode or micromanage **How**.
- **External OSS Sovereignty**: upstream OSS comments, Issues, and PRs always require `mr.0` review before posting.
- **Upstream OSS Alignment Timing**: for external OSS contributions, align lightly with maintainers **after repo research and drafting the 1-page spec, and BEFORE freezing `Spec v1` and writing code** — bringing code-backed specific questions and a recommended direction (while still requiring `mr.0` review before posting any external Issue/PR/comment).
