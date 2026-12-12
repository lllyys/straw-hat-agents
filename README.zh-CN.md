# 🏴‍☠️ 草帽一伙（Straw Hat Crew）AI 团队配置库

<p align="center">
  <a href="README.md">English</a> | <strong>简体中文</strong>
</p>

> 面向 **T3 Code** 的极简 Markdown 多 Agent 团队配置库，支持角色人设与模型配置解耦、以及跨厂商交叉审查（Gemini / Claude / Codex）。

---

## 🧭 设计理念

- **单一入口**：日常只与主 Thread 的 **娜美（Nami）** 对话，保护人的注意力带宽。
- **并行上限 = 2**：最多只派 **索隆（Zoro）** 和 **山治（Sanji）** 并行写代码，各自在独立 Git Worktree 内工作且文件所有权互斥。
- **强制跨厂商审核**：执行主力优先高额度 Gemini，Code Review（**甚平 / Claude**）与效能审计（**乌索普 / Codex**）强制跨厂商，消除同源盲区。
- **人设与模型解耦**：角色文件不写死模型；全局默认由 `models.md` 统一管理，特定项目可通过 `models.local.md` 局部覆盖。

---

## 👥 船员花名册

| 成员 | 文件 | 职责定位 | T3 Code 调度模式 |
| :--- | :--- | :--- | :--- |
| **娜美（Nami）** | `crew/nami.md` | 航海士 / 主控调度（唯一主对话入口，拆任务、派活、汇总） | 主 Thread |
| **索隆（Zoro）** | `crew/zoro.md` | 剑士（攻坚与快速实现） | `implementation`, `worktree` |
| **山治（Sanji）** | `crew/sanji.md` | 厨师（并行开发、重构、测试与稳健落地） | `implementation`, `worktree` |
| **罗宾（Robin）** | `crew/robin.md` | 考古学家（深度思考与架构规划，只读） | `design`, `plan` |
| **甚平（Jinbe）** | `crew/jinbe.md` | 舵手（跨厂商 Code Review + 每日航海日志） | `review` (`plan`) + `schedule_task` |
| **乌索普（Usopp）** | `crew/usopp.md` | 狙击手（跨厂商效能审计与反对意见，直报用户） | `schedule_task` |
| **乔巴（Chopper）** | `crew/chopper.md` | 船医（按需压缩长对话、输出状态卡） | `research`, `plan` |

---

## 🚀 快速上手

### 1. 克隆到全局目录
```bash
git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
```

### 2. 在任意项目中启用
将 `AGENTS.template.md` 复制到目标 Git 项目根目录并重命名为 `AGENTS.md`：
```bash
cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
```

### 3. 分项目覆盖模型（可选）
在需要自定义模型的项目根目录创建 `models.local.md`（建议加入 `.gitignore`），只写与全局 `~/.agents/straw-hat/models.md` 不同的覆盖项即可：
```markdown
# 本目录模型覆盖
- 甚平（Code Review）：`codex` / `gpt-6.2-sol` (`reasoningEffort: "medium"`)
```

---

## 📄 开源协议

[MIT](LICENSE)
