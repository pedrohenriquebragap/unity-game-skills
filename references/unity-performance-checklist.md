# Unity Performance & Frame-Budget Checklist

Target frame budgets: **30 FPS = 33.3 ms**, **60 FPS = 16.6 ms**, **90 FPS (XR) = 11.1 ms**, **120 FPS = 8.3 ms**.

## 1. CPU & GC Allocations
- [ ] **0 B/frame** GC allocation in steady-state gameplay (`Update`/`FixedUpdate`/`LateUpdate`).
- [ ] Zero LINQ, `foreach` boxing, closure allocations, string concatenation, `GetComponent`, or `FindFirstObjectByType` inside per-frame loops.
- [ ] High-frequency spawns (projectiles, VFX, enemies, audio) use `UnityEngine.Pool.ObjectPool<T>`.
- [ ] Physics queries use `NonAlloc` APIs (`Physics.RaycastNonAlloc`, `OverlapSphereNonAlloc`) with cached `LayerMask` and `Shader.PropertyToID`.
- [ ] Heavy loops instrumented with `Unity.Profiling.ProfilerMarker` and evaluated for Burst/Jobs where needed.

## 2. Rendering & GPU (URP / 2D / XR)
- [ ] **SRP Batcher** active; avoid `MaterialPropertyBlock` on SRP-batched meshes unless required (it breaks SRP Batcher).
- [ ] Custom Unity 6 URP Render Graph features audited via `using-unity` → `validate-urp-render-graph-renderer-feature`.
- [ ] Shadow distance, cascade count, and transparent overdraw tuned to target platform.
- [ ] Static geometry uses Static Batching / GPU Instancing / Occlusion Culling / LOD Groups.
- [ ] 2D games pack sprites into Atlases (`using-unity` → `manage-sprite-atlas`).

## 3. UI (UI Toolkit / uGUI / TMP)
- [ ] uGUI separates **static** and **dynamic** elements into distinct Canvases so moving HUD bars don't dirty static panels.
- [ ] `Raycast Target` disabled on all non-interactive images and text.
- [ ] TextMeshPro font atlases, fallbacks, and SDF settings optimized (`using-unity` → `optimize-text-mesh-pro`).

## 4. Audio, Memory & Build Size
- [ ] Audio clip Load Types, codecs, sample rates, and mono 3D settings tuned (`using-unity` → `optimize-audio`).
- [ ] Textures compressed (ASTC mobile, BC7 desktop), mipmaps enabled for 3D, `Read/Write Enabled` off unless mutated by CPU.
- [ ] Addressables handles properly released (`Addressables.Release`) on scene unload.
- [ ] Project Auditor scan clean (`using-unity` → `project-auditor-fixes`); WebGL/WebGPU audited via `optimize-web`.
