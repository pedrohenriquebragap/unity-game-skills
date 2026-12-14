---
name: unity-tdd-and-playmode-testing
description: Drives Unity C# gameplay development with EditMode and PlayMode Unity Test Framework tests using the red-green-refactor and Prove-It bug-fixing loops, backed by unity-pipeline and unity-cli execution. Use when implementing game logic, fixing gameplay/physics bugs, or changing behavior.
---

# Unity TDD & PlayMode Testing

## Overview

Unity games often skip automated testing because developers lump pure math and state machines inside `MonoBehaviour`s. By separating pure C# domain logic (**EditMode** tests, millisecond feedback) from scene/physics/UI wiring (**PlayMode** tests), you catch regressions instantly and prove every bug fix permanently.

## When to Use

- Implementing any gameplay formula, state machine, inventory/economy system, AI decision logic, or save serializer.
- Fixing any gameplay, collision, trigger, UI, or networking bug (mandatory **Prove-It** pattern).
- Refactoring existing Unity systems.

## Process

1. **Choose the Right Test Tier (`references/unity-testing-patterns.md`):**
   - **EditMode (`Tests/EditMode/`):** Pure C# rules, ScriptableObject validation, math, state transitions, serialization.
   - **PlayMode (`Tests/PlayMode/`):** Physics collisions/triggers, NavMesh agents, coroutines, UI clicks, object pooling, scene transitions.
2. **Red → Green → Refactor (New Behavior):**
   - Write the failing NUnit / `[UnityTest]` first.
   - Run it via `using-unity` → `unity-pipeline` (fast in-Editor test run) or `unity-cli` (`build-run-test`) and confirm it fails for the right reason.
   - Write the minimal clean C# implementation to make it pass.
   - Refactor for clarity and zero hot-path GC while keeping tests green.
3. **Prove-It Pattern (Bug Fixes):**
   - Reproduce the bug with a failing EditMode or PlayMode test first.
   - Diagnose the root cause (consulting `fix-3d-physics-collisions` or `create-2d-physics` in `using-unity` when physics-related).
   - Fix the root cause, prove the new regression test passes, and confirm in live Play Mode.

## Common Rationalizations

- *"Unity games are too visual to unit test."* → 70%+ of gameplay bugs live in pure logic (health, cooldowns, economy, state machines, save parsing) and physics/trigger wiring — both are fast and deterministic to test in UTF.

## Red Flags

- Marking failing tests `[Ignore]` or weakening assertions to get to green.
- Fixing a gameplay bug without adding a regression test that would have caught it.

## Verification

- All EditMode and PlayMode tests pass via `unity-pipeline` / `unity-cli`.
- Every new behavior or bug fix is backed by an automated test.
