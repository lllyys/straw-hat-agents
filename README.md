# 🏴‍☠️ Straw Hat Crew — AI Agent Team

<p align="center">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a>
</p>

> Minimal, Markdown-driven multi-agent team configs for **T3 Code**, featuring a three-tier routing topology, platform-agnostic role personas, decoupled model routing, and cross-model code, integration, and plan reviews.

## 🧭 Philosophy

- **Three-Tier Topology & Single Dispatch Entry (Max Depth = 2)**: The **main thread (Depth 0)** acts strictly as an ultra-thin router—no business persona, only routing, verbatim relay, handoff logging, and emergency control. All business work enters through **Nami (Depth 1)**, the singleton coordinator: whenever Nami is idle or waiting on sub-tasks (`waiting_for_children`), she is treated as available and all user business requests route directly to her; only when Nami herself is busy (`working`) does the main thread route temporary message triage to read-only front-desk **Chopper**, alongside two read-only auxiliary exceptions (explicit status/handoff card requests, and on-demand async context triage for multi-project switches or long conversations). **Brook** is an independent Depth 1 English coach auxiliary exception dispatched directly by the main thread (excluded from concurrency budget, never touches code, never calls `delegate_task`) whose **trigger takes precedence over standard business routing**: for natural-language English, mixed Chinese/English, or explicit `@brook` / `brook` requests, the main thread dispatches only Brook (pre-spawning a standby Nami if needed, never simultaneously relaying the raw business message to Nami or Chopper); Brook provides corrections, a polished/translated final English prompt, and brief `Why` notes, and hands off actionable business requests directly to Nami via `[BROOK_HANDOFF]` without relaying back through the main thread. All execution crew run at **Depth 2** (leaf level) and must never spawn further sub-tasks. Except for **Usopp**'s **efficiency audits** (which report directly to you; his plan debates still deliver to Nami) and **Brook** (who outputs English coaching directly to the main thread / Depth 0 and hands off business requests directly to Nami), all other business crew members deliver back to Nami.
- **Flexible Concurrency & Conflict Guardrails**: No hard numeric cap on total active sub-tasks or coding instances (**Zoro / Sanji**, freely grouped by Nami based on coupled domains, file boundaries, and resources); **Chopper** and **Brook** do not count against any concurrency budget. Physical conflict guardrails remain strict: parallel coding requires strictly disjoint file ownership (shared contracts, lockfiles, and coupled migrations run serially), non-isolated shared checkouts in the same repository remain serial (≤ 1), and read-only tasks run freely in parallel while a single coupled domain progresses in order: `Plan Sign-off → Code Commit → Review`.
- **Cross-Model Verification & Integration Review**: Treat single-provider output as untrusted across both writes and reads. Every standalone code delivery (pinned to a branch and commit SHA) requires a read-only cross-vendor review by **Jinbe** (up to **2** revision rounds before escalating to you or Robin). Before merging multiple parallel branches in the same repo, a designated coding instance creates a temporary integration branch to run joint tests, followed by a final read-only integration review from Jinbe. Any new commit after approval automatically invalidates the prior review and requires re-review; final merge decisions stay with you. Major plans and deep research from **Robin** undergo cross-vendor **Verify / Debate** by **Usopp** before sign-off, paired with Usopp's cross-vendor efficiency audits.
- **Zero Duplication & Decoupled Models**: `crew/*.md` stay 100% platform/model/Git-command agnostic. Global defaults live in [`models.md`](models.md), overridable per workspace via `models.local.md`.

## 👥 Crew Roster

> The main thread (**Depth 0**) is an ultra-thin router that never reads business code or dispatches Depth 2 crew directly. The table below lists the Depth 1 coordinator, main-thread auxiliary exceptions (Chopper / Brook), and Depth 2 crew members.

