# 🏴‍☠️ 草帽一伙（Straw Hat Crew）AI 团队配置库

<p align="center">
  <a href="README.md">English</a> | <strong>简体中文</strong>
</p>

> 面向 **T3 Code** 的极简 Markdown 多 Agent 团队配置库：三层拓扑解耦调度、角色人设与平台/模型彻底分离，内置跨厂商代码与集成审查、方案辩论及协同效能审计。

## 🧭 设计理念

- **三层拓扑与单一调度口（Max Depth = 2）**：**主线程（Depth 0）** 仅作极轻中继底座（Router），不绑定业务人格，负责路由、原样转达、交接登记与紧急控制；所有业务统一由 **Depth 1** 单例总调度 **娜美（Nami）** 承接与编排——娜美空闲或处于等待子任务回报（`waiting_for_children`）状态时均视为可接单、一律路由给娜美；仅娜美自身处于忙碌（`working`）状态时，由主线程交只读前台 **乔巴（Chopper）** 临时接单分类，同时保留两项纯辅助只读特例（点名看状态卡/交接卡、多项目切换或长对话按需异步整理）。**布鲁克（Brook）** 为主线程直派的 Depth 1 独立英文教练辅助例外（不占并发名额、不修改代码、绝不调用 `delegate_task`），且**触发优先级高于常规业务路由**——命中自然语言英文、中英混杂或 `@brook` / `brook` 点名时主线程仅派布鲁克（必要时预建待命娜美，严禁同时将业务原文投递给娜美或乔巴），由布鲁克负责英文纠错、润色/翻译与 Why 说明，含业务指令时直接将 `[BROOK_HANDOFF]` 交付娜美执行（不经主线程中转）。所有业务船员均为 **Depth 2**（最底层），严禁继续向下派发子任务。除 **乌索普** 的**效能审计**直报用户、**布鲁克**直接向主线程（Depth 0）展示英文辅导（含业务指令时直传娜美执行）外，其余业务船员及乌索普的方案辩论均统一向娜美交付。
- **弹性并发管理与物理防冲突底线**：取消总在途任务数与编码实例数的硬性数量上限（由娜美按耦合域、文件边界与资源对 **索隆 / 山治** 自由多实例编组），**乔巴**与**布鲁克**均不计入任何并发名额；严格保留物理防冲突底线——编码前须划定严格互斥文件范围（共享契约/依赖锁文件/关联迁移须串行），非隔离同仓共享检出仍须串行（≤ 1），只读任务自由并行，同耦合域按「规划确认 → 编码提交 → 审查」推进。
- **Cross-Model 交叉验证与集成审查**：读写两端均视单一 Provider 输出为不可靠——每份独立代码交付（绑定分支与 commit SHA）须经 **甚平** 跨厂商只读审查（打回原执行者 **≤ 2 轮**，超出升级用户或罗宾）；同仓多分支并行交付合入前，须由指定编码实例建临时集成分支跑通联合测试并经甚平做最终集成只读审查；无论单分支审查还是集成审查，过审后若再有新提交，原审查结论均自动失效须重新送审，最终合并由用户拍板。**罗宾**的重大规划与深度调研拍板前须经 **乌索普** 跨厂商方案辩论（Verify / Debate），配合乌索普跨厂商效能审计，消除同源盲区。
- **跨会话持久化记忆（单层热表 + 三级漏斗）**：每个工作区维护单层本地热表 `.agents/straw-hat/memory.md`（本地忽略不入业务 Git，软警戒 ≤ 60 行），按「L1 热表 → L2 常规代码/文档 → L3 按需派一次性只读罗宾在独立沙箱蒸馏 ≤ 10 行结论」三级漏斗收敛上下文；由娜美按唯一串行写口派索隆/山治维护（覆盖代码/文档收尾与纯讨论拍板双触发，纯记忆更新免 Code Review），配合甚平每日只读巡检记忆遗漏与 >14 天 `待复核` 候选（不自动删除）、乔巴交接卡只读融合及乌索普审计抽检，兼顾跨会话零失忆与防污染。
- **规则不重复、模型可解耦**：`crew/*.md` 保持 100% 平台/模型/Git 命令无关；全局默认见 [`models.md`](models.md)，项目级局部覆盖用 `models.local.md`。

## 👥 船员花名册

> 主线程（**Depth 0**）为极轻中继底座（Router），不读业务代码、不跨过娜美直派业务船员；下表为 Depth 1 总调度、主线程辅助例外（乔巴 / 布鲁克）与 Depth 2 业务船员。

