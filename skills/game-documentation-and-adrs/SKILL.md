---
name: game-documentation-and-adrs
description: Maintains concise Unity architectural decision records (ADRs), GAME_SPEC.md, GAME_CONTEXT.md, control/input sheets, and package inventories — detecting and resolving drift between docs and the actual Unity project. Use when recording key design/tech decisions or syncing docs after milestones.
---

# Game Documentation & ADRs

## Overview

When a game changes render pipelines, switches from uGUI to UI Toolkit, or reworks combat formulas, undocumented drift confuses both humans and future Antigravity sessions. This skill keeps Unity project documentation lean, high-signal, and synchronized with actual code and `Packages/manifest.json`.

## When to Use

- Recording significant architectural or design decisions (e.g., *why* Netcode for GameObjects was chosen over Netcode for Entities, *why* UI Toolkit was chosen over uGUI, *why* Addressables was adopted).
- Syncing `GAME_SPEC.md`, `GAME_CONTEXT.md`, and `GEMINI.md` after completing a milestone.
- Detecting documentation drift during `/review` or `/ship`.

## Process

1. **Write Concise ADRs (`docs/decisions/ADR-NNN-<slug>.md`):** Capture **Context**, **Decision**, **Alternatives Considered**, and **Consequences** in under 40 lines.
2. **Keep `GAME_CONTEXT.md` Synchronized with Reality:** Verify `GAME_CONTEXT.md` matches current `ProjectSettings/ProjectVersion.txt`, `Packages/manifest.json`, `.asmdef` files, completed slices, and latest UTF verification counts.
3. **Detect Drift Automatically:** During `/review` and `/ship`, compare `GAME_SPEC.md` and `GEMINI.md` against actual scenes, Input Actions, and UPM packages — fix any stale claims immediately.
4. **Maintain an Actionable `README.md`:** Document required Unity version, how to open/build/test via `unity-cli`, and how to enable both `[Unity](customization://unity)` and `[Unity Game Skills](customization://unity-game-skills)` in Antigravity.

## Common Rationalizations

- *"We'll write docs once the game ships."* → Outdated `GEMINI.md` and `GAME_CONTEXT.md` actively degrade Antigravity's accuracy on every future turn.

## Red Flags

- `GEMINI.md` listing Unity 2022 / Built-in while `ProjectVersion.txt` is Unity 6 / URP.
- Major networking, monetization, or architecture pivots with zero ADR rationale.

## Verification

- `GEMINI.md`, `GAME_CONTEXT.md`, and `GAME_SPEC.md` match live `ProjectVersion.txt`, `Packages/manifest.json`, and `.asmdef` structure.
- Key architectural choices recorded in concise ADRs.
