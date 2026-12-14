---
name: unity-csharp-and-architecture
description: Designs clean, modular Unity C# architectures using Assembly Definitions (.asmdef), decoupled pure-C# domain models, ScriptableObject configs/events, zero-allocation hot paths, and safe Unity lifecycle patterns. Use when designing new gameplay systems, C# interfaces, or Editor tools.
---

# Unity C# & Systems Architecture

## Overview

Spaghetti `MonoBehaviour` God classes with `public` fields, circular references, and `FindObjectOfType` calls make Unity projects slow to compile, impossible to unit test, and fragile to iterate. This skill establishes clean, idiomatic, high-performance Unity C# architecture.

## When to Use

- Designing new gameplay modules, state machines, inventories, combat, dialogue, or networking interfaces.
- Structuring `.asmdef` boundaries and `Assets/_Project/` folder hierarchies.
- Authoring custom Editor tools or node/graph editors (pair with `using-unity` → `build-gtk` on Unity 6.6+).

## Process

1. **Enforce Clean Assembly Boundaries (`.asmdef`):**
   - `Game.Domain` — Pure C# gameplay logic, interfaces, value types, state machines (zero scene dependencies; fast EditMode tests).
   - `Game.Gameplay` — Thin `MonoBehaviour` adapters, ScriptableObject data/event channels, physics/input bridges.
   - `Game.UI` — UI Toolkit / uGUI views bound cleanly via events/view-models (never directly mutating core physics/combat internals).
   - `Game.Editor` — Editor-only scripts (`includePlatforms: ["Editor"]`) — zero risk of breaking player builds.
2. **Follow Idiomatic Unity C# Standards:**
   - Use `[SerializeField] private` + read-only properties instead of mutable `public` fields.
   - Subscribe/unsubscribe events symmetrically in `OnEnable()` / `OnDisable()`.
   - Cancel `Awaitable` / async operations cleanly via `destroyCancellationToken` (Unity 2022.2+/6+).
   - Never use `?.` or `??` on `UnityEngine.Object` subclasses (bypassed Unity's overloaded null check for destroyed objects); use explicit `if (obj != null)`.
   - Guard static state for Enter Play Mode Options (Disabled Domain Reload) using `[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]`.
3. **Guarantee Zero Hot-Path GC:**
   - Cache `Component` references in `Awake()`, cache `Shader.PropertyToID` / `Animator.StringToHash`, use `ObjectPool<T>`, and use `NonAlloc` physics queries.

## Common Rationalizations

- *"Adding `.asmdef` files is extra setup for a small game."* → Assembly Definitions cut C# recompile times by 3–10x and prevent Editor/runtime circular dependency bugs from day one.

## Red Flags

- `MonoBehaviour` classes >300 lines mixing input, physics, UI text updates, and audio playback.
- `new WaitForSeconds(...)`, LINQ, or `GetComponent<T>()` inside `Update()` / `FixedUpdate()`.
- Static singletons holding stale references across Play Mode reloads.

## Verification

- Zero circular `.asmdef` dependencies and zero compiler warnings.
- Core domain classes are covered by fast EditMode UTF tests.