| 成员 | 文件 | 职责定位 | T3 Code 调度方式 |
| :--- | :--- | :--- | :--- |
| **娜美（Nami）** | [`crew/nami.md`](crew/nami.md) | 航海士 / **Depth 1** 总调度与唯一业务入口（单例 ≤ 1，拆任务、派活、集成把关与汇总） | `delegate_task` (`mode: "async"`, `interactionMode: "inherit"`，单例 ≤ 1) |
| **索隆（Zoro）** | [`crew/zoro.md`](crew/zoro.md) | 剑士 / 攻坚与快速实现（Depth 2） | `delegate_task` (`implementation`, `worktree`, `default`，可多实例编组) |
| **山治（Sanji）** | [`crew/sanji.md`](crew/sanji.md) | 厨师 / 并行开发、重构、测试与边界打磨（Depth 2） | `delegate_task` (`implementation`, `worktree`, `default`，可多实例编组) |
| **罗宾（Robin）** | [`crew/robin.md`](crew/robin.md) | 考古学家 / 只读深度架构规划、可并行拆解与定向历史蒸馏（Depth 2） | `delegate_task` (`design`, `plan`，支持多实例自由并行) |
| **甚平（Jinbe）** | [`crew/jinbe.md`](crew/jinbe.md) | 舵手 / 只读 Code Review + 每日航海日志（三级归档：单仓/工作区 `.agents/straw-hat/ledger/` 或全局 `~/.agents/straw-hat/ledger/`） | Review: `delegate_task` (`review`, `plan`，支持多实例自由并行)；日志: `schedule_task`（每日 13:00） |
| **乌索普（Usopp）** | [`crew/usopp.md`](crew/usopp.md) | 狙击手 / 只读效能审计（**直报用户**）+ 跨厂商方案辩论（**向娜美交付**） | 审计: `schedule_task`（每日 13:30）；方案辩论: `delegate_task` (`review`, `plan`，支持多实例自由并行) |
| **乔巴（Chopper）** | [`crew/chopper.md`](crew/chopper.md) | 船医 / 娜美忙时临时接单 + 纯辅助只读特例（状态卡/交接卡、按需异步整理，不占并发名额） | 常规按需异步: `delegate_task` (`research`, `plan`, `mode: "async"`)；忙时（娜美 `working`）/状态卡特例: `mode: "wait"`, `timeoutMs: 12000` |
| **布鲁克（Brook）** | [`crew/brook.md`](crew/brook.md) | 音乐家 / 英文教练（纠错、润色/翻译、Why 与 `[BROOK_HANDOFF]` 直传娜美，Depth 1 独立辅助例外，不占并发名额） | 主线程直派 `delegate_task` (`mode: "async"`, `interactionMode: "default"`)；含业务指令时布鲁克 `t3_thread_send(namiThreadId, mode: "auto")` 直传娜美 |

## 🚀 快速上手

1. **克隆到全局目录**
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```
2. **在任意项目中启用**
   - **通过 `straw-hat-setup` Skill（推荐）**：将 [`skills/straw-hat-setup`](skills/straw-hat-setup/SKILL.md) **实体拷贝**至全局 Skills 目录（避免使用软链触发 Antigravity 等宿主的路径保护拦截；幂等安装/更新命令：`mkdir -p ~/.agents/skills && rm -rf ~/.agents/skills/straw-hat-setup && cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.agents/skills/straw-hat-setup`；Antigravity 用户同步执行 `mkdir -p ~/.gemini/config/skills && rm -rf ~/.gemini/config/skills/straw-hat-setup && cp -R ~/.agents/straw-hat/skills/straw-hat-setup ~/.gemini/config/skills/straw-hat-setup`，或按需拷贝至 `~/.claude/skills`、`~/.codex/skills`），随后在任意项目中调用 `straw-hat-setup` 即可自动安装 `AGENTS.md` 或查看/配置 `models.local.md`。
   - **手动启用**：
     ```bash
     cp ~/.agents/straw-hat/AGENTS.template.md /path/to/your-project/AGENTS.md
     # 可选：仅忽略根目录而不污染团队 Git 历史（通过 --git-common-dir 兼容 Git Worktree）
     echo "/AGENTS.md" >> "$(git -C /path/to/your-project rev-parse --path-format=absolute --git-common-dir)/info/exclude"
     ```
3. **分项目覆盖模型（可选）**
   参考 [`models.local.example.md`](models.local.example.md)，在项目根目录创建 `models.local.md`（建议将 `/models.local.md` 加入 `.gitignore` 或 `info/exclude`）按 `(角色, 场景)` 覆盖指定模型。**支持逐级向上查找父目录的 `models.local.md`**（就近覆盖）——在外层工作区放 1 份 `models.local.md`，其下所有子项目自动继承，无需重复配置。
4. **`Plan` / `Default` 模式护栏、路由唤醒与 `interactionMode` 约定**
   纯只读规划或讨论阶段可将 T3 Code 主线程保持在 **`Plan`** 模式作为防手滑护栏；需要派发编码任务或维护白名单（`AGENTS.md`、`models.local.md`）前须先切回 **`Default`** 模式，写完按需恢复。路由严格遵循「娜美空闲或 `waiting_for_children` 一律走娜美，仅娜美自身 `working` 时走乔巴临时接单」：主线程在娜美空闲时以 `mode: "async"` + `interactionMode: "inherit"` 派发 **娜美**（单例 ≤ 1），在娜美处于 `waiting_for_children` 时直接通过 `t3_thread_send(娜美, mode: "auto")` 唤醒承接新请求；仅在娜美 `working` 忙时接单或两项纯辅助只读特例（点名看状态卡/交接卡、多项目切换或长对话按需异步整理）下以 `interactionMode: "plan"` 调用 **乔巴**；当消息包含自然语言英文、中英混杂或用户点名 `@brook` / `brook` 时，**布鲁克触发优先于常规业务路由**，主线程仅以 `mode: "async"` + `interactionMode: "default"` 派发 Depth 1 **布鲁克**（传入 `namiThreadId` 与原始消息标识，必要时仅预建待命娜美，**严禁同时将业务原文投递给娜美或乔巴**；若含业务指令，由布鲁克在输出纠错、最终英文 Prompt 与 Why 后直接经 `t3_thread_send(namiThreadId, mode: "auto")` 将 `[BROOK_HANDOFF]` 交给娜美执行，主线程不做二次中转）。娜美派 **索隆 / 山治** 时显式传 `interactionMode: "default"`，派只读成员（**罗宾 / 甚平 Review / 乌索普辩论**）时显式传 `interactionMode: "plan"`。

## 📄 开源协议

[MIT](LICENSE)
