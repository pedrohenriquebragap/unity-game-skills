---
name: unity-script-and-prefab-simplification
description: Simplifies complex Unity MonoBehaviours, decouples pure C# logic, consolidates duplicate prefabs into Prefab Variants, and cleans unused assets without changing gameplay behavior. Use when C# scripts or prefab hierarchies have accumulated unnecessary complexity.
---

# Unity Script & Prefab Simplification

## Overview

Fast game iteration naturally creates 600-line `PlayerController.cs` God classes, copy-pasted enemy prefabs, and unused prototype scripts. This skill refactors Unity C# and prefabs for clarity and maintainability while **preserving 100% identical gameplay behavior**.

## When to Use

- A `MonoBehaviour` has grown bloated (>250–300 lines) mixing input, state, physics, VFX, and UI.
- Multiple prefabs share nearly identical hierarchies instead of using Prefab Variants and ScriptableObject configs.
- After prototyping a mechanic and before scaling content production.

## Process

1. **Lock Behavioral Baseline First:** Ensure all EditMode/PlayMode UTF tests pass and verify baseline Play Mode behavior (`unity-pipeline`).
2. **Simplify C# Safely:**
   - Extract pure C# state/math into `Game.Domain` classes testable in EditMode.
   - Replace nested boolean flag spaghetti with explicit state machines or clean helper methods.
   - Preserve `[FormerlySerializedAs("oldName")]` whenever renaming serialized fields so existing scenes/prefabs never lose Inspector data!
3. **Simplify Prefabs & Assets Safely:**
   - Convert duplicated prefabs into clean **Prefab Variants** backed by ScriptableObject data.
   - Use `using-unity` → `generate-editor-search-query` to find unreferenced assets or broken script references before deleting anything.
   - Always move/delete assets together with their `.meta` files (never break GUIDs).
4. **Prove Parity:** Re-run all EditMode/PlayMode tests and confirm identical Play Mode behavior via `unity-pipeline`.

## Common Rationalizations

- *"I'll rename this `[SerializeField]` variable directly — it's cleaner."* → Renaming a serialized field without `[FormerlySerializedAs]` silently wipes values across every prefab and scene in the project!

## Red Flags

- Refactoring serialized fields without `[FormerlySerializedAs]` or scene verification.
- Changing gameplay tuning values during a "simplification" pass.

## Verification

- All EditMode and PlayMode tests pass unchanged.
- Zero lost Inspector references or `Missing (Mono Script)` warnings in Play Mode.
