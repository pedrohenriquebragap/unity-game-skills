---
name: unity-upgrade-and-pipeline-migration
description: Plans and executes safe Unity version upgrades, Built-in to URP render pipeline migrations, GraphView to Graph Toolkit (GTK) migrations, and legacy SDK/input/physics replacements — delegating technical migration steps to Unity's official migrate-birp-to-urp, build-gtk, unity-package-management, and implement-in-app-purchases skills. Use when upgrading Unity or retiring legacy systems.
---

# Unity Upgrade & Pipeline Migration

## Overview

Upgrading Unity LTS versions, migrating from Built-in Render Pipeline (BiRP) to URP, or replacing legacy packages (Input Manager, GraphView, Firebase/RevenueCat, legacy 2D physics) can turn every material magenta or break serialized data if done blindly. This skill enforces safe, staged, reversible migrations backed by Unity's official `using-unity` migration skills.

## When to Use

- Upgrading Unity Editor versions (e.g., Unity 2022 LTS → Unity 6 LTS).
- Migrating scenes, materials, and custom shaders from Built-in to URP (`using-unity` → `migrate-birp-to-urp`).
- Migrating GraphView editor tools to Unity Graph Toolkit (`using-unity` → `build-gtk`).
- Migrating monetization/analytics SDKs (`implement-in-app-purchases`, `levelplay-unity-integration`, `instrument-game-telemetry`) or UPM packages (`unity-package-management`).

## Process

1. **Snapshot & Baseline First:**
   - Create a dedicated migration branch (`git checkout -b chore/migrate-urp` or `chore/upgrade-unity-6`) with a clean working tree.
   - Record passing EditMode/PlayMode UTF tests and baseline Play Mode screenshots (`unity-pipeline`).
2. **Load the Official `using-unity` Migration Guide:**
   - BiRP → URP → `migrate-birp-to-urp` (+ `urp-postprocessing` + `validate-urp-render-graph-renderer-feature`)
   - Package upgrades → `unity-package-management` + `unity-cli` (`editors-install`)
   - GraphView → GTK → `build-gtk`
   - Billing/Ads/Telemetry migrations → `implement-in-app-purchases`, `levelplay-unity-integration`, `instrument-game-telemetry`
3. **Migrate Incrementally & Preserve Serialized Data:**
   - Use `[FormerlySerializedAs]` for any renamed serialized C# fields.
   - Convert shaders/materials scene-by-scene and verify zero magenta shaders in Play Mode.
   - Update deprecated Unity 6 APIs (`FindFirstObjectByType`, `linearVelocity`, URP Render Graph).
4. **Verify Before Merging:** Re-run full EditMode/PlayMode UTF tests, Project Auditor (`project-auditor-fixes`), and compare before/after Play Mode screenshots.

## Common Rationalizations

- *"Let's upgrade Unity, switch to URP, and refactor the player controller all in one PR."* → Mixing engine upgrades with feature refactors makes regressions impossible to bisect. Isolate migrations in dedicated branches.

## Red Flags

- Upgrading a Unity project directly on `main` without a clean Git checkpoint.
- Merging a URP migration without inspecting every scene in Play Mode for magenta materials or broken post-processing.

## Verification

- Zero compiler errors/deprecation warnings, zero magenta shaders, all UTF tests green, and before/after Play Mode screenshots verified.
