---
name: game-spec-driven-design
description: Creates a structured Game & Technical Design Specification (GAME_SPEC.md) covering core loop, target platforms, Unity version & UPM packages, official using-unity skill map, C#/.asmdef architecture, testing strategy, and boundaries before writing code. Use at project start or for feature delta specs.
---

# Game Spec-Driven Design

## Overview

`GAME_SPEC.md` is the single source of truth combining a concise Game Design Document (GDD) and Technical Design Document (TDD). Every C# module, `.asmdef`, UPM package, and official `using-unity` integration traces back to this spec.

## When to Use

- Starting any new Unity game or prototype (pair with `using-unity` → `new-unity-project` and `unity-package-management`).
- Adding a major new gameplay system to an existing Unity project — write a **delta spec** (`GAME_SPEC-<feature-slug>.md`) without overwriting `GAME_SPEC.md`.

## Process

1. **Check for Existing `GAME_SPEC.md`:**
   - Absent → author full `GAME_SPEC.md`.
   - Present and modifying/extending → author a focused delta spec (`GAME_SPEC-<slug>.md`).
2. **Phase 0 — System Capability Map (Multi-System Games):**
   - List core assemblies/modules (`Game.Domain`, `Game.Gameplay`, `Game.UI`, `Game.Audio`, `Game.Networking`), dependency direction (strictly acyclic `.asmdef` graph), and vertical-slice build order.
3. **Author All Six Core Sections of `GAME_SPEC.md`:**
   - **1. Game Concept & Core Loop:** Genre, 30-second loop, win/lose/restart states, target feel (`craft-game-floors`).
   - **2. Target Platforms, Unity Version & Packages:** Unity version (e.g., Unity 6 LTS), render pipeline (URP 2D/3D/HDRP), target platforms, required UPM packages (`unity-package-management`).
   - **3. Official `using-unity` Integration Map:** Explicit list of official `using-unity` skills governing each subsystem (`references/official-unity-plugin-bridge.md`).
   - **4. C#, Scene & Asset Architecture:** Folder structure (`Assets/_Project/`), `.asmdef` layout, ScriptableObject data strategy, UI framework (`UI Toolkit` vs. `uGUI`), Input System actions.
   - **5. Testing & Play Mode Verification Strategy:** EditMode pure-logic tests, PlayMode integration tests, `unity-pipeline` runtime & screenshot gates.
   - **6. Boundaries (Always / Ask First / Never):** Performance floors, server-authority rules, asset/Git LFS boundaries.
4. **Confirm with the User** before bootstrapping the Unity project or writing C# code.

## Common Rationalizations

- *"Game dev is exploratory, specs kill creativity."* → A 1-page `GAME_SPEC.md` prevents circular `.asmdef` spaghetti, wrong render pipelines, and endless rewrites while leaving room for rapid Play Mode iteration.

## Red Flags

- Starting C# scripts without deciding UI framework (`UI Toolkit` vs. `uGUI`), Input System vs. Legacy Input, or URP vs. Built-in.
- Overwriting an existing `GAME_SPEC.md` during a feature addition instead of creating a delta spec.

## Verification

- `GAME_SPEC.md` exists in the project root with all six sections complete and official `using-unity` skills mapped.
- User has approved the spec prior to implementation.
