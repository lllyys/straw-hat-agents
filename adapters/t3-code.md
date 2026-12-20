## T3 Code 运行时适配层（Adapter）

本节定义草帽一伙总纲在 **T3 Code** 宿主上的工具映射、事件驱动忙闲路由、非阻塞双轨忙时接单、回执保护与审计绑定。

### 角色与 T3 调度映射

| 成员 | T3 Code 调度方式 |
| :--- | :--- |
| **娜美（Nami）** | `delegate_task` (`mode: "async"`, `interactionMode: "inherit"`，单例 ≤ 1)；唤醒/投递走 `t3_thread_send(namiThreadId, mode: "auto" \| "queue")` |
| **索隆（Zoro）** | `delegate_task` (`role: "implementation"`, `isolation: "worktree"`, `interactionMode: "default"`，可多实例编组) |
| **山治（Sanji）** | `delegate_task` (`role: "implementation"`, `isolation: "worktree"`, `interactionMode: "default"`，可多实例编组) |
| **罗宾（Robin）** | `delegate_task` (`role: "design"`, `interactionMode: "plan"`，自由并行) |
| **甚平（Jinbe）** | Review: `delegate_task` (`role: "review"`, `interactionMode: "plan"`，自由并行)；日志: `schedule_task` (每日 13:00，`default` 仅写日志) |
| **乌索普（Usopp）** | 辩论: `delegate_task` (`role: "review"`, `interactionMode: "plan"`，自由并行)；审计: `schedule_task` (每日 13:30，只读直报 mr.0) |
| **乔巴（Chopper）** | 全场景统一异步只读：`delegate_task` (`role: "research"`, `interactionMode: "plan"`, `mode: "async"`，不占并发名额；已废除 `mode: "wait", timeoutMs: 12000`) |
| **布鲁克（Brook）** | 主线程直派 `delegate_task` (`mode: "async"`, `interactionMode: "default"`)；含业务指令时由布鲁克 `t3_thread_send(namiThreadId, mode: "auto")` 直传娜美 |

### 主线程语言解析、路由优先级与布鲁克直传绑定

- **防手滑护栏**：主线程维护当前工作区 `AGENTS.md` / `models.local.md` 或派发编码任务前，若处于 `Plan` 模式须先提示 mr.0 切回 `Default`，写完按需恢复。
- **Pre-Brook 语言切换与零控制信令**：对真实用户消息（Priority-0 可信回执除外），主线程先解析独立切换指令或句首切换前缀（如 `切中文`/`ZH mode`/`switch to Chinese` ↔ `切英文`/`EN mode`/`switch to English` 及单轮覆盖 `这轮用中文`/`reply in Chinese/English once`；严禁匹配引号素材、代码/日志、交接卡或业务需求）。纯切换回复 1 行确认即止（语言切换不推进业务消账游标）；带载荷则更新会话模式后路由剩余载荷。主线程在每次 `delegate_task` 与 `t3_thread_send`（发往娜美/乔巴/布鲁克）前置 `[LANG: EN|ZH]`，娜美向所有新派 Depth 2 `delegate_task` 透传并在 `[NAMI_STATE_CAPSULE]` 镜像 `Lang: EN|ZH`。
- **布鲁克触发优先级与直传契约**：语言解析后，布鲁克触发优先于常规业务路由且独立于 `ZH` 模式。凡命中自然语言英文/中英混杂（排除纯中文、纯代码/命令/日志、仅标识符/URL、`/drill` 进行中、纯语言切换与 `[HANDOFF_CARD]` 粘贴）或 `@brook` / `brook` 点名，主线程**仅派布鲁克**（布鲁克每条用户消息最多派发一次，携带 `[LANG: EN|ZH]`、`mainThreadId`、`namiThreadId`；若含业务指令且尚无娜美，仅预建待命娜美，**严禁同时把业务原文发给娜美或乔巴**）。布鲁克输出 4 要素（详见 [brook.md](~/.agents/straw-hat/crew/brook.md)），错题落盘命令为 `node <eb.mjs 路径> log-prompt --stdin <<'EOF' ... EOF`（默认参考 `~/.t3/projects/english-2027/scripts/eb.mjs`，不可用或只读时静默跳过）。含业务指令时布鲁克调 `t3_thread_send(namiThreadId, mode: "auto")` 发 `[BROOK_HANDOFF]`，取得宿主非空 `messageId` 后末行输出 `[BROOK_HANDOFF_SENT] sendMsgId: <id>`，失败输出 `[HANDOFF_FAILED]`；主线程静态原样展示布鲁克完成回执（禁补派、禁二次派发娜美或乔巴，仅在核验归属后凭非空 `sendMsgId` 纳入对账）。

