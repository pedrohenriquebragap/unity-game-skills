---
name: game-release-and-store-launch
description: Prepares Unity games for playtest, beta, or store launch via Antigravity's parallel multi-persona /ship QA gate (unity-code-reviewer, unity-security-liveops-auditor, unity-gameplay-qa-engineer), Project Auditor sign-off, clean unity-cli release builds, and rollback/kill-switch planning. Use before releasing any Unity build.
---

# Game Release & Store Launch

## Overview

Shipping a Unity game to Steam, App Store, Google Play, Quest, or WebGL requires coordinated technical, security, performance, UX, and store-compliance sign-off. This skill orchestrates Antigravity's parallel `/ship` quality gate and ensures every launch has a concrete rollback and hotfix plan.

## When to Use

- Cutting a public demo, playtest, beta, or production store release.
- Running `/ship` to synthesize a GO/NO-GO launch decision.

## Process

1. **Run the Antigravity Parallel Fan-Out Gate (`/ship`):**
   - Spawn `unity-code-reviewer`, `unity-security-liveops-auditor`, and `unity-gameplay-qa-engineer` concurrently via `invoke_subagent` (read-only analysis per `references/antigravity-orchestration-patterns.md`).
   - Run specialist checks as needed: `unity-performance-auditor` (`/perf`), `unity-game-feel-ux-auditor`, and `unity-accessibility-auditor` (`/a11y`).
2. **Verify Final Production Gates (Sequentially via `unity-cli` / `unity-pipeline`):**
   - Zero compiler errors/warnings; EditMode + PlayMode UTF suites 100% green.
   - Project Auditor (`project-auditor-fixes`) clean of Critical issues.
   - Target FPS, `0 B/frame` hot-path GC, memory, and build-size budgets met (`GAME_STANDARDS.md`).
   - Debug/cheat menus stripped (`#if DEVELOPMENT_BUILD`), IL2CPP + stripping enabled, debug symbols archived.
   - Store & LiveOps readiness: IAP receipt validation (`implement-in-app-purchases`), LevelPlay privacy (`levelplay-unity-integration`), Insights telemetry (`instrument-game-telemetry`), Remote Config kill-switches (`build-live-game`).
3. **Prepare Rollback & Hotfix Plan:**
   - Tag the release in Git (`vX.Y.Z`), record previous stable build/store track, define crash-rate/retention rollback triggers, and verify Remote Config feature flags / kill-switches work.
4. **Emit Final `GO / NO-GO` Decision:** Any unresolved Critical finding defaults to `NO-GO` unless explicitly accepted by the user.

## Common Rationalizations

- *"We can push a day-one patch if something breaks in the store build."* → Store review queues (Apple/Google/Console) can take days while 1-star crash reviews accumulate permanently. Always gate before submission.

## Red Flags

- Shipping a build that was only tested in the Unity Editor and never launched as a compiled Release player on target hardware.
- Shipping with `Development Build` checked or cheat hotkeys enabled.
- Launching without a rollback/kill-switch plan or archived debug symbols.

## Verification

- `/ship` produces an explicit `GO` decision with all three parallel persona reports merged and zero unresolved Critical blockers.
- Release player built cleanly via `unity-cli`, smoke-tested on target platform, tagged in Git, and `GAME_CONTEXT.md` updated.
