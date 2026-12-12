# Local Model Overrides Example (`models.local.md`)

Copy this file to your project root as `models.local.md` (and add it to `.gitignore`) to override specific roles from `~/.agents/straw-hat/models.md`.

Example — disable Claude in a workspace and fall back to Codex for Code Review:

| Role | Scenario | Provider (`providerInstanceId`) | Model (`model`) | Options (`options`) |
| :--- | :--- | :--- | :--- | :--- |
| **Jinbe (甚平)** | Code Review | `codex` | `gpt-6.2-sol` | `reasoningEffort: "medium"` |
