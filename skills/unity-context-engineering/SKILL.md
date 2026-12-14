---
name: unity-context-engineering
description: Optimizes Antigravity context setup for Unity projects — creating persistent GEMINI.md rules, a compact GAME_CONTEXT.md hierarchical map, restartable session boundaries, and context-budget discipline so fresh sessions never waste tokens re-reading every C# script. Use when initializing a Unity workspace, starting a fresh chat, switching systems, or when output quality degrades.
---

# Unity Context Engineering (Antigravity)

## Overview

Feed Antigravity the right Unity project context at the right time. Too little context causes hallucinated Unity APIs, broken `.asmdef` references, and inconsistent conventions; too much context (reading 15 C# scripts line-by-line in a fresh chat) burns tokens and degrades attention. This skill maintains persistent `GEMINI.md` rules and a compact `GAME_CONTEXT.md` handoff map so every clean session starts fast, focused, and accurate.

## When to Use

- Initializing a new Unity workspace for Antigravity development.
- Starting a fresh Antigravity chat on an ongoing Unity project without re-reading every script.
- Switching between major subsystems (e.g., from 2D Physics to UI Toolkit or UGS LiveOps).
- Before closing a long conversation (persisting a clean restartable boundary).
- When agent output drifts from project conventions or starts inventing APIs.

## The 5-Level Unity Context Hierarchy

```
┌──────────────────────────────────────────────────────────┐
│  1. Project Rules (GEMINI.md)                            │ ← Always loaded, project-wide
├──────────────────────────────────────────────────────────┤
│  2. Compact State & Map (GAME_CONTEXT.md) + GAME_SPEC    │ ← Loaded once at session start
├──────────────────────────────────────────────────────────┤
│  3. Official using-unity Guide + Active Target C# Files  │ ← Loaded per task (<2,000 lines)
├──────────────────────────────────────────────────────────┤
│  4. Compiler / UTF Test / unity-pipeline Output          │ ← Loaded per iteration
├──────────────────────────────────────────────────────────┤
│  5. Conversation History                                 │ ← Accumulates, compacts
└──────────────────────────────────────────────────────────┘
```

### Level 1: Persistent Project Rules (`GEMINI.md`)

Create `GEMINI.md` in the Unity project root if missing:
- Unity version, Render Pipeline (URP/HDRP/2D), Input System, UI framework (`UI Toolkit` vs. `uGUI`), target platforms.
- `.asmdef` assembly map and folder structure (`Assets/_Project/`).
- Exact build, test, and Play Mode commands (`unity-cli` / `unity-pipeline`).
- Code conventions (zero hot-path GC, `[SerializeField] private`, symmetric `OnEnable`/`OnDisable`, `.meta` hygiene).
- Hard boundaries (Always / Ask First / Never) + mandatory `using-unity` delegation.

### Level 2: Compact Hierarchical Map & Handoff (`GAME_CONTEXT.md`)

Maintain a single compact `GAME_CONTEXT.md` (~60–120 lines max) in the project root so fresh Antigravity sessions read **1 file (~800 tokens)** instead of scanning every C# file:

```markdown
# Game Context & Session Handoff

## Current Status
- Unity Version / Pipeline: Unity 6.x / URP 2D (or 3D)
- Active Scene(s): `Assets/_Project/Scenes/MainGameplay.unity`
- Completed Slices: Slice 0 (Bootstrap), Slice 1 (Core Loop), Slice 2A (Physics & AI)
- Next Pending Task: Slice 2B — HUD & Pause Menu (`create-ui` UI Toolkit)

## Assembly & Script Index (1-Line Map — Do Not Re-Read Completed Scripts Unless Editing)
- `Game.Domain.asmdef` — Pure C# rules (`PlayerStats.cs`, `CombatMath.cs`, `InventoryModel.cs`)
- `Game.Gameplay.asmdef` — MonoBehaviour adapters (`PlayerController.cs`, `EnemyBrain.cs`)
- `Game.UI.asmdef` — [NEXT] HUD & menu controllers

## Active Official `using-unity` Skills Used
- `create-ui`, `create-2d-physics`, `unity-pipeline`, `route-audio-to-mixer-groups`

## Last Verification Baseline
- EditMode UTF: 24/24 PASS | PlayMode UTF: 8/8 PASS
- `unity-pipeline` Play Mode check: PASS (0 console errors)
- Git status / branch: `main` (clean) | Known issues: None
```

### Level 3: Selective Include (`< 2,000` Lines Per Task)

Load **only** what directly touches the current task:
1. `GAME_CONTEXT.md`
2. The relevant section of `GAME_SPEC.md` (not the entire GDD)
3. The matching official `using-unity` reference file
4. The exact C# script(s) and test file(s) being modified (plus one pattern example if needed)

### Level 4: Focused Error & Test Output

Feed back only the failing compiler line, stack trace, or failing UTF test — never paste 500 lines of full Editor.log output.

### Level 5: Restartable Session Boundaries & Context Budget

- **Persist before ending a session** into `GAME_CONTEXT.md`: accepted decisions, completed/next slice, changed files + `git status`, exact UTF / `unity-pipeline` verification outcomes, and open questions/approvals.
- **Cut deadweight proactively:** drop resolved compiler errors, verbose directory listings, and superseded drafts; keep active constraints, current error, and target C# file **last** in context (order for recency).
- **Surface conflicts explicitly:** if `GAME_SPEC.md`, `GAME_CONTEXT.md`, and actual C#/scene state disagree, stop and present options instead of guessing.

## Process

1. **Detect Mode (Initialize vs. Persist vs. Resume):**
   - **Initialize:** Create `GEMINI.md` and `GAME_CONTEXT.md` grounded in `GAME_SPEC.md`, `Packages/manifest.json`, and `.asmdef` structure.
   - **Persist / Handoff:** Inspect `git status`, active tasks, and latest verification results, and **create or update `GAME_CONTEXT.md`** so a clean chat can resume without re-reading every script.
   - **Resume (Fresh Session):** Read `GEMINI.md` + `GAME_CONTEXT.md` only (do **not** read completed scripts); present a 3-line status + next-step inline plan and proceed once confirmed.
2. **Offload Broad Surveys:** If a legacy Unity repo has no map yet and needs >4 files scanned, delegate read-only mapping to Antigravity's `research` subagent (`Model: "flash"`) and distill the result into `GAME_CONTEXT.md`.

## Common Rationalizations

- *"I'll read every script in `Assets/_Project/Scripts/` in the new chat just to be thorough."* → Causes context flooding (>5,000 lines), wastes tokens, and lowers code quality. Read `GAME_CONTEXT.md` and open only the target files.
- *"I don't need `GAME_CONTEXT.md`; I can run `find` each session."* → Reconstructing architectural state from scratch every session burns tokens and loses design decisions.

## Red Flags

- Running `/unity-context-engineering` and leaving without creating or updating `GAME_CONTEXT.md` / `GEMINI.md`.
- Letting `GAME_CONTEXT.md` bloat past ~150 lines.
- Silently picking one interpretation when `GAME_SPEC.md` and the Unity project conflict.

## Verification

- [ ] `GEMINI.md` exists in the project root with Unity version, `.asmdef` map, commands, conventions, and boundaries.
- [ ] `GAME_CONTEXT.md` exists (~60–120 lines) with completed slices, 1-line script index, active `using-unity` skills, verification baseline, and exact next step.
- [ ] Fresh Antigravity sessions resume from `GAME_CONTEXT.md` without re-reading completed scripts.
