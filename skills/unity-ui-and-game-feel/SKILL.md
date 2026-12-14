---
name: unity-ui-and-game-feel
description: Builds production-quality Unity UI (UI Toolkit or uGUI) and responsive game feel ("juice", visual hierarchy, lighting, post-processing, audio feedback) natively paired with Unity's official create-ui, craft-game-floors, urp-postprocessing, and route-audio-to-mixer-groups skills. Use when crafting menus, HUDs, or elevating a prototype to playable polish.
---

# Unity UI & Game Feel Engineering

## Overview

The gap between a stiff student prototype and a shippable Unity game is **responsiveness, visual clarity, and sensory feedback**. This skill combines clean UI engineering with tactile game feel while delegating framework specifics to Unity's official `using-unity` skills.

## When to Use

- Building or redesigning Unity menus, HUDs, inventory screens, or Editor tools (`using-unity` → `create-ui`).
- Elevating a graybox prototype into a cohesive, juicy playable build (`using-unity` → `craft-game-floors`).
- Tuning lighting, URP post-processing (`urp-postprocessing`), 2D pixel perfection (`configure-2d-pixel-perfect`), and audio mix (`route-audio-to-mixer-groups`).

## Process

1. **Match the Project's UI Framework (`using-unity` → `create-ui`):**
   - Inspect existing UI assets before creating new ones (UI Toolkit UXML/USS vs. uGUI Canvas vs. Editor IMGUI) — never mix frameworks inconsistently.
   - Enforce responsive anchors, mobile Safe Area margins, full keyboard/gamepad focus navigation, and `4.5:1` text contrast.
   - In uGUI: split static and dynamic canvases and disable `Raycast Target` on non-interactive visuals.
2. **Apply `craft-game-floors` Polish Pillars:**
   - **Clear Affordances:** Interactive objects, hazards, and player silhouettes pop cleanly against backgrounds via value/color contrast and lighting.
   - **Tactile Feedback (Juice):** Pair player actions with synchronized micro-feedback (animation anticipation/follow-through, subtle hitstop/camera punch, particles, spatial/UI SFX routed through Audio Mixer groups).
   - **Complete Flow:** Title → Gameplay → Pause → Win/Lose → Instant Restart with smooth transitions and persistent settings/saves.
3. **Verify Visually in Play Mode:** Capture Play Mode screenshots via `unity-pipeline` across target aspect ratios (16:9, mobile portrait/landscape, ultrawide) and inspect critically.

## Common Rationalizations

- *"It's just placeholder UI, we don't need proper anchors or controller focus."* → Broken anchors and mouse-only UI linger until launch and cause painful regressions on every new screen.

## Red Flags

- Silent buttons, silent hits, or missing win/lose/restart states.
- Hardcoded UI text strings instead of Localization tables (when localization is configured).
- Mixing UI Toolkit and uGUI randomly in the same HUD.

## Verification

- Play Mode screenshots (`unity-pipeline`) confirm clean layout across aspect ratios, readable contrast, and cohesive visual hierarchy.
- Full input navigation (mouse/touch + keyboard/gamepad) verified with zero console errors.
