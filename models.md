# 草帽一伙全局默认模型表（models.md）

本文件为所有项目的**全局默认模型配置**。若当前项目根目录存在 `models.local.md`，则以 `models.local.md` 中的覆盖项为准。

| 角色 | 场景 | Provider (`providerInstanceId`) | 模型 (`model`) | 参数 (`options`) | 说明 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **娜美（Nami）** | Depth 1 总调度 | `antigravity` | `gemini-4-neon` | `thought_level: "low"` | 主线程异步派发单例，统筹下级船员 |
| **索隆（Zoro）** | 攻坚编码 | `antigravity` | `gemini-4-neon` | `thought_level: "medium"` | 主力编码 |
| **山治（Sanji）** | 并行/稳健编码 | `antigravity` | `gemini-4-carbon` | `thought_level: "medium"` | 并行开发、重构、测试 |
| **罗宾（Robin）** | 深度架构规划 | `antigravity` | `gemini-4-carbon` | `thought_level: "medium"` | 只读规划 |
| **乌索普（Usopp）** | 方案 Verify / Debate | `codex` | `gpt-6.3-astra` | `reasoningEffort: "medium"` | **强制跨厂商**，规划挑刺与辩论 |
| **甚平（Jinbe）** | Code Review | `claudeAgent` | `claude-opus-5-5` | — | **强制跨厂商**，抓同源盲区 |
| **甚平（Jinbe）** | 每日航海日志 | `antigravity` | `gemini-4-neon` | `thought_level: "low"` | 定时记账，ETL 增量账本与审计索引 |
| **乌索普（Usopp）** | 效能审计 | `codex` | `gpt-6.3-astra` | `reasoningEffort: "medium"` | **强制跨厂商**，独立提反对意见 |
| **乔巴（Chopper）** | 上下文状态卡 | `antigravity` | `gemini-4-neon` | `thought_level: "low"` | 极速轻量，按需异步/忙时前台，不占并发名额 |
| **布鲁克（Brook）** | 英文教练 / Quick English Fix | `antigravity` | `gemini-4-hydrogen` | `thought_level: "low"` | 英文教练 / Quick English Fix（不占并发名额，自动后台 Quick English Fix + `@brook` 按需英文润色/翻译） |

## Depth 0 主线程轻快模型推荐（仅供参考）

- 建议 Depth 0 主线程（极轻中继底座 / Router）优先挂载低思考档位轻快模型，例如 `antigravity` 下的 `gemini-4-neon`（`thought_level: "low"`），极简中继场景可选 `gemini-4-hydrogen`（`thought_level: "low"`）。
- 以上建议**仅供参考选择，不擅自切换运行配置**，实际主线程模型始终由 mr.0 在会话中自行选定。
