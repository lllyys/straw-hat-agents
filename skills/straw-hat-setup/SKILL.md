---
name: straw-hat-setup
description: "一键为当前项目安装草帽一伙（Straw Hat Crew）AI 团队规范（AGENTS.md），或查看与覆盖船员模型配置（models.local.md）。Triggers: 安装草帽一伙、接入草帽团队、初始化 straw-hat、install/setup straw-hat、查看/覆盖船员模型、view/override crew models、修改 models.local.md、切换甚平/罗宾/索隆/山治模型、禁用某 Provider（disable a provider），或显式调用 straw-hat-setup。负向边界：不用于单次派活时的临时模型指定（not for one-off model selection on a single task dispatch）。"
---

# 草帽一伙（Straw Hat Crew）项目安装与模型配置

先定位目标项目根目录，再按该项目是否已安装草帽总纲自动分流执行：
- **Git 仓库内**：执行 `git rev-parse --show-toplevel` 获取项目根目录 `PROJECT_ROOT`（避免在子目录执行时误写到子目录）。
- **非 Git 目录**：取当前工作目录作为目标目录，但在执行任何文件写入前**必须先向用户确认目标路径**。

> **权限前置检查**：若当前会话无写权限，先完成只读预检（根目录定位、现有文件与生效模型排查），并一次提示用户开放写权限后再落盘。

## 入口判定

检查 `$PROJECT_ROOT/AGENTS.md`：
- **用户明确仅要求查看或配置模型（`models.local.md`）** → 直接进入 **分支二：查看与配置项目模型**。
- **不存在 `AGENTS.md`**，或文件中**不含** `草帽一伙（Straw Hat Crew）` 标题 → 进入 **分支一：安装草帽一伙**。
- **已包含草帽总纲** → 进入 **分支二：查看与配置项目模型**。

---

## 分支一：当前项目未安装草帽一伙

