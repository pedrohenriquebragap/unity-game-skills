---
name: unity-telemetry-and-diagnostics
description: Instruments Unity games for production visibility — player retention/difficulty/economy telemetry via Unity's official instrument-game-telemetry skill, ProfilerMarker performance instrumentation, Project Auditor baselines, and crash symbol archiving. Use when preparing playable builds for playtests or live launch.
---

# Unity Telemetry & Diagnostics

## Overview

Once a game leaves your machine for playtesters or live players, you are blind without structured telemetry and diagnostics. This skill pairs `references/unity-telemetry-checklist.md` with Unity Technologies' official **`using-unity` → `instrument-game-telemetry`** and **`project-auditor-fixes`** skills.

## When to Use

- Instrumenting retention, tutorial drop-off, level difficulty, or economy balance events (`using-unity` → `instrument-game-telemetry`).
- Adding `Unity.Profiling.ProfilerMarker` instrumentation and dev-only performance HUDs.
- Preparing crash symbolication and build-size tracking before playtest or release.

## Process

1. **Instrument Gameplay & Economy Telemetry (`using-unity` → `instrument-game-telemetry`):**
   - Use Unity Insights Events to track the core player funnel (`session_start`, `tutorial_step`, `level_start`, `level_complete`, `level_fail`, `economy_source`, `economy_sink`).
   - Respect player privacy consent (GDPR/CCPA/ATT) and never log PII.
2. **Instrument Runtime Performance:**
   - Wrap critical gameplay loops in `Unity.Profiling.ProfilerMarker` for clean Unity Profiler traces.
   - Keep a `#if DEVELOPMENT_BUILD || UNITY_EDITOR` diagnostic overlay for FPS, frame time (`ms`), GC alloc/frame, and memory — strictly stripped from Release builds.
3. **Track Milestone Health Baselines:**
   - Archive `project-auditor-fixes` scan summaries and `BuildReport` size breakdowns per milestone.
   - Archive debug symbols (`PDB`/`dSYM`/IL2CPP symbols) alongside every release tag for production crash symbolication.

## Common Rationalizations

- *"We'll add analytics after launch if retention is low."* → Without launch-day funnel events, you cannot tell *where* players are quitting (tutorial, level 2 difficulty spike, or crash).

## Red Flags

- Logging `Debug.Log` inside `Update()` in Release builds (massive GC & CPU hit).
- Sending telemetry events without privacy consent gating or schema consistency.

## Verification

- Core funnel events verified firing cleanly in Dev/Play Mode (`instrument-game-telemetry`).
- `references/unity-telemetry-checklist.md` passes with zero PII leaks and archived symbols plan.
