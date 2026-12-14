---
name: unity-ci-cd-and-build-automation
description: Automates Unity headless builds, EditMode/PlayMode UTF test execution, Project Auditor gates, and multi-platform packaging using Unity's official unity-cli (build-automation-config-as-code, build-run-test, cloud-automation) and unity-pipeline skills. Use when setting up CI/CD or scripted release builds.
---

# Unity CI/CD & Build Automation

## Overview

Manual "File → Build Settings → Build" clicks lead to forgotten scripting defines, shipped debug menus, and broken Android/iOS/WebGL builds. This skill sets up deterministic, config-as-code Unity build and test pipelines powered by Unity Technologies' official **`using-unity` → `unity-cli`** skills.

## When to Use

- Setting up automated EditMode + PlayMode UTF test runs on every PR/push.
- Scripting repeatable Desktop, Mobile (Android/iOS), XR, or WebGL/WebGPU release builds.
- Automating Project Auditor or Unity Cloud Build / CI pipelines.

## Process

1. **Ground in Official `using-unity` CLI References:** Read `using-unity` → `unity-cli` (`build-automation-config-as-code`, `build-run-test`, `cloud-automation`, `auth-license-cloud`, `exit-codes`).
2. **Structure a 4-Stage Automated Pipeline:**
   - **Stage 1 — Compile & Static Gate:** Headless compile check + optional Project Auditor scan (`project-auditor-fixes`). Fail fast on compiler errors or critical audit regressions.
   - **Stage 2 — Automated Tests:** Run EditMode and PlayMode Unity Test Framework suites via `unity-cli`, exporting JUnit/NUnit XML results.
   - **Stage 3 — Deterministic Platform Builds:** Build target platforms with explicit build profiles/config-as-code, ensuring `#if DEVELOPMENT_BUILD` is stripped for Release tracks and debug symbols (`PDB`/`dSYM`/IL2CPP) are archived.
   - **Stage 4 — Smoke Verification:** Verify build artifacts exist, stay within `GAME_STANDARDS.md` size budgets, and pass basic launch/Play Mode smoke tests.
3. **Protect Secrets & Licenses:** Inject Unity license/activation tokens and store signing keys strictly via CI secrets — never commit keystores or license files to Git.

## Common Rationalizations

- *"It's faster to click Build in the Unity Editor."* → One manual click with `Development Build` left checked or the wrong Addressables profile breaks a store release. Script it once.

## Red Flags

- CI pipelines that build a player without running EditMode/PlayMode tests first.
- Hardcoded Android keystore passwords or Unity license credentials in build scripts.

## Verification

- Automated build + UTF test command runs reproducibly from CLI (`unity-cli`) with deterministic exit codes.
- Release build strips dev/cheat flags and logs `BuildReport` size.
