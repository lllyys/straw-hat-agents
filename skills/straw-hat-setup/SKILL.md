---
name: straw-hat-setup
description: 一键为当前项目安装草帽一伙（Straw Hat Crew）AI 团队规范（AGENTS.md），或查看与配置项目级角色模型覆盖（models.local.md）。当用户提到“安装草帽一伙”、“接入草帽团队”、“初始化 straw-hat”、“配置草帽模型”、“修改 models.local.md”、“切换甚平/罗宾/索隆/山治模型”或调用 straw-hat-setup 时触发。
---

# 草帽一伙（Straw Hat Crew）项目安装与模型配置

按当前项目根目录（优先取 Git 仓库根目录，非 Git 目录取当前工作目录）是否已安装草帽总纲自动分流执行。

> **权限前置检查**：若当前会话处于只读 `Plan` 模式，执行写入前先提示用户切回 `Default` 模式，写完提醒切回 `Plan`。

## 入口判定

检查当前项目根目录下的 `AGENTS.md`：
- **不存在 `AGENTS.md`**，或文件中**不含** `草帽一伙（Straw Hat Crew）` 标题 → 进入 **分支一：安装草帽一伙**（除非用户明确仅要求配置 `models.local.md`）。
- **已包含草帽总纲** → 进入 **分支二：配置项目模型**。

---

## 分支一：当前项目未安装草帽一伙

1. **检查全局模板**
   检查 `~/.agents/straw-hat/AGENTS.template.md` 是否存在。若不存在，停止并提示用户先克隆全局仓库：
   ```bash
   git clone https://github.com/lllyys/straw-hat-agents.git ~/.agents/straw-hat
   ```

2. **安全写入 `AGENTS.md`（严禁静默覆盖）**
   - 若项目根目录**无** `AGENTS.md`：将 `~/.agents/straw-hat/AGENTS.template.md` 复制为 `./AGENTS.md`。
   - 若项目根目录**已有其他内容**的 `AGENTS.md`：**必须先询问用户**选择以下哪种方式，严禁静默覆盖：
     1. **追加（Append）**：保留原内容，在末尾追加草帽一伙总纲；
     2. **备份替换（Backup）**：将原文件备份为 `AGENTS.md.bak` 后写入草帽总纲；
     3. **跳过（Skip）**：不改动现有 `AGENTS.md`。

3. **写入 Git 本地忽略（不污染团队仓库）**
   若当前项目在 Git 仓库内（`git rev-parse --is-inside-work-tree` 为 `true`），通过 `--git-common-dir` 定位共享 `info/exclude`（兼容 Git Worktree），去重追加 `AGENTS.md` 和 `models.local.md`：
   ```bash
   COMMON_DIR="$(git rev-parse --git-common-dir)"
   mkdir -p "$COMMON_DIR/info"
   EXCLUDE_FILE="$COMMON_DIR/info/exclude"
   touch "$EXCLUDE_FILE"
   for entry in "AGENTS.md" "models.local.md"; do
     grep -qxF "$entry" "$EXCLUDE_FILE" || echo "$entry" >> "$EXCLUDE_FILE"
   done
   ```

4. **衔接模型配置**
   安装完成后，询问用户：**“是否需要顺手配置本项目的 `models.local.md` 角色模型覆盖？”** 若需要，继续执行 **分支二**。

---

## 分支二：当前项目已安装草帽一伙（配置模型）

1. **查明并展示当前生效配置**
   按优先级读取模型配置（就近覆盖生效）：
   - 从当前项目根目录起**逐级向上查找父目录**中的 `models.local.md`；
   - 未被局部覆盖的角色回退至全局默认 `~/.agents/straw-hat/models.md`。
   用精简表格向用户展示各角色当前实际生效的 `Provider / Model / 参数` 及配置来源（全局默认 vs 某路径下的 `models.local.md`）。

2. **询问覆盖项（附快捷预设）**
   询问用户要覆盖哪些角色与场景，并提供常用快捷预设供一键选择或自定义：
   - **预设 A（禁用 Claude）**：甚平（Jinbe）Code Review 改用 `codex` / `gpt-6.3-astra`（`reasoningEffort: "medium"`）
   - **预设 B（全员 Codex + Antigravity 交叉）**：主力编码改用 `codex` / `gpt-6.3-astra`，甚平 Review 与罗宾交叉验证改用 `antigravity` / `gemini-4-carbon`
   - **自定义**：由用户指定任意角色、场景、`providerInstanceId`、`model` 与 `options`

3. **写入 `models.local.md` 并确保 Git 忽略**
   用户确认后，按标准 Markdown 表格写入当前项目根目录的 `./models.local.md`（仅需列出被覆盖的角色行，未列出的角色自动继承上层或全局 `models.md`）：
   ```markdown
   # 本项目模型覆盖配置（models.local.md）

   仅覆盖以下指定角色，其余角色继承 `~/.agents/straw-hat/models.md`。

   | 角色 | 场景 | Provider (`providerInstanceId`) | 模型 (`model`) | 参数 (`options`) |
   | :--- | :--- | :--- | :--- | :--- |
   | **甚平（Jinbe）** | Code Review | `codex` | `gpt-6.3-astra` | `reasoningEffort: "medium"` |
   ```
   同时执行分支一第 3 步的 `info/exclude` 去重检查，确保 `AGENTS.md` 与 `models.local.md` 均已被本地忽略。
