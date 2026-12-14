---
name: unity-debugging-and-error-recovery
description: Guides systematic root-cause debugging for Unity C# exceptions, physics collisions, missing scripts, URP shader/volume glitches, multiplayer desync, and build failures — delegating subsystem diagnostics to Unity's official using-unity skills. Use whenever Unity tests fail, builds break, or gameplay misbehaves.
---

# Unity Debugging & Error Recovery

## Overview

Guessing at Inspector checkboxes or slapping `if (x != null) return;` around symptoms hides real Unity bugs until they explode in production. This skill enforces a disciplined **reproduce → isolate → diagnose with official `using-unity` skill → minimal fix → Prove-It regression test** loop.

## When to Use

- C# compiler errors, `NullReferenceException` / `MissingReferenceException`, or failing EditMode/PlayMode tests.
- 3D/2D physics tunneling, missed triggers, or raycast failures.
- Magenta shaders, URP Volume post-processing not displaying, or multiplayer lag/desync.
- Android/iOS/WebGL build failures.

## Process

1. **Capture Exact Evidence:** Get the exact console stack trace, failing UTF test name, or build error line (avoid pasting 500 lines of noise).
2. **Route to the Official `using-unity` Diagnostic Skill When Applicable:**
   - 3D collisions/triggers/raycasts/MeshCollider → `using-unity` → `fix-3d-physics-collisions`
   - 2D physics / Rigidbody2D / 2D Physics Core → `using-unity` → `create-2d-physics`
   - URP post-processing not visible → `using-unity` → `urp-postprocessing`
   - Built-in → URP pink/broken materials → `using-unity` → `migrate-birp-to-urp`
   - Multiplayer lag, desync, or connection failure → `using-unity` → `build-multiplayer-game`
   - Android/iOS ad build failure → `using-unity` → `levelplay-unity-integration`
   - Blurry/jittery pixel art → `using-unity` → `configure-2d-pixel-perfect`
   - Running C# eval / Editor diagnostics → `using-unity` → `unity-pipeline` / `unity-cli`
3. **Check High-Frequency Unity Root Causes:**
   - **Destroyed Object Null Pitfall:** Using `?.` on a destroyed `MonoBehaviour` instead of `if (obj != null)`.
   - **Disabled Domain Reload Leak:** Stale `static` fields or events surviving between Play Mode runs.
   - **Broken `.meta` GUID:** Moving/renaming files outside Unity without moving their `.meta` file → `Missing (Mono Script)`.
   - **Execution Order Race:** Subscribing or reading state in `Awake()` before another object initializes (move cross-object wiring to `Start()` or explicit init).
4. **Apply the Minimal Fix & Prove It:** Write a failing EditMode/PlayMode test reproducing the bug, apply the root-cause fix, confirm the test passes, and verify in Play Mode (`unity-pipeline`).

## Common Rationalizations

- *"I'll wrap the line in a `try/catch` or `if (target == null) return;` to silence the error."* → Silencing a broken reference hides why the reference wasn't wired or was destroyed prematurely.

## Red Flags

- Changing 5 Inspector/script settings at once without isolating the root cause.
- Closing a bug without a reproducing test or Play Mode confirmation.

## Verification

- Root cause explicitly named and fixed at the source.
- Regression test passes and Play Mode runs with zero console errors.
