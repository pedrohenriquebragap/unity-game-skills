# unity-game-skills

Antigravity-native Unity game development plugin integrating `agent-skills` engineering rigor with Unity Technologies' official `unity` plugin (`using-unity`).

## Project Structure

```
plugin.json                   → Antigravity plugin manifest
.antigravity-plugin/          → Antigravity manifest mirror
rules/AGENTS.md               → Always-on Unity engineering rule when plugin is enabled
skills/                       → 27 lifecycle skills (SKILL.md per directory)
agents/                       → 6 specialist Antigravity subagent personas
commands/                     → 10 slash commands (/gdd, /plan, /build, /test, /review, /simplify, /standards, /a11y, /perf, /ship)
references/                   → 8 shared Unity + Antigravity checklists and official plugin bridge
hooks/                        → Optional session-start meta-skill hook
```

## Official Unity Plugin Bridge

All Unity-specific API, package, rendering, multiplayer, LiveOps, monetization, and CLI procedures delegate to the official Unity plugin (`customization://unity` → `/using-unity`). See `references/official-unity-plugin-bridge.md` for the full 35-skill mapping.
