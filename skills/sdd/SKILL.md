---
name: sdd
description: "Spec-Driven Development (SDD) workflow (Scope -> Specify -> Execute -> Verify & Accept -> Closeout) for locking an intent contract before implementation. Trigger for cross-module changes, API/schema/protocol/contract changes, high-risk migrations, upstream OSS contributions, or ambiguous requirements; skip for small, unambiguous changes with none of these risks."
---

# Spec-Driven Development (SDD)

A 5-step workflow (`Scope -> Specify -> Execute -> Verify & Accept -> Closeout`) that locks intent, boundaries, and verification criteria before coding—without micromanaging implementation details.

## 1. Scope & Constraints

- **Scope by Impact, Not Size**: Decide whether SDD applies based on architectural impact—module boundaries, contracts/protocols, migration risk, external OSS governance, or requirement ambiguity—rather than raw file count.
- **Proportional Overhead**: Keep spec depth, review ceremony, and coordination cost proportional to task risk so checkpoints never consume more time or human attention than they save.
- **Mount Repo & Community Constraints**: Read authoritative repo governance (`CONTRIBUTING.md`, local `AGENTS.md`/`CLAUDE.md`, CI/lint rules, and existing project notes if present). Fold only task-relevant rules into the spec's `Not-What` or invariants.
- **Spec Placement & Upstream Hygiene**:
  - Owned repos: keep working specs in-repo (e.g., `<repo>/docs/specs/` or `<repo>/.agents/specs/`).
  - Upstream OSS: keep working specs outside the upstream repo (e.g., `<workspace>/.agents/straw-hat/specs/<project>-<slug>.md`) so upstream `git status` stays clean. Align lightly with maintainers after drafting the spec and before freezing/coding; always obtain `mr.0` sign-off before posting externally.

## 2. Specify

Produce a concise living delta spec bound to the **`Baseline Commit SHA`** before writing code:

- **Facts vs. Assumptions**: Separate verified codebase/runtime facts from unverified assumptions or open questions. Resolve critical ambiguities with `mr.0` before freezing.
- **Intent Contract**:
  - `What / Not-What / Invariants` (zero pseudocode; state required behavior and forbidden regressions, not implementation steps).
  - **Interfaces & Schemas**: Pin public/cross-module APIs, data shapes, protocol contracts, and error semantics.
  - **Blast Radius**: Define allowed touch areas, forbidden paths, and downstream/compatibility impact.
  - **Acceptance Criteria (ACs)**: Numbered, testable outcomes (`AC-01`, `AC-02`, ...).
  - **Executable Counterexample**: At least one concrete, runnable repro or boundary test that fails on the broken/missing behavior and passes only when the invariant holds.
- **Two-Question Self-Check** (before freezing):
  1. *Falsifiability*: Could a wrong or incompatible implementation still pass this spec? If yes, tighten the contract, invariant, or counterexample.
  2. *Freedom*: Does any line prescribe an arbitrary `How` instead of a required `What` or invariant? If yes, relax or remove it.
- **Freeze Rule**: Coding starts only after the spec is frozen against the `Baseline Commit SHA`. Only changes to contract, scope, or ACs require re-freezing.

## 3. Execute

- **Implementation Freedom**: Satisfy `What / Not-What / Invariants` and the Blast Radius freely. Do not micromanage internal design.
- **Justified Complexity**: Prefer the simplest implementation that satisfies the contract; introduce extra abstraction or complexity only when justified by a real invariant or constraint.
- **Test Ratchet**: Verify incrementally as you build. Never weaken, skip, or delete existing test assertions without explicit `mr.0` approval.
- **`Drift = Stop`**: If implementation exposes a contract conflict, violated assumption, or scope expansion, stop immediately. Surface the conflict (recording the surprise/decision briefly when material) and re-freeze the spec before continuing.

## 4. Verify & Accept

- **Real-Boundary Evidence**: Run the executable counterexample and real boundary checks—reproduce failure on baseline when applicable and prove pass on head. Do not substitute mocks for the boundary under test.
- **SHA-Bound Independent Review**: Bind delivery and independent review to the frozen spec, `Baseline Commit SHA`, branch, and **`Head Commit SHA`**. Any new commit after approval invalidates prior review.
- **Challenge Intent, Not Only Code**: The implementer supplies reproducible evidence per AC (expected behavior, exact command/observation); the reviewer independently verifies the evidence **and challenges whether the frozen spec itself still matches `mr.0`'s intent**.
- **Strict Verdict & `mr.0` Sovereignty**: Assign each AC `PASS`, `FAIL`, or `UNVERIFIED`. Both `FAIL` and `UNVERIFIED` block merge. Final merge and external OSS posting remain `mr.0` sovereignty.

## 5. Closeout

- **No Zombie Specs**: Post-merge, archive or delete the ephemeral working spec so stale contracts cannot mislead future work.
- **Promote Lasting Value**: When the work uncovered durable invariants, redlines, or regression risks, encode them into automated tests or durable project docs/notes (skip if nothing lasting emerged).
