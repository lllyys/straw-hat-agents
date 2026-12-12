# Straw Hat Crew（草帽一伙）AI 团队配置库

面向 T3 Code 的个人多 Agent 团队角色设定与默认模型配置库。

## 目录结构
- `models.md`：全局默认模型表（执行优先 Gemini，Review/审计强制跨厂商）
- `nami.md`：娜美（主控调度 / 唯一对话入口）
- `zoro.md`：索隆（攻坚与快速实现）
- `sanji.md`：山治（并行开发、重构与测试）
- `robin.md`：罗宾（深度思考与架构规划，只读）
- `jinbe.md`：甚平（跨厂商 Code Review + 每日航海日志）
- `usopp.md`：乌索普（跨厂商效能审计，直报 mr.0）
- `chopper.md`：乔巴（按需上下文状态卡整理）
- `AGENTS.template.md`：复制到任意项目根目录并重命名为 `AGENTS.md` 即可启用

## 使用方式
1. 克隆到 `~/.agents/straw-hat`：
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```
2. 将 `AGENTS.template.md` 复制到目标项目根目录并重命名为 `AGENTS.md`。
3. 如需在特定目录覆盖模型（例如禁用某个 Provider），在该目录新建 `models.local.md` 即可。
