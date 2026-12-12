# Local Model Overrides Example (`models.local.md`)

Copy this file to your project root as `models.local.md` (and add `/models.local.md` to `.git/info/exclude` or `.gitignore`) to override specific `(Role, Scenario)` entries from `~/.agents/straw-hat/models.md`. Keep the `Role` and `Scenario` values aligned with `models.md` so composite-key overrides match cleanly without affecting other scenarios of the same crew member.

Example — disable Claude in a workspace and fall back to Codex for Code Review:

| Role | Scenario | Provider (`providerInstanceId`) | Model (`model`) | Options (`options`) |
| :--- | :--- | :--- | :--- | :--- |
| **甚平（Jinbe）** | Code Review | `codex` | `gpt-6.3-astra` | `reasoningEffort: "medium"` |
