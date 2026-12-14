---
name: game-standards-and-constraints
description: Establishes a Unity project's written quality contract (GAME_STANDARDS.md) with explicit FPS/frame-time budgets, GC allocation ceilings, build-size caps, architecture floors, and Project Auditor gates, and prevents agents from silently weakening them. Use when defining project quality standards or stopping quality drift.
---

# Game Standards & Constraints

## Overview

Under deadline or complexity pressure, agents quietly lower quality: putting `GetComponent` in `Update()`, disabling failing PlayMode tests, suppressing compiler warnings, or ignoring Project Auditor findings. This skill writes a binding `GAME_STANDARDS.md` contract and guards the floor throughout development.

## When to Use

- Starting any serious Unity game project where no `GAME_STANDARDS.md` exists yet.
- Setting target FPS, GC alloc ceilings, mobile/WebGL size limits, or multiplayer security floors.
- Stopping regressions in warnings, skipped tests, or unoptimized assets.

## Process

1. **Interview or Propose Production Defaults** across six dimensions:
   - **Frame Budget & GC Floor:** Target FPS (`60 FPS / 16.6 ms` mobile/WebGL, `120 FPS / 8.3 ms` PC, `90 FPS / 11.1 ms` XR) and `0 B/frame` steady-state GC allocation in hot gameplay loops.
   - **Memory & Build-Size Budget:** Explicit RAM ceiling and build size cap (e.g., WebGL `< 30 MB` compressed initial download, Mobile `< 150 MB` store download).
   - **Code & Architecture Floor:** Zero C# compiler errors/warnings, `.asmdef` boundaries enforced, zero `Missing (Mono Script)`, `.meta` files tracked cleanly, zero `#pragma warning disable` without justification.
   - **Official Unity Compliance Floor:** Zero critical findings from `using-unity` → `project-auditor-fixes`; Audio (`optimize-audio`), TMP (`optimize-text-mesh-pro`), and SpriteAtlas (`manage-sprite-atlas`) standards met.
   - **Testing & Play Mode Floor:** EditMode tests for pure logic, PlayMode tests for gameplay/physics/UI, zero console errors in `unity-pipeline` Play Mode runs.
   - **Security & Accessibility Floor:** Server authority for LiveOps/multiplayer/IAP, zero hardcoded secrets, GAG/XAG contrast (`4.5:1`) and remappable inputs.
2. **Write `GAME_STANDARDS.md`** in the project root.
3. **Enforce the Floor Guard:** Never delete/skip tests (`[Ignore]`), suppress warnings, or lower performance budgets to turn a check green. Any threshold relaxation requires explicit user approval logged in `GAME_STANDARDS.md`.

## Common Rationalizations

- *"We'll fix GC allocations and Project Auditor warnings right before launch."* → Architectural GC and coupling debt compounds across every system and becomes painful to untangle late.

## Red Flags

- Adding `[Ignore]` to failing UTF tests or `#pragma warning disable` to silence compiler warnings.
- Lowering FPS or memory budgets without user approval.

## Verification

- `GAME_STANDARDS.md` exists in the project root with concrete numeric targets for all six dimensions.
- Referenced by `GEMINI.md`, `/review`, `/perf`, and `/ship`.
