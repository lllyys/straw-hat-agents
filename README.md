# 🏴‍☠️ Straw Hat Crew — AI Agent Team

<p align="center">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a>
</p>

> Minimal, Markdown-driven multi-agent team configs for **T3 Code**, featuring platform-agnostic role personas, decoupled model routing, and cross-model reviews.

## 🧭 Philosophy

- **Single Entry Point**: Talk only to **Nami** in the main thread; workers deliver exclusively back to Nami (except **Usopp**, who reports efficiency audits directly to you).
- **Max 2 Parallel Workers**: Only **Zoro** and **Sanji** code in parallel—each in an isolated Git worktree with strictly disjoint file ownership.
- **Cross-Model Verification**: Treat single-provider output as untrusted across both writes and reads—enforce cross-vendor **Jinbe** (Code Review), cross-provider **Verify / Debate** on **Robin**'s major plans & research before sign-off, and cross-vendor **Usopp** (Efficiency Audit).
- **Zero Duplication & Decoupled Models**: `crew/*.md` stay 100% platform/model/Git-command agnostic. Global defaults live in [`models.md`](models.md), overridable per workspace via `models.local.md`.

## 👥 Crew Roster

| Member | File | Role | T3 Code Mode |
| :--- | :--- | :--- | :--- |
| **Nami** | [`crew/nami.md`](crew/nami.md) | Navigator & Coordinator (Sole main entry, dispatch & synthesis) | Main Thread (`Plan` recommended) |
| **Zoro** | [`crew/zoro.md`](crew/zoro.md) | Swordsman (Core implementation & heavy lifting) | `implementation`, `worktree`, `default` |
| **Sanji** | [`crew/sanji.md`](crew/sanji.md) | Cook (Parallel dev, refactoring, tests & edge cases) | `implementation`, `worktree`, `default` |
| **Robin** | [`crew/robin.md`](crew/robin.md) | Archaeologist (Read-only architecture & parallel breakdown) | `design`, `plan` |
| **Jinbe** | [`crew/jinbe.md`](crew/jinbe.md) | Helmsman (Read-only Code Review & nightly ledger in `~/.agents/straw-hat/ledger/`) | `review` (`plan`) + `schedule_task` |
| **Usopp** | [`crew/usopp.md`](crew/usopp.md) | Sniper (Read-only collaboration & communication efficiency audit direct to user + cross-model plan Verify / Debate) | `schedule_task` + `review` (`plan`) |
| **Chopper** | [`crew/chopper.md`](crew/chopper.md) | Doctor (On-demand status cards & temporary message triage while Nami is busy) | `research`, `plan` |

## 🚀 Quick Start

1. **Clone to Global Directory**
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```
2. **Enable in Any Project**
   - **Via `straw-hat-setup` Skill (Recommended)**: Symlink [`skills/straw-hat-setup`](skills/straw-hat-setup/SKILL.md) to your global skills folder (`mkdir -p ~/.agents/skills && ln -sfn ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup`; for Antigravity also run `mkdir -p ~/.gemini/config/skills && ln -sfn ~/.agents/straw-hat/skills/straw-hat-setup ~/.gemini/config/skills/straw-hat-setup`, or symlink to `~/.claude/skills` / `~/.codex/skills`), then invoke `straw-hat-setup` in any project to auto-install `AGENTS.md` or view/configure `models.local.md`.
   - **Manual**:
     ```bash
     cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
     # Optional: root-only local ignore without polluting team Git history (worktree-safe via --git-common-dir)
     echo "/AGENTS.md" >> "$(git -C /path/to/your-project rev-parse --path-format=absolute --git-common-dir)/info/exclude"
     ```
3. **Optional Per-Project Model Override**
   Copy [`models.local.example.md`](models.local.example.md) to `<your-project>/models.local.md` (add `/models.local.md` to `.gitignore` or `info/exclude`) to override specific `(Role, Scenario)` entries. **Parent-directory lookup is supported** (nearest wins)—place one `models.local.md` in an outer workspace directory and all child projects inherit it automatically without duplicate setup.
4. **`Plan` Mode Guardrail (Recommended)**
   Keep the main T3 Code thread in read-only **`Plan`** mode so **Nami** never edits business files by accident. When dispatching via `delegate_task`, Nami explicitly passes `interactionMode: "default"` for **Zoro / Sanji** and `interactionMode: "plan"` for read-only crew members.

## 📄 License

[MIT](LICENSE)
