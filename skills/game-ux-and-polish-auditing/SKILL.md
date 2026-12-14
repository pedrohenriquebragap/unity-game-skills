---
name: game-ux-and-polish-auditing
description: Audits playable Unity builds and Play Mode captures across core loop clarity, game feel, visual hierarchy, lighting/URP post-processing, audio feedback, and UI ergonomics with P0-P3 triage — paired with Unity's official craft-game-floors, create-ui, urp-postprocessing, and route-audio-to-mixer-groups skills. Use when elevating a prototype to ship-ready quality.
---

# Game UX & Polish Auditing

## Overview

A bug-free game can still fail if it feels flat, silent, confusing in the first 60 seconds, or visually muddy. This skill applies structured P0–P3 game-direction critique paired with Unity's official **`using-unity` → `craft-game-floors`** to turn working prototypes into cohesive, polished games.

## When to Use

- After completing Slice 1 (playable graybox) or Slice 3 (polish pass).
- When a game feels "flat", "stiff", "silent", or looks like "programmer art".
- Before playtests, demos, or store launch.

## Process

1. **Capture Live Play Mode Evidence:** Use `unity-pipeline` to enter Play Mode and capture screenshots of the Title Screen, Core Gameplay, Pause Menu, and Win/Lose screens.
2. **Audit Across Five Game-Direction Pillars (with `using-unity` → `craft-game-floors`):**
   - **First 60 Seconds & Core Loop:** Immediate player clarity, unmistakable objective, clean win/lose/restart loop, persistent save/settings.
   - **Tactile Game Feel (Juice):** Input responsiveness, animation/VFX/audio confirmation on every player action, readable enemy/hazard telegraphing.
   - **Visual Hierarchy & Lighting:** Strong figure-ground separation, cohesive palette, intentional URP post-processing (`urp-postprocessing`), crisp 2D pixels if retro (`configure-2d-pixel-perfect`).
   - **Audio Mix & Feedback:** Distinct SFX/UI/Music balance routed cleanly via Audio Mixer groups (`route-audio-to-mixer-groups`).
   - **UI/UX Polish:** Clean alignment, hover/focus/press states, safe-area compliance, zero text truncation (`create-ui`).
3. **Triage Findings (P0–P3):** Fix all **P0** (softlocks, unreadable HUD, broken loop) and **P1** (silent actions, flat lighting, stiff feel) before advancing to release.

## Common Rationalizations

- *"Players will figure out the controls and goal after a few tries."* → Confusion in the first 60 seconds causes immediate drop-off.

## Red Flags

- Shipping a build with placeholder UI, silent interactions, or no restart/quit path.
- Reviewing UI/lighting from Scene View instead of Play Mode captures.

## Verification

- Zero P0 and P1 findings remain from `unity-game-feel-ux-auditor`.
- Updated Play Mode screenshots (`unity-pipeline`) confirm clear visual hierarchy and cohesive polish.