| Member | File | Role | T3 Code Dispatch Mode |
| :--- | :--- | :--- | :--- |
| **Nami** | [`crew/nami.md`](crew/nami.md) | Navigator / **Depth 1** Coordinator & Sole Business Entry (singleton ≤ 1; task breakdown, dispatch, integration gate & synthesis) | `delegate_task` (`mode: "async"`, `interactionMode: "inherit"`, singleton ≤ 1) |
| **Zoro** | [`crew/zoro.md`](crew/zoro.md) | Swordsman / Core implementation & heavy lifting (Depth 2) | `delegate_task` (`implementation`, `worktree`, `default`, multi-instance capable) |
| **Sanji** | [`crew/sanji.md`](crew/sanji.md) | Cook / Parallel dev, refactoring, tests & edge cases (Depth 2) | `delegate_task` (`implementation`, `worktree`, `default`, multi-instance capable) |
| **Robin** | [`crew/robin.md`](crew/robin.md) | Archaeologist / Read-only architecture & parallel breakdown (Depth 2) | `delegate_task` (`design`, `plan`) |
| **Jinbe** | [`crew/jinbe.md`](crew/jinbe.md) | Helmsman / Read-only Code Review + daily ledger (3-tier archive: project/workspace `.agents/straw-hat/ledger/` or global `~/.agents/straw-hat/ledger/`) | Review: `delegate_task` (`review`, `plan`); Ledger: `schedule_task` (13:00 daily) |
| **Usopp** | [`crew/usopp.md`](crew/usopp.md) | Sniper / Read-only efficiency audit (**direct to user**) + cross-model plan Verify / Debate (**delivered to Nami**) | Audit: `schedule_task` (13:30 daily); Plan Debate: `delegate_task` (`review`, `plan`) |
| **Chopper** | [`crew/chopper.md`](crew/chopper.md) | Doctor / Busy-time front desk (only when Nami is busy) + read-only auxiliary exceptions (status/handoff cards, on-demand async triage; excluded from concurrency budget) | Async: `delegate_task` (`research`, `plan`, `mode: "async"`); Busy (Nami `working`)/status card: `mode: "wait"`, `timeoutMs: 12000` |
| **Brook** | [`crew/brook.md`](crew/brook.md) | Musician / English coach (Quick English Fix, Final Prompt, Why & direct `[BROOK_HANDOFF]` to Nami; Depth 1 auxiliary exception, excluded from concurrency budget) | Direct main-thread `delegate_task` (`mode: "async"`, `interactionMode: "default"`); hands off business requests directly via `t3_thread_send(namiThreadId, mode: "auto")` |

## 🚀 Quick Start

1. **Clone to Global Directory**
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```
2. **Enable in Any Project**
   - **Via `straw-hat-setup` Skill (Recommended)**: **Copy** [`skills/straw-hat-setup`](skills/straw-hat-setup/SKILL.md) as a real directory into your global skills folder (avoid symlinks, which can trigger path-protection blocks in hosts such as Antigravity; idempotent install/update: `mkdir -p ~/.agents/skills && rm -rf ~/.agents/skills/straw-hat-setup && cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup`; for Antigravity also run `mkdir -p ~/.gemini/config/skills && rm -rf ~/.gemini/config/skills/straw-hat-setup && cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.gemini/config/skills/straw-hat-setup`, or copy to `~/.claude/skills` / `~/.codex/skills`), then invoke `straw-hat-setup` in any project to auto-install `AGENTS.md` or view/configure `models.local.md`.
   - **Manual**:
     ```bash
     cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
     # Optional: root-only local ignore without polluting team Git history (worktree-safe via --git-common-dir)
     echo "/AGENTS.md" >> "$(git -C /path/to/your-project rev-parse --path-format=absolute --git-common-dir)/info/exclude"
     ```
3. **Optional Per-Project Model Override**
   Copy [`models.local.example.md`](models.local.example.md) to `<your-project>/models.local.md` (add `/models.local.md` to `.gitignore` or `info/exclude`) to override specific `(Role, Scenario)` entries. **Parent-directory lookup is supported** (nearest wins)—place one `models.local.md` in an outer workspace directory and all child projects inherit it automatically without duplicate setup.
4. **`Plan` / `Default` Mode Guardrail, Routing Wakeup & `interactionMode` Convention**
   Keep the main T3 Code thread in **`Plan`** mode during read-only planning or discussion as an accidental-edit guardrail; switch back to **`Default`** mode before dispatching coding tasks or maintaining allowlisted files (`AGENTS.md`, `models.local.md`), then restore as needed. Routing strictly follows "idle or `waiting_for_children` always goes to Nami; only when Nami herself is `working` does Chopper take temporary triage": the main thread dispatches **Nami** when idle with `mode: "async"` and `interactionMode: "inherit"` (singleton ≤ 1), and wakes her via `t3_thread_send(Nami, mode: "auto")` to accept new requests whenever she is in `waiting_for_children`; it invokes **Chopper** with `interactionMode: "plan"` only for busy-time triage when Nami is `working` or for the two read-only auxiliary exceptions (explicit status/handoff cards, and on-demand async context triage for multi-project switches or long conversations); for natural-language English, mixed Chinese/English messages, or explicit `@brook` / `brook` requests, **Brook's trigger takes precedence over standard business routing**—the main thread dispatches only Depth 1 **Brook** with `mode: "async"` and `interactionMode: "default"` (passing `namiThreadId` and original message metadata, pre-spawning a standby Nami only when needed, and **never simultaneously relaying the raw business message to Nami or Chopper**; for actionable business requests, Brook outputs corrections, the final English prompt, and `Why` notes, then hands off `[BROOK_HANDOFF]` directly to Nami via `t3_thread_send(namiThreadId, mode: "auto")` without main-thread re-relay). Nami explicitly passes `interactionMode: "default"` for **Zoro / Sanji** and `interactionMode: "plan"` for read-only crew (**Robin / Jinbe Review / Usopp Debate**).

## 📄 License

[MIT](LICENSE)