### 事件驱动 `Effective-Busy` 与非阻塞双轨忙时接单

> **禁止时钟猜测与内部格式解析**：严禁引入 15 秒窗口等固定超时启发式，严禁解析 `latestRunId` 内部序号（如 `.ordinal`）。

1. **直达娜美（空闲 / 等待下级回报）**：无活跃娜美实例时，主线程以 `delegate_task(mode: "async", interactionMode: "inherit")` 建单例娜美（传 `[LANG: EN|ZH]`、`mainThreadId`，显式授权派发 Depth 2 船员并禁止孙派发）；娜美处于 `waiting_for_children` 或空闲态时，主线程直接 `t3_thread_send(namiThreadId, mode: "auto")` 投递或唤醒（回执必附 Depth 1 娜美线程链接；转达合入/推送/同步/核查时附英文约束 `"Dispatch the appropriate Depth 2 crew member to execute; do not execute directly."`）。
2. **一次性收尾快通（One-Shot Fast-Pass）**：当主线程收到经 Priority-0 验明归属的**回合收尾推送**（`[NAMI_DELIVERY]` 或娜美已完成本轮全部派工/取消的显式收尾推送；同一推送的重试/分片视为同一次收尾），且此后尚未向娜美发出更新的业务投递时，授予 **1 枚一次性快通令牌**——下一条用户业务请求直接走娜美并**立即消耗**该令牌，不因收尾尾延迟误判忙碌。普通 `[NAMI_PROGRESS]` **不授予**快通令牌。
3. **实质忙碌判定（`Effective-Busy`）与元数据复核**：主线程每次向娜美发出业务投递时记录当时观测到的 `latestRunId` 作为比对基线；**凡娜美正在运行且无未使用的一次性快通令牌，一律判定为 `Effective-Busy`（严禁回退 `mode: "auto"`）**，立即启动下方**非阻塞双轨忙时接单**。若状态不确定，主线程仅调用 1 次 `t3_thread_list` 核查元数据：`latestRunId` **仅与基线做等值比较**（`==` / `!=`，绝不解析内部格式）；宿主 `waiting` 状态须结合等待原因（如 `waiting_for_children` 视为可接单）判读。
4. **非阻塞双轨忙时接单（废除 `mode: "wait", timeoutMs: 12000`）**：
   - **轨道 1（唯一业务入口）**：Depth 0 立即将 `[LANG: EN|ZH]` + mr.0 原始消息直接发往娜美——**所有忙时轨道 1 投递（含首条忙时消息及后续连发）一律使用 `t3_thread_send(namiThreadId, mode: "queue")`** 保持同路径排队，由娜美按宿主实际送达顺序处理（不宣称“0ms”或“严格 FIFO”）。
   - **轨道 2（并行异步乔巴）**：按已路由消息去重，不重复派发；Depth 0 并行派发只读乔巴 `delegate_task(role: "research", interactionMode: "plan", mode: "async")` 输出 ≤ 8 行状态卡与优先级/关联上下文分类（突发连发仅在**同一项目且存在同一活跃乔巴实例**时允许合并；不阻塞轨道 1 投递）。
   - **辅助结果零空唤醒**：乔巴的状态卡与分类结果默认直接展示给 mr.0。**严禁仅为转递乔巴辅助备注而唤醒已空闲/已完结的娜美**；仅当后续存在合法的新业务投递发往娜美时，才可将仍然相关的乔巴辅助摘要作为附带上下文一并搭车附注（关联原业务投递凭据；仅作背景参考，绝不独立派工、独立对账或触发 `[DELIVERY_RESEND]`）。
