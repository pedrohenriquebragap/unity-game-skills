# Antigravity Multi-Agent Orchestration Patterns for Unity

How to use Google Antigravity's native `invoke_subagent`, `update_steps`, `update_focus`, and specialist personas cleanly on Unity projects.

## Golden Rule: Single-Writer Unity Editor Lock

**A running Unity Editor (and its `Library/` cache, `.meta` database, and `unity-pipeline` / `unity-cli` session) is a single-writer resource.**
Never let two Antigravity subagents mutate scenes/prefabs or invoke `unity-cli` / `unity-pipeline` write commands concurrently — they will race on asset imports, domain reloads, and `.meta` GUIDs.

- **Parallel Read-Only Audits (Safe & Fast):** Multiple specialist personas (`unity-code-reviewer`, `unity-security-liveops-auditor`, `unity-gameplay-qa-engineer`, `unity-performance-auditor`) can inspect C# scripts, `.asmdef` files, configs, Project Auditor logs, and captured Play Mode screenshots concurrently in a single turn.
- **Parallel Independent C# Authoring (Safe with Clear Boundaries):** Subagents can author non-overlapping pure C# modules (e.g., `InventoryLogic.cs` + tests vs. `DialogueParser.cs` + tests) while the main coordinator runs compilation, `unity-cli` / `unity-pipeline` tests, and scene wiring sequentially afterward.

## Endorsed Antigravity Patterns

### 1. Pre-Release `/ship` Fan-Out
- **Coordinator:** Main Antigravity agent (invoked by `/ship`).
- **Single-Turn Parallel `invoke_subagent` Calls:**
  1. `unity-code-reviewer` (5-axis C# & scene review)
  2. `unity-security-liveops-auditor` (server authority, UGS, IAP, Netcode, privacy)
  3. `unity-gameplay-qa-engineer` (EditMode/PlayMode coverage & `unity-pipeline` proof)
- **Merge Phase:** Main agent deduplicates findings, runs any final live `unity-cli` build/test check sequentially, and emits a single `GO / NO-GO` decision.

### 2. Milestone Polish Critique
- After completing a playable vertical slice, capture Play Mode screenshots via `unity-pipeline`, then spawn `unity-game-feel-ux-auditor` and `unity-accessibility-auditor` in parallel against those captures and UI files.

### 3. Cheap Exploration Offloading
- When surveying a large Unity codebase (>4 scripts or deep `Assets/` trees), delegate read-only mapping to Antigravity's `research` subagent (`Model: "flash"`) and write the distilled summary into `GAME_CONTEXT.md`.

## Anti-Patterns
- **Nested persona calls:** Personas never spawn other personas.
- **Concurrent `unity-cli` / `unity-pipeline` runs:** Always serialize Editor compilation, asset imports, and Play Mode verification through the coordinator.
