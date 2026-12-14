---
name: unity-docs-and-plugin-grounded-dev
description: Grounds every Unity C# API call, UPM package choice, URP Render Graph pass, shader, and UGS/Netcode integration in Unity Technologies' official using-unity plugin and version-matched Unity scripting docs instead of training memory. Use whenever implementing any Unity subsystem or unfamiliar API.
---

# Unity Docs & Official Plugin-Grounded Development

## Overview

Unity APIs change substantially across LTS versions (e.g., `FindFirstObjectByType` replacing `FindObjectOfType`, `Rigidbody.linearVelocity` replacing `velocity`, Unity 6 URP Render Graph replacing legacy `Execute`, Input System vs. legacy `Input`, `Awaitable`, UGS v3+). This skill grounds every implementation in **Unity's official `using-unity` plugin** and version-matched documentation.

## When to Use

- Before implementing any Unity subsystem covered by the 35 official `using-unity` skills (`references/official-unity-plugin-bridge.md`).
- When targeting Unity 6+ APIs (URP Render Graph, `Awaitable`, `Rigidbody.linearVelocity`, Graph Toolkit GTK 6.6+, 2D Physics Core).
- When installing or upgrading UPM packages (`unity-package-management`).

## Process

1. **Check the Project's Exact Unity Version:** Read `ProjectSettings/ProjectVersion.txt` and `Packages/manifest.json` first.
2. **Load the Official `using-unity` Skill:** Consult `references/official-unity-plugin-bridge.md` and read the exact `<name>.md` reference inside the official Unity plugin before writing code.
3. **Verify Version-Specific Scripting APIs:** When an API isn't covered by `using-unity`, use `unity-cli` (`docs-workflow` — Scripting API & Manual lookup for the project's exact Unity version) or Context7 documentation tools — never guess method signatures or package versions.
4. **Reject Deprecated Patterns:** Prefer `FindFirstObjectByType`, `linearVelocity`, `UnityEngine.Pool.ObjectPool<T>`, `InputSystem`, `URP Render Graph`, and `UI Toolkit` / modern `uGUI` per project target.

## Common Rationalizations

- *"I've used Unity for years, I know how `ScriptableRendererFeature` works."* → Unity 6 URP Render Graph completely changed pass wiring; always verify against `using-unity` → `validate-urp-render-graph-renderer-feature`.

## Red Flags

- Writing UGS, Netcode, IAP, LevelPlay, Vivox, or URP Render Graph code without reading the official `using-unity` reference first.
- Guessing UPM package IDs or version strings instead of checking `unity-package-management`.

## Verification

- Exact Unity version from `ProjectVersion.txt` verified.
- Relevant official `using-unity` reference read and followed; zero deprecated API compiler warnings.