5. **定点取消与规则 2 按单对账**：取消子任务须唤醒娜美执行定点 `task_cancel`，严禁取消娜美自身替代定点取消，回执区分 `Sent` / `Stopped`。规则 2 终态对账仅核销本轮终态所覆及的已承接请求，仍在 `mode: "queue"` 排队未承接的后序请求（如 Q1 完结时仍在排队的 Q2）保持待答状态，严禁误发 `[DELIVERY_RESEND]`；`[NAMI_PROGRESS]` 永不关闭对账。规则 3 同步工作区 `AGENTS.md` 后，仅当娜美真 `idle`（非 `waiting_for_children` 且无待补交）时以 `freshContext: true` 重建娜美。

### 娜美工具白名单、规范 `title` 与 Worktree 预检

- **娜美 T3 工具白名单**：仅限 `orchestrator_capabilities`、`delegate_task`、`task_status`、`task_cancel`、`tool_search`、`tool_call`、`t3_thread_list`、`t3_thread_read`、`t3_thread_send`、`t3_thread_wait`、`t3_pending_request` 及已授权定时/环境工具（`acp-mcp-call` 仅桥接上述操作）；`read_file` 仅限 `{nami.md, AGENTS.core.md, adapters/t3-code.md, models.local.md, models.md}`、当前工作区 `.agents/straw-hat/memory.md`（开机/首轮接单仅读 1 次，禁顺着 `file://` 或 `t3-thread://` 链接深挖）及宿主工具明确返回、与本人派发任务关联的完整回执文件。严禁终端命令、文件写入或项目搜索。
- **规范 `title` 与 `interactionMode`**：`delegate_task` 必显式传 `interactionMode`（见映射表），娜美派发子任务必传 `[<project>] <Crew>: <concise English summary>` 规范 `title`；主线程直派布鲁克用 `[English] Brook: <summary>`。
- **Worktree 预检**：使用 `isolation: "worktree"` 前须确认干净 Git 仓库（娜美禁自跑 `git status`，优先复用近期回执或派只读船员核查）；非 Git 目录降级 `isolation: "shared"` 串行（≤ 1）。

### 回执保护、记忆检索与乌索普 T3 审计绑定

- **回执保护与取数边界**：`t3_thread_read` 会将子线程结果标为已送达。乔巴查在途仅用 `t3_thread_list(includeSubagents: true)`，严禁对子线程调 `t3_thread_read`。甚平 13:00 记账通过本地 Git + 上期日志 + `t3_thread_list(includeSubagents: true)` 取数，必要时仅读 `parentThreadId == null` 的顶层主线程摘要，严禁对任何 `subagent` 调 `t3_thread_read`；耗时仅对 `settled == true` 计算 `createdAt → settledAt`（禁 `updatedAt`，`settled == false` 标 `Persistent`）；多机巡检优先 `t3_environment_links`，无则降级清单检查。
- **安全抽检硬判据与 L3 检索**：子线程入选安全抽检索引须同时满足 `status ∈ {completed, failed, cancelled, interrupted}`、`settled == true` 且**不在父线程 `pendingBackgroundTasks[].childThreadId` 中**。乌索普 13:30 抽检前与罗宾执行 L3 `t3_thread_read(view: "messages")` 蒸馏前，均须先调 `t3_thread_list(includeSubagents: true)` 二次复核，无法证明已交接一律跳过。
- **乌索普 T3 路由合规判据**：优先抽检历史娜美会话的 `view: "activity"` 工具流核查越位；路由合规方面，**在 `Effective-Busy` 下触发非阻塞双轨（轨道 1 `mode: "queue"` 直入娜美 + 轨道 2 异步乔巴）属合规**；以下判为不合规：① 娜美空闲/`waiting_for_children` 或持有未使用的一次性收尾快通令牌时仍在收尾尾延迟误触乔巴；② 为转递乔巴辅助备注空唤醒已空闲娜美；③ 命中布鲁克触发时重复同时派发娜美/乔巴，或布鲁克完成后越位二次中转；④ 队列中未承接请求被误发 `[DELIVERY_RESEND]`。
