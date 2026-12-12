# 🏴‍☠️ 草帽一伙（Straw Hat Crew）AI 团队配置库

<p align="center">
  <a href="README.md">English</a> | <strong>简体中文</strong>
</p>

> 面向 **T3 Code** 的极简 Markdown 多 Agent 团队配置库：角色人设与平台/模型彻底解耦，内置跨厂商代码审查与协同效能审计。

## 🧭 设计理念

- **单一主入口**：日常只与主线程的 **娜美（Nami）** 对话；除 **乌索普** 直报用户外，执行船员统一向娜美交付。
- **并行上限 ≤ 2**：最多派 **索隆（Zoro）** 与 **山治（Sanji）** 在独立 Git Worktree 中并行编码，预先划定互斥文件边界。
- **Cross-Model 交叉验证**：读写两端均视单一 Provider 输出为不可靠——代码交付经**甚平**跨厂商 Review，**罗宾**的重大方案与深度调研拍板前引入另一家 Provider 交叉验证/辩论（Verify / Debate），配合**乌索普**跨厂商效能审计，消除同源盲区。
- **规则不重复、模型可解耦**：`crew/*.md` 保持 100% 平台/模型/Git 命令无关；全局默认见 [`models.md`](models.md)，项目级局部覆盖用 `models.local.md`。

## 👥 船员花名册

| 成员 | 文件 | 职责定位 | T3 Code 调度模式 |
| :--- | :--- | :--- | :--- |
| **娜美（Nami）** | [`crew/nami.md`](crew/nami.md) | 航海士 / 总调度（唯一主入口，拆任务、派活、汇总） | 主 Thread（建议常驻 `Plan`） |
| **索隆（Zoro）** | [`crew/zoro.md`](crew/zoro.md) | 剑士（核心攻坚与快速实现） | `implementation`, `worktree`, `default` |
| **山治（Sanji）** | [`crew/sanji.md`](crew/sanji.md) | 厨师（并行开发、重构、测试与边界打磨） | `implementation`, `worktree`, `default` |
| **罗宾（Robin）** | [`crew/robin.md`](crew/robin.md) | 考古学家（只读深度架构权衡与可并行拆解） | `design`, `plan` |
| **甚平（Jinbe）** | [`crew/jinbe.md`](crew/jinbe.md) | 舵手（只读 Code Review + 每晚归档日志至 `~/.agents/straw-hat/ledger/`） | `review` (`plan`) + `schedule_task` |
| **乌索普（Usopp）** | [`crew/usopp.md`](crew/usopp.md) | 狙击手（只读协同与沟通效率审计直报用户 + 跨厂商方案辩论） | `schedule_task` + `review` (`plan`) |
| **乔巴（Chopper）** | [`crew/chopper.md`](crew/chopper.md) | 船医（按需多项目状态卡 + 娜美忙时临时接单分类） | `research`, `plan` |

## 🚀 快速上手

1. **克隆到全局目录**
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```
2. **在任意项目中启用**
   - **通过 `straw-hat-setup` Skill（推荐）**：将 [`skills/straw-hat-setup`](skills/straw-hat-setup/SKILL.md) 软链至全局 Skills 目录（`mkdir -p ~/.agents/skills && ln -sfn ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup`；Antigravity 用户同步执行 `mkdir -p ~/.gemini/config/skills && ln -sfn ~/.agents/straw-hat/skills/straw-hat-setup ~/.gemini/config/skills/straw-hat-setup`，或按需软链至 `~/.claude/skills`、`~/.codex/skills`），随后在任意项目中调用 `straw-hat-setup` 即可自动安装 `AGENTS.md` 或查看/配置 `models.local.md`。
   - **手动启用**：
     ```bash
     cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
     # 可选：仅忽略根目录而不污染团队 Git 历史（通过 --git-common-dir 兼容 Git Worktree）
     echo "/AGENTS.md" >> "$(git -C /path/to/your-project rev-parse --path-format=absolute --git-common-dir)/info/exclude"
     ```
3. **分项目覆盖模型（可选）**
   参考 [`models.local.example.md`](models.local.example.md)，在项目根目录创建 `models.local.md`（建议将 `/models.local.md` 加入 `.gitignore` 或 `info/exclude`）按 `(角色, 场景)` 覆盖指定模型。**支持逐级向上查找父目录的 `models.local.md`**（就近覆盖）——在外层工作区放 1 份 `models.local.md`，其下所有子项目自动继承，无需重复配置。
4. **`Plan` 模式防手滑建议**
   日常将 T3 Code 主线程常驻在 **`Plan`** 只读模式，作为娜美“只调度不动手”的天然护栏；娜美调用 `delegate_task` 派 **索隆 / 山治** 时显式传 `interactionMode: "default"`，派只读成员时显式传 `interactionMode: "plan"`。

## 📄 开源协议

[MIT](LICENSE)
