---
name: playmode-and-pipeline-verification
description: Performs live runtime, compilation, test, and visual screenshot verification in a running Unity Editor or dev Player using Unity's official unity-pipeline and unity-cli skills. Use after every gameplay, UI, shader, physics, or scene change to prove real runtime behavior.
---

# Play Mode & Pipeline Verification

## Overview

In Unity development, "the C# file saved cleanly" proves nothing about runtime behavior: serialized Inspector links break, shaders compile magenta, UI clips on mobile aspect ratios, and `OnTriggerEnter` fails due to layer matrices. This skill pairs Antigravity with Unity Technologies' official **`using-unity` → `unity-pipeline`** and **`unity-cli`** skills for ground-truth runtime proof.

## When to Use

- After completing any vertical slice, UI screen, physics tweak, shader/URP Volume change, or bug fix.
- Before requesting review or running `/ship`.

## Process

1. **Load the Official Runtime Driver:** Read `using-unity` → `unity-pipeline` (for a running Editor or dev Player via `com.unity.pipeline`) or `unity-cli` (`playmode-verification-loop` / `build-run-test`).
2. **Execute the 4-Step Verification Loop (Serially — Never Concurrently):**
   - **Step 1 — Compile & Console Check:** Trigger script compilation and confirm zero compiler errors and zero new warnings.
   - **Step 2 — Automated UTF Suites:** Run relevant EditMode and PlayMode Unity Test Framework tests.
   - **Step 3 — Live Play Mode Execution:** Enter Play Mode, exercise the target gameplay/UI interaction (via C# evaluation or test input), and inspect console logs for zero exceptions or `NullReferenceException`s.
   - **Step 4 — Visual Screenshot Proof:** Capture Play Mode screenshots via `unity-pipeline` and inspect them for clipping, lighting/post-processing glitches, missing textures/materials, and HUD alignment.
3. **Log Baseline in `GAME_CONTEXT.md`:** Record the verified pass count and screenshot evidence at the slice boundary.

## Common Rationalizations

- *"The C# logic is simple, I don't need to enter Play Mode."* → Serialized prefab fields, Physics Layer Collision Matrices, and UI Canvas scaling only reveal bugs at runtime.

## Red Flags

- Declaring a UI, shader, or gameplay fix done without running Play Mode or checking console output.
- Running two `unity-pipeline` / `unity-cli` sessions concurrently against the same Unity Editor.

## Verification

- Compilation clean, UTF tests green, Play Mode executed with zero red console errors, and visual screenshot inspected for UI/rendering changes.
