---
name: adversarial-game-design-review
description: Subjects non-trivial Unity game architecture, core loops, multiplayer authority models, and technical plans to a fresh-context adversarial critique via Antigravity subagents before committing to costly implementation. Use before locking architecture, multiplayer sync, economy design, or major refactors.
---

# Adversarial Game Design & Architecture Review

## Overview

Confirmation bias hides fatal flaws in game architecture until they become expensive to fix: client-trusted currency exploits, circular `.asmdef` dependencies, physics-frame desync, or a core loop that isn't actually fun. This skill forces a fresh-context adversarial cross-examination before committing to heavy implementation.

## When to Use

- After `GAME_SPEC.md` is drafted and before Slice 1 implementation.
- Before implementing high-stakes systems: online multiplayer (`build-multiplayer-game`), UGS economy/IAP (`build-live-game`, `implement-in-app-purchases`), save migration, or custom URP Render Graph passes.
- After completing Slice 1 graybox, before investing in full content/art production.

## Process

1. **Strip Away Author Defenses:** Present only objective artifacts (`GAME_SPEC.md`, `.asmdef` graph, key C# interfaces, or Play Mode capture) to a fresh context.
2. **Interrogate Five Adversarial Angles:**
   - **Fun & Core Loop:** *Does this actually create tension and reward in 30 seconds, or is it busywork?*
   - **Exploit & Authority Model:** *If a player modifies memory or sends forged RPCs, can they break the economy or match?*
   - **Scale & Frame Budget:** *What happens to CPU/GC/draw calls when 100 enemies, projectiles, and UI popups happen simultaneously?*
   - **Unity Lifecycle & Edge Cases:** *What breaks on scene reload, pause, alt-tab, disconnect/reconnect, or Disabled Domain Reload?*
   - **Scope & Maintainability:** *Can a solo dev/small team realistically finish and maintain this system?*
3. **Optional Fresh Antigravity Subagent Critique:** Invoke `unity-code-reviewer`, `unity-security-liveops-auditor`, or `unity-game-feel-ux-auditor` via `invoke_subagent` with zero conversation bias.
4. **Resolve High-Impact Findings** in `GAME_SPEC.md` or design before building further.

## Common Rationalizations

- *"We can refactor the networking authority / save format after we finish all 10 levels."* → Retrofitting server authority or decoupled architecture after content production is 10x harder than getting it right upfront.

## Red Flags

- Skipping adversarial review before building multiplayer, IAP/economy, or custom rendering pipelines.
- Dismissing edge cases (*"players probably won't pause mid-transition"*).

## Verification

- Adversarial critique documented with concrete risks either mitigated in `GAME_SPEC.md` or explicitly accepted by the user.
