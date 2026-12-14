---
name: milestone-and-slice-planning
description: Breaks GAME_SPEC.md into dependency-ordered playable vertical slices and atomic tasks with explicit using-unity skill pairings, UTF tests, and Play Mode acceptance criteria. Use once GAME_SPEC.md is approved and before building systems in Unity.
---

# Milestone & Vertical-Slice Planning

## Overview

Building horizontal layers in isolation (e.g., spending two weeks on a save system and main menu before the player can even move or win) hides core-loop problems until it is too late. This skill structures `GAME_PLAN.md` around **thin, playable vertical slices** ordered by technical dependency.

## When to Use

- `GAME_SPEC.md` is approved and you are ready to sequence implementation.
- Planning a multi-system milestone (e.g., adding online multiplayer, combat overhaul, or mobile monetization).

## Process

1. **Read `GAME_SPEC.md` and `GAME_STANDARDS.md`** (if present).
2. **Sequence into Playable Vertical Slices:**
   - **Slice 0 — Bootstrap & Context:** Unity project + UPM packages (`new-unity-project`, `unity-package-management`), `.asmdef` boundaries, `GEMINI.md`, `GAME_CONTEXT.md`, Git LFS `.gitignore`.
   - **Slice 1 — Graybox Playable Core Loop:** Player input, primary mechanic, basic enemy/obstacle, unmistakable win/lose/restart flow (`craft-game-floors`), verified in Play Mode.
   - **Slice 2 — Core Subsystems:** Physics (`create-2d-physics` / `fix-3d-physics-collisions`), AI (`initialize-ai-navigation`), UI (`create-ui`), Audio (`route-audio-to-mixer-groups`), Save/LiveOps (`build-live-game`), Multiplayer (`build-multiplayer-game`).
   - **Slice 3 — Visual Polish, Feel & Accessibility:** Lighting/URP post-processing (`urp-postprocessing`), juice/feedback, localization (`localize-unity-project`), accessibility audit.
   - **Slice 4 — Profiling, QA & Release:** Project Auditor (`project-auditor-fixes`), Audio/TMP/Atlas/Web optimization, automated `unity-cli` builds, `/ship` parallel fan-out.
3. **Define Each Task Atomically:** List target `.asmdef`/files, paired official `using-unity` skill, EditMode/PlayMode test, and `unity-pipeline` verification check.
4. **Save `GAME_PLAN.md`** and register the active slice in Antigravity's `update_steps` once execution starts.

## Common Rationalizations

- *"Let's build the entire shop, achievements, and settings menu before the gameplay loop works."* → Always prove the playable graybox loop in Slice 1 first.

## Red Flags

- Tasks without a paired `using-unity` reference when touching Unity subsystems.
- Tasks with no automated test or Play Mode acceptance criterion.

## Verification

- `GAME_PLAN.md` sequences Slices 0–4 in dependency order.
- Every task names its `.asmdef`, official `using-unity` skill, and concrete verification gate.
