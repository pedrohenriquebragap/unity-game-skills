---
name: gameplay-loop-refine
description: Refines raw game ideas into sharp, playable core loops, progression arcs, risk-reward tension, and scope-safe vertical slices through structured divergent and convergent design. Use when a game concept feels vague, flat, or overscoped before locking GAME_SPEC.md.
---

# Gameplay Loop Refinement

## Overview

Before writing 50 C# scripts, great game teams stress-test the **30-second core loop**. This skill uses divergent and convergent design thinking to turn vague ideas into a tight, fun, buildable vertical slice aligned with Unity's `using-unity` → `craft-game-floors` principles.

## When to Use

- A game pitch lacks a clear risk-reward loop, win/lose condition, or moment-to-moment hook.
- The user wants to compare 2–3 mechanical twists before committing to implementation.
- A prototype feels flat or overly complex and needs scope pruning into a sharp vertical slice.

## Process

1. **Isolate the 30-Second Core Loop:** Map `Player Action → Immediate Feedback (Juice/Audio/VFX) → World Reaction → Meaningful Decision / Progression`.
2. **Diverge (2–3 Distinct Mechanical Directions):** Propose meaningfully different core-loop variations (e.g., real-time physics vs. turn-based tactical, push-your-luck scoring vs. wave survival) with clear trade-offs in fun, technical complexity, and art/content cost.
3. **Apply the `craft-game-floors` Reality Check:** Ensure the chosen loop has an unambiguous goal, win/lose/restart cycle, readable player affordances, and sensory feedback even in graybox form.
4. **Cut Scope Ruthlessly for V1:** Separate **V1 Vertical Slice** (minimum playable proof of fun) from **V2+ Backlog** (extra biomes, meta-progression, cosmetics, extra modes).
5. **Lock into `GAME_SPEC.md`:** Hand off the converged loop and V1 boundary to `game-spec-driven-design`.

## Common Rationalizations

- *"We'll add 12 weapons, crafting, and multiplayer in Milestone 1."* → Overscoped Milestone 1 builds never reach a fun playable state. Prove the 30-second loop first.

## Red Flags

- A "core loop" with no failure state, no meaningful choice, or no clear win condition.
- Deferring "making it feel good" until the end of the project instead of building feedback into the slice.

## Verification

- 30-second core loop, win/lose states, and V1 vs. V2 scope boundary are explicitly agreed upon.
- Ready to translate into `GAME_SPEC.md`.
