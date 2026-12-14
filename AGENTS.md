# AGENTS.md

This file configures agents working on the [`pedrohenriquebragap/unity-game-skills`](https://github.com/pedrohenriquebragap/unity-game-skills) repository itself. The always-on plugin rule for user Unity projects lives in `rules/AGENTS.md`.

## Repository Overview

Antigravity-native Unity game development skills, specialist subagent personas, slash commands, and technical checklists inspired by `agent-skills` and deeply integrated with Unity Technologies' official `unity` plugin (`using-unity`).

## Three Composable Layers (Antigravity Native)

- **Skills** (`skills/<name>/SKILL.md`) — Lifecycle workflows with exit criteria and official `using-unity` delegation.
- **Personas** (`agents/<role>.md`) — Specialist Antigravity subagents invoked via `invoke_subagent`. Personas never spawn other personas.
- **Commands** (`commands/<cmd>.toml`) — User-facing orchestrators, including `/ship` parallel fan-out.

## Core Repository Rules

- Never duplicate the 35 official `using-unity` subsystem guides — reference them by exact skill name (see `references/official-unity-plugin-bridge.md`).
- Keep every `SKILL.md` structured with valid YAML frontmatter (`name`, `description`) and all 6 sections: Overview, When to Use, Process, Common Rationalizations, Red Flags, Verification.
- Keep `plugin.json` and `.antigravity-plugin/plugin.json` synchronized and limited to Antigravity-supported manifest fields.
