---
name: unity-code-and-scene-review
description: Conducts a five-axis review of Unity C# scripts, .asmdef boundaries, prefabs, and scenes covering gameplay correctness, architecture, GC/frame-budget performance, prefab/.meta hygiene, and official using-unity alignment. Use before merging any feature or cutting a milestone.
---

# Unity Code & Scene Review

## Overview

Reviews Unity changes with the rigor of a Principal Game Engineer — checking not only C# syntax, but Unity lifecycle correctness, zero hot-path GC allocations, prefab/scene serialization safety, and alignment with Unity Technologies' official `using-unity` skills.

## When to Use

- Before merging any feature branch or PR in a Unity project.
- After finishing a vertical slice or milestone in `GAME_PLAN.md`.
- When running `/review` or spawning `unity-code-reviewer`.

## Process

1. **Read Context First:** Check `GAME_SPEC.md`, `GAME_STANDARDS.md`, and the PR/diff (including `.meta`, `.asmdef`, `.prefab`, and `.unity` diffs).
2. **Evaluate All Five Axes:**
   - **1. Gameplay & Lifecycle Correctness:** Matches spec, safe `UnityEngine.Object` null checks, symmetric `OnEnable`/`OnDisable`, `destroyCancellationToken`, Domain Reload safety.
   - **2. C# & `.asmdef` Architecture:** Clean domain/adapter separation, `[SerializeField] private`, acyclic `.asmdef` graph, Editor code isolated.
   - **3. GC & Frame-Budget Performance:** Zero per-frame allocations in `Update`/`FixedUpdate`, `ObjectPool<T>`, `NonAlloc` physics, cached IDs/components.
   - **4. Scene, Prefab & `.meta` Hygiene:** No orphaned or missing `.meta` files, zero `Missing (Mono Script)`, no stray `Debug.Log` spam, clean Prefab Variants.
   - **5. Official `using-unity` Alignment:** Follows official Unity plugin guides (and `project-auditor-fixes` when run).
3. **Categorize Findings:** Label each finding **Critical**, **Required**, **Optional**, or **Nit** with exact file:line / prefab path and concrete fix.
4. **Emit Verdict:** `APPROVE` (zero Critical/Required issues) or `REQUEST CHANGES`.

## Common Rationalizations

- *"The diff is mostly a `.prefab` YAML change, I'll skim past it."* → Prefab diffs reveal accidentally unhooked Inspector events, missing scripts, and unintended overrides.

## Red Flags

- Approving code with `GetComponent`/LINQ inside `Update()` or missing `.meta` files.
- Skipping test and Play Mode verification review.

## Verification

- All five axes evaluated with concrete evidence and actionable fixes for every Critical/Required item.
