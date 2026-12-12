# 🏴‍☠️ Straw Hat Crew AI Team / 草帽一伙 AI 团队配置库

> Minimal, Markdown-driven multi-agent team configs for **T3 Code**, featuring decoupled role definitions and cross-model routing (Gemini / Claude / Codex).
>
> 面向 **T3 Code** 的极简 Markdown 多 Agent 团队配置库，支持角色人设与模型配置解耦、以及跨厂商交叉审查（Gemini / Claude / Codex）。

---

## 🧭 Philosophy / 设计理念

- **Single Entry Point / 单一入口**：You only talk to **Nami (娜美)** in the main thread. / 日常只与主 Thread 的 **娜美** 对话，保护人的注意力带宽。
- **Max 2 Parallel Workers / 并行上限 = 2**：Only **Zoro (索隆)** and **Sanji (山治)** write code in parallel, each in an isolated Git worktree with non-overlapping file ownership. / 最多 2 个写代码成员并行，各自在独立 Git Worktree 内工作且文件所有权互斥。
- **Cross-Model Review / 强制跨厂商审核**：Code written by Gemini is reviewed by **Jinbe (甚平, Claude)** and audited by **Usopp (乌索普, Codex)** to eliminate single-model blind spots. / 执行主力优先高额度 Gemini，Code Review 与效能审计强制跨厂商，避免同源盲区。
- **Decoupled Config / 人设与模型解耦**：Role files stay model-agnostic; model routing lives in `models.md` and can be overridden per workspace via `models.local.md`. / 角色文件不写死模型，全局默认由 `models.md` 统一管理，特定项目可通过 `models.local.md` 局部覆盖。

---

## 👥 Crew Roster / 船员花名册

| Member / 成员 | File / 文件 | Role / 职责定位 | Mode / 调度模式 |
| :--- | :--- | :--- | :--- |
| **Nami (娜美)** | `nami.md` | Navigator & Coordinator (Main entry, task breakdown & dispatch) / 航海士、主控调度（唯一主对话入口） | Main Thread |
| **Zoro (索隆)** | `zoro.md` | Swordsman (Fast implementation & heavy lifting) / 剑士（攻坚与快速实现） | `implementation`, `worktree` |
| **Sanji (山治)** | `sanji.md` | Cook (Parallel dev, refactoring, tests & edge cases) / 厨师（并行开发、重构与测试） | `implementation`, `worktree` |
| **Robin (罗宾)** | `robin.md` | Archaeologist (Deep architecture & planning, read-only) / 考古学家（深度思考与架构规划，只读） | `design`, `plan` |
| **Jinbe (甚平)** | `jinbe.md` | Helmsman (Cross-model Code Review & daily ledger) / 舵手（跨厂商 Code Review + 每日航海日志） | `review` (`plan`) + `schedule_task` |
| **Usopp (乌索普)** | `usopp.md` | Sniper (Cross-model meta-audit & dissenting opinions) / 狙击手（跨厂商效能审计，直报用户） | `schedule_task` |
| **Chopper (乔巴)** | `chopper.md` | Doctor (On-demand context compression & status cards) / 船医（按需压缩长对话、输出状态卡） | `research`, `plan` |

---

## 🚀 Quick Start / 快速上手

### 1. Clone to Global Directory / 克隆到全局目录
```bash
git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
```

### 2. Enable in Any Project / 在任意项目中启用
Copy `AGENTS.template.md` to your target Git repository root and rename it to `AGENTS.md`:
将 `AGENTS.template.md` 复制到目标 Git 项目根目录并重命名为 `AGENTS.md`：
```bash
cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
```

### 3. Per-Project Model Override (Optional) / 分项目覆盖模型（可选）
Create a `models.local.md` (add to `.gitignore`) in any project where you want to override the global defaults in `~/.agents/straw-hat/models.md`:
在需要自定义模型的项目根目录创建 `models.local.md`（建议加入 `.gitignore`），只写差异项即可：
```markdown
# Local Model Overrides / 本目录模型覆盖
- Jinbe (Code Review): `codex` / `gpt-6.2-sol` (`reasoningEffort: "medium"`)
```

---

## 📄 License / 开源协议

[MIT](LICENSE)
