# Unity Game Engineering Definition of Done

A gameplay feature, vertical slice, or release candidate is **NOT DONE** until every applicable item below is verified with concrete evidence.

## 1. Compilation & Runtime Cleanliness
- [ ] Zero C# compiler errors and zero new compiler warnings across all `.asmdef` assemblies.
- [ ] Zero runtime exceptions, `NullReferenceException`s, or red console errors when entering and exercising Play Mode.
- [ ] Official `using-unity` subsystem reference consulted and followed for all Unity APIs touched.

## 2. Automated Tests & Play Mode Proof
- [ ] Pure C# gameplay/domain logic covered by passing **EditMode** Unity Test Framework tests.
- [ ] Scene, physics, UI, or lifecycle integration covered by passing **PlayMode** tests.
- [ ] Live runtime behavior verified via `unity-pipeline` or `unity-cli` (including Play Mode screenshot inspection for UI/visual changes).

## 3. Architecture & Performance Hygiene
- [ ] Zero per-frame GC heap allocations in steady-state `Update()` / `FixedUpdate()` / `LateUpdate()` hot paths.
- [ ] Symmetric event subscription/unsubscription (`OnEnable`/`OnDisable`) and proper coroutine/async cancellation (`OnDestroy`).
- [ ] Domain Reload & Scene Reload safe (no stale `static` state leaking across play sessions).
- [ ] Clean `.meta` files committed alongside every added/moved asset; zero `Missing (Mono Script)` references in scenes/prefabs.

## 4. Security, Accessibility & Documentation
- [ ] Multiplayer/LiveOps/IAP features enforce server-side authority and zero hardcoded secrets.
- [ ] UI strings routed through Localization tables (when localization is enabled), legible contrast, and keyboard/gamepad navigable.
- [ ] `GAME_CONTEXT.md` updated at the completed slice boundary so the next Antigravity session resumes cleanly at low token cost.
