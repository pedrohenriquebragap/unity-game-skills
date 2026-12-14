---
name: using-unity-game-skills
description: Discovers and routes Unity game development lifecycle skills in Antigravity while pairing them with Unity Technologies' official Unity plugin (using-unity). Use at the start of any Unity session or when deciding which engineering workflow and official Unity reference apply to the task.
---

# Using Unity Game Skills

## Overview

`unity-game-skills` is the Antigravity-native game engineering lifecycle layer built to pair seamlessly with Unity Technologies' official `unity` plugin (`/using-unity`). Together they combine **structured engineering discipline** (`DEFINE → PLAN → BUILD → VERIFY → REVIEW → SHIP`) with **Unity's 35 official subsystem guides**.

## When to Use

- Starting a new Unity game development session in Antigravity.
- Deciding which lifecycle skill, official `using-unity` guide, or specialist persona applies to a task.
- Resuming an existing Unity project cleanly via `GAME_CONTEXT.md`.

## Process

1. **Confirm the Official Unity Plugin Is Enabled:** Verify `/using-unity` is available in your skills list. If it is disabled, prompt the user with `[Unity](customization://unity)` so they can enable it live with one click.
2. **Route to the Lifecycle Skill (The *How*):**
   - **Define:** `game-concept-interview` → `gameplay-loop-refine` → `game-spec-driven-design`
   - **Plan:** `game-standards-and-constraints` → `milestone-and-slice-planning`
   - **Build:** `incremental-vertical-slicing`, `unity-tdd-and-playmode-testing`, `unity-context-engineering`, `unity-docs-and-plugin-grounded-dev`, `adversarial-game-design-review`, `unity-ui-and-game-feel`, `unity-csharp-and-architecture`
   - **Verify:** `playmode-and-pipeline-verification`, `unity-debugging-and-error-recovery`
   - **Review:** `unity-code-and-scene-review`, `unity-script-and-prefab-simplification`, `unity-security-and-liveops-hardening`, `unity-performance-and-frame-budget`, `game-accessibility-and-localization`, `game-ux-and-polish-auditing`
   - **Ship:** `unity-git-lfs-and-versioning`, `unity-ci-cd-and-build-automation`, `unity-upgrade-and-pipeline-migration`, `game-documentation-and-adrs`, `unity-telemetry-and-diagnostics`, `game-release-and-store-launch`
3. **Pair with the Exact Official `using-unity` Reference (The *Unity APIs*):** Consult `references/official-unity-plugin-bridge.md` and read the matching skill inside `using-unity` before writing Unity C#, shaders, UI, physics, audio, Netcode, UGS, IAP, or CLI commands.
4. **Enforce Definition of Done:** Check `references/definition-of-done.md` before marking any task complete.

## Common Rationalizations

- *"I already know Unity C#, I don't need to check `using-unity`."* → Unity 6 URP Render Graph, UGS Cloud Code, Netcode, UI Toolkit, and `unity-pipeline` evolve rapidly; always ground in the official plugin.
- *"It's a small feature, I'll skip the test and Play Mode check."* → Unverified Unity edits break serialized references and throw runtime `NullReferenceException`s immediately.

## Red Flags

- Writing Unity subsystem code without loading the corresponding `using-unity` reference.
- Running concurrent `unity-cli`/`unity-pipeline` write commands from multiple Antigravity subagents.

## Verification

- Both lifecycle skill and matching `using-unity` reference identified before editing code.
- `GEMINI.md` and `GAME_CONTEXT.md` consulted at session start.
