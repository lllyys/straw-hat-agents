# 🏴‍☠️ 草帽一伙（Straw Hat Crew）AI 团队配置库

<p align="center">
  <a href="README.md">English</a> | <strong>简体中文</strong>
</p>

面向 **T3 Code** 的极简 Markdown 多 Agent 团队配置库。由单一总调度（**娜美**）统一编排各司其职的船员，支持按角色解耦模型配置与跨厂商交叉验证。

## 快速安装

```bash
git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat

# 请以实体目录拷贝（避免使用软链）
mkdir -p ~/.agents/skills && rm -rf ~/.agents/skills/straw-hat-setup
cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup
```

或在任意项目中手动启用（若已有 `AGENTS.md` 请先备份）：

```bash
cp ~/.agents/straw-hat/AGENTS.template.md ./AGENTS.md
```

可选：参考 [`models.local.example.md`](models.local.example.md) 在项目或父级工作区创建 `models.local.md`，按角色就近覆盖模型配置。

## 船员花名册

| 成员 | 层级 | 职责定位 |
| :--- | :--- | :--- |
| [**娜美（Nami）**](crew/nami.md) | `Depth 1` | 唯一业务总调度，负责拆解任务、派发协调与结果汇总。 |
| [**索隆（Zoro）**](crew/zoro.md) | `Depth 2` | 核心功能开发与技术攻坚主力。 |
| [**山治（Sanji）**](crew/sanji.md) | `Depth 2` | 并行开发、代码重构、测试补全与边界打磨。 |
| [**罗宾（Robin）**](crew/robin.md) | `Depth 2` | 只读架构设计、方案规划与定向历史蒸馏。 |
| [**甚平（Jinbe）**](crew/jinbe.md) | `Depth 2` | 跨厂商只读代码审查与每日航海日志。 |
| [**乌索普（Usopp）**](crew/usopp.md) | `Depth 2` | 跨厂商方案辩论与直报用户的效能审计。 |
| [**乔巴（Chopper）**](crew/chopper.md) | `Aux` | 娜美忙时临时接单、状态/交接卡与按需异步整理。 |
| [**布鲁克（Brook）**](crew/brook.md) | `Aux` | 英文 Prompt 辅导，含业务指令时直传娜美执行。 |

## 运行机制

- **三层路由（`Max Depth = 2`）**：主线程将业务路由给 **娜美**（`Depth 1`），由其派发底层船员（`Depth 2`）；**乔巴** 承担娜美忙时非阻塞并行接单与状态/交接卡，**布鲁克** 承担英文辅导并直传娜美。
- **分层规范架构**：平台无关的团队总纲沉淀于 [`AGENTS.core.md`](AGENTS.core.md) 与 `crew/*.md`，T3 Code 运行时调度适配沉淀于 [`adapters/t3-code.md`](adapters/t3-code.md)；通过 `./scripts/compose-agents.sh --write`（及 `--check` 校验）确定性合成 [`AGENTS.template.md`](AGENTS.template.md)。
- **安全并行编码**：同仓并行编码须同时满足独立 Worktree 与互斥文件归属，共享文件严格串行。
- **跨厂商交叉验证**：**甚平** 审查每次代码交付与集成分支，**乌索普** 在拍板前对 **罗宾** 的重大方案进行交叉辩论。
- **轻量持久化记忆**：每个工作区维护本地热表 `.agents/straw-hat/memory.md`，由娜美统一串行派船员维护。
- **使用建议**：讨论与规划阶段将主线程保持在 `Plan` 模式，派发编码或修改文件前再切回 `Default` 模式。

## 文档与协议

- [平台无关总纲](AGENTS.core.md) · [T3 Code 适配层](adapters/t3-code.md) · [合成模板](AGENTS.template.md) · [模型路由配置](models.md) · [安装与配置 Skill](skills/straw-hat-setup/SKILL.md)
- 开源协议：[MIT](LICENSE)