1. **检查全局模板**
   检查 `~/.agents/straw-hat/AGENTS.template.md` 是否存在（该模板由 `AGENTS.core.md` + `adapters/t3-code.md` 经 `./scripts/compose-agents.sh --write` 合成；安装流程保持直接复制该合成产物，100% 向后兼容）。若不存在，停止并提示用户先克隆全局仓库：
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```

2. **安全写入 `$PROJECT_ROOT/AGENTS.md`（严禁静默覆盖）**
   - 若 `$PROJECT_ROOT` 下**无** `AGENTS.md`：将 `~/.agents/straw-hat/AGENTS.template.md` 复制为 `$PROJECT_ROOT/AGENTS.md`。
   - 若 `$PROJECT_ROOT` 下**已有其他内容**的 `AGENTS.md`：
     - 若在 Git 仓库内，先执行 `git -C "$PROJECT_ROOT" ls-files --error-unmatch AGENTS.md >/dev/null 2>&1` 检查是否已被 Git 跟踪；**若已被跟踪，必须明确警告用户：修改该文件会产生 Git 变更并在提交时影响团队仓库（`info/exclude` 对已跟踪文件不生效）**。
     - **必须先询问用户**选择以下哪种方式，严禁静默覆盖：
       1. **追加（Append）**：保留原内容，在末尾追加草帽一伙总纲；
       2. **备份替换（Backup）**：将原文件备份为 `AGENTS.md.bak` 后写入草帽总纲；
       3. **跳过（Skip）**：不改动现有 `AGENTS.md`——**若用户选择“跳过”，直接结束本次流程，绝不修改 `info/exclude`**。

3. **写入 Git 本地忽略（仅根目录匹配，不污染团队仓库）**
   当且仅当步骤 2 实际写入或更新了 `AGENTS.md` 且当前项目在 Git 仓库内时，使用 `git rev-parse --path-format=absolute --git-common-dir` 获取绝对共享 Git 目录（兼容子目录与 Git Worktree），向 `info/exclude` 去重追加带前导 `/` 的 **`/AGENTS.md`**、**`/models.local.md`**、**`/.agents/straw-hat/ledger/`** 和 **`/.agents/straw-hat/memory.md`**（仅匹配仓库根目录，不误伤子目录同名文件）：
   ```bash
   COMMON_DIR="$(git -C "$PROJECT_ROOT" rev-parse --path-format=absolute --git-common-dir)"
   mkdir -p "$COMMON_DIR/info"
   EXCLUDE_FILE="$COMMON_DIR/info/exclude"
   touch "$EXCLUDE_FILE"
   for entry in "/AGENTS.md" "/models.local.md" "/.agents/straw-hat/ledger/" "/.agents/straw-hat/memory.md"; do
     grep -qxF "$entry" "$EXCLUDE_FILE" || echo "$entry" >> "$EXCLUDE_FILE"
   done
   ```

4. **非阻塞结案汇报**
   安装完成后直接结案，**不再发起阻塞式追问**：简要汇报已写入的 `AGENTS.md` 路径、`info/exclude` 状态，以及当前项目继承生效的模型配置来源路径（由 `$PROJECT_ROOT` 逐级向上命中的 `models.local.md` 与全局 `~/.agents/straw-hat/models.md`），并顺带提示“如需覆盖本项目船员模型，随时告诉我即可”。

---

## 分支二：查看与配置项目模型

1. **按 `(角色, 场景)` 复合主键逐级合并并展示当前生效配置**
   按以下优先级逐层合并完整配置表（越靠近 `$PROJECT_ROOT` 优先级越高）：
   - 从 `$PROJECT_ROOT` 起**逐级向上遍历所有父目录**中的 `models.local.md`，最后叠加全局默认 `~/.agents/straw-hat/models.md`；
   - **严格按 `(角色, 场景)` 复合主键匹配与覆盖**（角色名格式须与 `models.md` 一致，如 `**甚平（Jinbe）**`；例如仅覆盖 `(**甚平（Jinbe）**, Code Review)` 时，绝不误伤 `(**甚平（Jinbe）**, 每日航海日志)`）。
   用精简表格向用户展示各 `(角色, 场景)` 当前实际生效的 `Provider / Model / 参数` 及命中的来源路径。
   - **“仅查看”直出**：若用户意图仅是查看当前生效模型配置，展示表格后**直接结束，不追问覆盖项**。

2. **确定覆盖项（支持指明直达与快捷预设）**
   - **“已指明模型”直达**：若用户在请求中已明确指定要修改的角色/场景与目标 Provider 或模型（如“把甚平 Review 改成 codex gpt-6.3-astra”），**跳过预设菜单**直接进入第 3 步。
   - **未指明具体方案时**，询问用户要覆盖哪些 `(角色, 场景)`，并提供快捷预设：
     - **预设 A（禁用 Claude）**：
       - `(**甚平（Jinbe）**, Code Review)` → `codex` / `gpt-6.3-astra`（`reasoningEffort: "medium"`）
     - **预设 B（主力 Codex + Antigravity 交叉审查）**：确保“主力编码 + 罗宾规划”与“甚平 Review + 乌索普方案辩论”分属不同 Provider：
       - `(**索隆（Zoro）**, 攻坚编码)` → `codex` / `gpt-6.3-astra`（`reasoningEffort: "medium"`）
       - `(**山治（Sanji）**, 并行/稳健编码)` → `codex` / `gpt-6.3-astra`（`reasoningEffort: "medium"`）
       - `(**罗宾（Robin）**, 深度架构规划)` → `codex` / `gpt-6.3-astra`（`reasoningEffort: "high"`）
       - `(**甚平（Jinbe）**, Code Review)` → `antigravity` / `gemini-4-carbon`（`thought_level: "high"`）
       - `(**乌索普（Usopp）**, 方案 Verify / Debate)` → `antigravity` / `gemini-4-carbon`（`thought_level: "high"`）
     - **自定义**：由用户指定任意 `(角色, 场景)`、`providerInstanceId`、`model` 与 `options`。

3. **跨厂商自检与安全写入 `$PROJECT_ROOT/models.local.md`**
   - **落盘前跨厂商自检**：先将待写入项与上层继承配置合并，校验最终生效表是否满足跨厂商铁律——`甚平 Code Review` 的 Provider **不得等于** `索隆 攻坚编码` 或 `山治 并行/稳健编码` 的 Provider，且 `(乌索普（Usopp）, 方案 Verify / Debate)` 的 Provider **不得等于** `罗宾 深度架构规划` 的 Provider。若冲突，必须在写入前警告用户并提示调整。
   - **严禁静默覆盖已有 `$PROJECT_ROOT/models.local.md`**：若 `$PROJECT_ROOT/models.local.md` 已存在，必须读取现有表格并按 `(角色, 场景)` 复合主键**增量合并更新**（保留用户此前配置的其他覆盖行；若整表替换或删除旧行须先询问用户确认）。
   - 按标准 Markdown 表格写入 `$PROJECT_ROOT/models.local.md`（仅需列出本项目覆盖的 `(角色, 场景)` 行，其余自动继承父目录或全局 `~/.agents/straw-hat/models.md`）：
     ```markdown
     # 本项目模型覆盖配置（models.local.md）

     按 `(角色, 场景)` 覆盖指定项，未列出的项自动继承上层 `models.local.md` 或 `~/.agents/straw-hat/models.md`。

     | 角色 | 场景 | Provider (`providerInstanceId`) | 模型 (`model`) | 参数 (`options`) |
     | :--- | :--- | :--- | :--- | :--- |
     | **甚平（Jinbe）** | Code Review | `codex` | `gpt-6.3-astra` | `reasoningEffort: "medium"` |
     ```
   - 若当前项目在 Git 仓库内，同步执行分支一第 3 步的 `info/exclude` 去重检查，确保 `/AGENTS.md`、`/models.local.md`、`/.agents/straw-hat/ledger/` 与 `/.agents/straw-hat/memory.md` 均已被本地忽略。
