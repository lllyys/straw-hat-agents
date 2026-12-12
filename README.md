# 🏴‍☠️ Straw Hat Crew — AI Agent Team

<p align="center">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a>
</p>

> Minimal, Markdown-driven multi-agent team configs for **T3 Code**, featuring decoupled role definitions and cross-model routing (Gemini / Claude / Codex).

---

## 🧭 Philosophy

- **Single Entry Point**: You only talk to **Nami** in the main thread, protecting your cognitive bandwidth.
- **Max 2 Parallel Workers**: Only **Zoro** and **Sanji** write code in parallel, each in an isolated Git worktree with non-overlapping file ownership.
- **Cross-Model Review**: Execution defaults to high-quota Gemini models, while **Jinbe** (Claude) handles Code Review and **Usopp** (Codex) handles meta-audits to eliminate single-model blind spots.
- **Decoupled Config**: Role files stay model-agnostic; global defaults live in `models.md`, and any workspace can override specific roles via `models.local.md`.

---

## 👥 Crew Roster

| Member | File | Role | Scheduling Mode |
| :--- | :--- | :--- | :--- |
| **Nami** | `crew/nami.md` | Navigator & Coordinator (Main entry, task breakdown & dispatch) | Main Thread |
| **Zoro** | `crew/zoro.md` | Swordsman (Fast implementation & heavy lifting) | `implementation`, `worktree` |
| **Sanji** | `crew/sanji.md` | Cook (Parallel dev, refactoring, tests & edge cases) | `implementation`, `worktree` |
| **Robin** | `crew/robin.md` | Archaeologist (Deep architecture & planning, read-only) | `design`, `plan` |
| **Jinbe** | `crew/jinbe.md` | Helmsman (Cross-model Code Review & daily ledger) | `review` (`plan`) + `schedule_task` |
| **Usopp** | `crew/usopp.md` | Sniper (Cross-model meta-audit & dissenting opinions) | `schedule_task` |
| **Chopper** | `crew/chopper.md` | Doctor (On-demand context compression & status cards) | `research`, `plan` |

---

## 🚀 Quick Start

### 1. Clone to Global Directory
```bash
git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
```

### 2. Enable in Any Project
Copy `AGENTS.template.md` to your target Git repository root and rename it to `AGENTS.md`:
```bash
cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
```

### 3. Per-Project Model Override (Optional)
Create a `models.local.md` (add to `.gitignore`) in any project where you want to override the global defaults in `~/.agents/straw-hat/models.md`:
```markdown
# Local Model Overrides
- Jinbe (Code Review): `codex` / `gpt-6.2-sol` (`reasoningEffort: "medium"`)
```

---

## 📄 License

[MIT](LICENSE)
