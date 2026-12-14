---
name: game-concept-interview
description: Extracts the real game concept, core loop, target platforms, art/render direction, multiplayer/LiveOps scope, and technical boundaries through a focused one-question-at-a-time interview in Antigravity. Use when a game idea is underspecified before writing GAME_SPEC.md or initializing a new Unity project.
---

# Game Concept Interview

## Overview

Game projects fail more often from unclear scope and mismatched platform targets than from C# bugs. This skill conducts a crisp, Antigravity-native briefing interview (using `ask_question` where multiple-choice options speed alignment) until ~95% clarity is reached before invoking `game-spec-driven-design` or `using-unity` → `new-unity-project`.

## When to Use

- The user gives an open-ended game prompt (e.g., *"build a 2D roguelike in Unity"*, *"create a mobile puzzle game"*).
- Target platforms, render pipeline (URP 2D/3D vs. HDRP), multiplayer/LiveOps, or monetization decisions are unspecified.
- The user wants to stress-test their game scope before creating a Unity project.

## Process

1. **Extract Known Constraints:** Never re-ask anything the user already specified.
2. **Clarify High-Leverage Game Decisions (One Focus at a Time):**
   - **Core Loop & Win/Lose State:** What does the player do every 10–30 seconds, and how does a run/level end?
   - **Target Platforms & Performance Floor:** PC, Mobile (iOS/Android), WebGL/WebGPU, Console, or XR (Quest/OpenXR)? Target FPS (`60`/`90`/`120`)?
   - **Visual Pipeline & Perspective:** 2D Pixel-Perfect, 2D HD, 3D Stylized URP, 3D Realistic, or XR?
   - **Connected Features (Optional):** Single-player offline, Online Multiplayer (`build-multiplayer-game`), Vivox Voice (`setup-vivox-voice-chat`), UGS LiveOps (`build-live-game`), IAP/Ads (`implement-in-app-purchases`, `levelplay-unity-integration`)?
   - **Scope & Milestone Goal:** Playable prototype, vertical slice, or store-ready release?
3. **Offer Opinionated Unity Defaults:** Propose Unity 6 + URP + Input System + UI Toolkit/uGUI + EditMode/PlayMode UTF when the user has no strong preference.
4. **Confirm Concept Summary** before transitioning to `game-spec-driven-design` (and `using-unity` → `new-unity-project`).

## Common Rationalizations

- *"Let's open Unity and start coding movement; we'll figure out Mobile vs. PC and 2D vs. 3D later."* → Platform and render pipeline choices dictate input, UI safe areas, texture compression, shaders, and frame budgets from day one.

## Red Flags

- Generating Unity scripts before clarifying core loop, platform target, and render pipeline.
- Asking 15 scattered questions at once instead of high-leverage structured choices.

## Verification

- Core loop, win/lose states, target platforms, render pipeline, connected services, and milestone scope are explicitly confirmed.
- Ready to author `GAME_SPEC.md`.
