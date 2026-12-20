# 🏴‍☠️ Straw Hat Crew — AI Agent Team

<p align="center">
  <strong>English</strong> | <a href="README.zh-CN.md">简体中文</a>
</p>

Minimal Markdown multi-agent team for **T3 Code**. A single coordinator (**Nami**) orchestrates specialized roles with decoupled models and cross-vendor verification.

## Quick Install

```bash
git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat

# Copy as a real directory (avoid symlinks)
mkdir -p ~/.agents/skills && rm -rf ~/.agents/skills/straw-hat-setup
cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup
```

Or install manually per project (back up any existing `AGENTS.md` first):

```bash
cp ~/.agents/straw-hat/AGENTS.template.md ./AGENTS.md
```

Optional: copy [`models.local.example.md`](models.local.example.md) to `models.local.md` in a project or parent workspace for local model overrides.

## Crew Roster

| Member | Tier | Role |
| :--- | :--- | :--- |
| [**Nami**](crew/nami.md) | `Depth 1` | Sole coordinator for breakdown, dispatch, and synthesis. |
| [**Zoro**](crew/zoro.md) | `Depth 2` | Core implementation and heavy engineering. |
| [**Sanji**](crew/sanji.md) | `Depth 2` | Parallel development, refactoring, and tests. |
| [**Robin**](crew/robin.md) | `Depth 2` | Read-only architecture, planning, and history distillation. |
| [**Jinbe**](crew/jinbe.md) | `Depth 2` | Cross-vendor code review and daily ledger. |
| [**Usopp**](crew/usopp.md) | `Depth 2` | Cross-vendor plan debate and efficiency audits. |
| [**Chopper**](crew/chopper.md) | `Aux` | Busy-time triage and status/handoff cards. |
| [**Brook**](crew/brook.md) | `Aux` | English coaching with direct handoff to Nami. |

## How It Works

- **3-Tier Routing (`Max Depth = 2`)**: Main thread routes to **Nami** (`Depth 1`), who dispatches leaf crew (`Depth 2`); **Chopper** handles non-blocking parallel busy-time triage and status/handoff cards, while **Brook** handles English coaching with direct handoff to Nami.
- **Layered Spec Architecture**: Platform-agnostic team rules live in [`AGENTS.core.md`](AGENTS.core.md) and `crew/*.md`, while T3 Code runtime bindings live in [`adapters/t3-code.md`](adapters/t3-code.md). Run `./scripts/compose-agents.sh --write` (and `--check`) to deterministically compose [`AGENTS.template.md`](AGENTS.template.md).
- **Safe Parallel Coding**: Parallel coding in one repo requires isolated worktrees and disjoint file ownership; shared files stay serial.
- **Cross-Vendor Verification**: **Jinbe** reviews code and integration branches; **Usopp** debates major **Robin** plans before sign-off.
- **Lightweight Memory**: Workspaces keep a local `.agents/straw-hat/memory.md` hot table updated serially via Nami.
- **Usage Tip**: Use `Plan` mode for discussion; switch to `Default` mode before dispatching edits.

## Docs & License

- [Core Charter](AGENTS.core.md) · [T3 Code Adapter](adapters/t3-code.md) · [Composed Template](AGENTS.template.md) · [Model Routing](models.md) · [Setup Skill](skills/straw-hat-setup/SKILL.md)
- License: [MIT](LICENSE)
