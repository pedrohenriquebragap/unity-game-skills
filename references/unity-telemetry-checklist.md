# Unity Telemetry, Profiling & Diagnostics Checklist

Cross-reference official `using-unity` skills: `instrument-game-telemetry`, `project-auditor-fixes`, `unity-pipeline`.

## 1. Gameplay & LiveOps Telemetry (`instrument-game-telemetry`)
- [ ] Core funnel events instrumented via Unity Insights Events: `session_start`, `tutorial_step`, `level_start`, `level_complete`, `level_fail`, `economy_sink`, `economy_source`.
- [ ] Event schemas documented with consistent parameter names and units (no PII logged).
- [ ] Telemetry respects player privacy consent (GDPR/CCPA/ATT) before dispatching.

## 2. Runtime Performance Diagnostics
- [ ] Hot gameplay loops wrapped in `Unity.Profiling.ProfilerMarker` for clear Unity Profiler & ProfilerRecorder visibility.
- [ ] Dev/QA overlay (stripped from Release builds) displays FPS, frame time (`ms`), GC alloc/frame, and active draw calls/memory.
- [ ] Automated Project Auditor report (`project-auditor-fixes`) archived per milestone to catch regressions in assets, shaders, or code.

## 3. Crash & Build Diagnostics
- [ ] Unhandled exceptions and critical gameplay state transitions logged cleanly (without per-frame `Debug.Log` spam).
- [ ] Debug symbols (`PDB` / `dSYM` / `IL2CPP symbols`) archived per release build tag for crash stack-trace symbolication.
- [ ] Build size breakdown (`BuildReport`) logged per platform release.
