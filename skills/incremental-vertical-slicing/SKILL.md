---
name: incremental-vertical-slicing
description: Implements Unity game features in thin, playable vertical slices — pairing clean C# and official using-unity subsystem guides with EditMode/PlayMode tests, unity-pipeline Play Mode proof, and GAME_CONTEXT.md checkpoints. Use when building any multi-file Unity feature or executing GAME_PLAN.md.
---

# Incremental Vertical Slicing

## Overview

Writing 15 interconnected C# scripts before opening Play Mode is the fastest way to spend hours chasing serialized reference bugs and compiler cascades. This skill delivers Unity features in **thin, playable vertical slices** — build one verifiable loop, compile and prove it in Play Mode, update `GAME_CONTEXT.md`, and commit cleanly.

## When to Use

- Executing any slice or task from `GAME_PLAN.md`.
- Adding a new mechanic, UI flow, enemy archetype, or multiplayer/LiveOps feature.

## Process

1. **Load Focused Context Only:** Read `GAME_CONTEXT.md` and the exact files you will modify (avoid reading unrelated scripts).
2. **Load Official Unity Guidance First:** Consult `references/official-unity-plugin-bridge.md` and read the matching skill inside `/using-unity` (e.g., `create-ui`, `create-2d-physics`, `initialize-ai-navigation`, `build-multiplayer-game`, `urp-postprocessing`).
3. **Build One Thin Vertical Slice:**
   - Keep pure gameplay logic in decoupled C# (`Game.Domain`) with EditMode tests.
   - Wire thin `MonoBehaviour` / ScriptableObject / Prefab integration cleanly.
   - Keep `Update()`/`FixedUpdate()` free of per-frame GC allocations.
4. **Verify Immediately Before Advancing:**
   - Compile and run EditMode + PlayMode UTF tests via `unity-pipeline` or `unity-cli`.
   - Enter Play Mode via `unity-pipeline`, exercise the slice, verify zero console errors, and capture a Play Mode screenshot when visual/UI behavior changed.
5. **Persist Handoff Boundary:** Update `GAME_CONTEXT.md` with completed status and commit changes (including all `.meta` files).

## Common Rationalizations

- *"Let me implement all 5 enemy types and the boss before entering Play Mode."* → Prove 1 enemy end-to-end (spawn → AI → damage → death → pool return) before scaling to 5.

## Red Flags

- Writing >400 lines of untested Unity C# without compiling or running Play Mode.
- Leaving `NullReferenceException`s or missing `.meta` files to "fix later."

## Verification

- Slice compiles with zero errors/warnings, passes EditMode/PlayMode tests, and is verified live in Play Mode (`unity-pipeline` / `unity-cli`).
- `GAME_CONTEXT.md` updated at the slice boundary.
