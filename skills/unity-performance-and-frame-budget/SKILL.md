---
name: unity-performance-and-frame-budget
description: Optimizes Unity CPU frame time, GC allocations, GPU draw calls/URP Render Graph, Audio, TextMeshPro, SpriteAtlas, and WebGL/WebGPU builds — directly orchestrating Unity's official project-auditor-fixes, optimize-audio, optimize-text-mesh-pro, manage-sprite-atlas, optimize-web, and validate-urp-render-graph-renderer-feature skills. Use when frame rates drop, GC spikes occur, or preparing for platform certification.
---

# Unity Performance & Frame-Budget Optimization

## Overview

Smooth frame pacing (60/90/120 FPS with zero GC hitches) is fundamental to game feel. This skill enforces **measure-first optimization** (`references/unity-performance-checklist.md`) paired directly with Unity Technologies' official `using-unity` optimization skills.

## When to Use

- Frame rate drops below `GAME_STANDARDS.md` budget or GC spikes cause visible stutter.
- Preparing Mobile, XR, Console, or WebGL/WebGPU builds with strict memory/size limits.
- Running `/perf` or auditing a project with Unity Project Auditor.

## Process

1. **Measure Before Touching Code:**
   - Run **Project Auditor** via `using-unity` → `project-auditor-fixes` to surface static code, asset, and settings hotspots.
   - Profile real CPU/GPU/GC/Memory bottlenecks using Unity Profiler / `ProfilerMarker` / `BuildReport` on target hardware (not only in Editor).
2. **Execute Subsystem Optimizations via Official `using-unity` Skills:**
   - **C# & GC:** Eliminate per-frame `Update()`/`FixedUpdate()` allocations, adopt `ObjectPool<T>` and `NonAlloc` physics, cache `Shader.PropertyToID` / `Animator.StringToHash`.
   - **URP & Shaders:** Ensure SRP Batcher compatibility; audit custom Unity 6 Render Graph features via `validate-urp-render-graph-renderer-feature`.
   - **2D & Sprites:** Pack sprites into master/variant atlases via `manage-sprite-atlas`.
   - **Text & UI:** Optimize TMP SDF atlases and fallbacks via `optimize-text-mesh-pro`; split static vs. dynamic uGUI Canvases; disable unnecessary `Raycast Target`.
   - **Audio:** Optimize clip Load Types, codecs, sample rates, and mono 3D audio via `optimize-audio`.
   - **WebGL / WebGPU:** Shrink downloads, speed startup, and fix browser stutter via `optimize-web`.
   - **3D / CAD:** Generate LODs and optimize heavy meshes via `import-and-optimize-cad-models`.
3. **Benchmark Before & After:** Record frame time (`ms`), GC alloc/frame (`B`), memory (`MB`), and build size before and after each optimization batch.

## Common Rationalizations

- *"It runs at 200 FPS in the Editor on my desktop PC, so mobile/WebGL will be fine."* → Editor performance on a high-end PC hides mobile thermal throttling, overdraw, ASTC texture bloat, and WebGL memory caps.

## Red Flags

- Micro-optimizing cold paths without running Project Auditor or profiling first.
- Using `MaterialPropertyBlock` everywhere in URP and silently breaking the SRP Batcher.

## Verification

- Before/after metrics confirm target FPS, `0 B/frame` hot-path GC, and platform memory/build budgets from `GAME_STANDARDS.md`.
- Project Auditor scan reports zero Critical performance findings.
