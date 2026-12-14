# unity-game-skills

Production-grade **Unity game development** skills, specialist Antigravity personas, and slash commands — inspired by [`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills), designed **100% natively for Google Antigravity**, and seamlessly integrated with **Unity Technologies' official `unity` plugin (`/using-unity`)**.

---

## Why Pair `unity-game-skills` with the Official Unity Plugin?

Unity's official plugin (`using-unity`) provides **35 authoritative subsystem guides** (`unity-cli`, `unity-pipeline`, `project-auditor-fixes`, `create-ui`, `build-multiplayer-game`, `build-live-game`, `urp-postprocessing`, `optimize-audio`, `optimize-text-mesh-pro`, `implement-in-app-purchases`, `levelplay-unity-integration`, `craft-game-floors`, etc.).

`unity-game-skills` adds the **complete senior game-engineering lifecycle, Antigravity multi-agent orchestration, and quality gates** on top — without duplicating a single Unity API doc:

| Official `unity` Plugin (`using-unity`) | `unity-game-skills` (This Plugin) |
|---|---|
| *What* Unity APIs, packages, shaders, UGS & CLI flags to use | *How* to spec, plan, slice, test, review, optimize, and ship a game |
| 35 deep subsystem technical references | 27 lifecycle skills (`DEFINE → PLAN → BUILD → VERIFY → REVIEW → SHIP`) |
| Single router skill (`/using-unity`) | 6 specialist Antigravity subagent personas (`agents/*.md`) |
| — | 10 workflow slash commands (`commands/*.toml`) + parallel `/ship` fan-out |
| — | Token-efficient 5-level Context Engineering (`GEMINI.md` + `GAME_CONTEXT.md`) |

---

## Architecture (Antigravity-Native)

| Layer | Location | Role |
|---|---|---|
| **Always-On Rule** | `rules/AGENTS.md` | Enforces lifecycle discipline, `using-unity` delegation, Play Mode proof, and `.meta` hygiene whenever the plugin is enabled |
| **Skills** | `skills/<name>/SKILL.md` | 27 actionable Unity game-dev workflows with anti-rationalization guards, red flags, and verification |
| **Personas** | `agents/<role>.md` | 6 Antigravity subagents (`invoke_subagent`) for parallel code, performance, QA, LiveOps security, UX/game-feel, and accessibility audits |
| **Slash Commands** | `commands/<cmd>.toml` | 10 orchestrators (`/gdd`, `/plan`, `/build`, `/test`, `/review`, `/simplify`, `/standards`, `/a11y`, `/perf`, `/ship`) |
| **Shared References** | `references/*.md` | 8 reusable checklists including the complete `using-unity` bridge table and Antigravity orchestration guide |

---

## Full Game Development Lifecycle

```
DEFINE  →  PLAN  →  BUILD  →  VERIFY  →  REVIEW  →  SHIP
```

1. **Meta:** `using-unity-game-skills` (routes between lifecycle skills and all 35 official `using-unity` skills)
2. **Define:** `game-concept-interview`, `gameplay-loop-refine`, `game-spec-driven-design`
3. **Plan & Standards:** `milestone-and-slice-planning`, `game-standards-and-constraints`
4. **Build:** `incremental-vertical-slicing`, `unity-tdd-and-playmode-testing`, `unity-context-engineering`, `unity-docs-and-plugin-grounded-dev`, `adversarial-game-design-review`, `unity-ui-and-game-feel`, `unity-csharp-and-architecture`
5. **Verify:** `playmode-and-pipeline-verification`, `unity-debugging-and-error-recovery`
6. **Review & Optimize:** `unity-code-and-scene-review`, `unity-script-and-prefab-simplification`, `unity-security-and-liveops-hardening`, `unity-performance-and-frame-budget`, `game-accessibility-and-localization`, `game-ux-and-polish-auditing`
7. **Ship:** `unity-git-lfs-and-versioning`, `unity-ci-cd-and-build-automation`, `unity-upgrade-and-pipeline-migration`, `game-documentation-and-adrs`, `unity-telemetry-and-diagnostics`, `game-release-and-store-launch`

---

## Specialist Antigravity Personas (`agents/`)

| Persona | Focus | Official `using-unity` Integration |
|---|---|---|
| `unity-code-reviewer` | 5-axis C#, SOLID/SO architecture, GC allocs, scene/prefab hygiene | `project-auditor-fixes`, `unity-cli` |
| `unity-performance-auditor` | Frame budget (60/120 FPS), GC, SRP Batcher, URP Render Graph, memory | `project-auditor-fixes`, `optimize-audio`, `optimize-text-mesh-pro`, `manage-sprite-atlas`, `optimize-web`, `validate-urp-render-graph-renderer-feature` |
| `unity-gameplay-qa-engineer` | EditMode/PlayMode UTF tests, physics/NavMesh edge cases, visual proof | `unity-pipeline`, `unity-cli`, `fix-3d-physics-collisions`, `create-2d-physics` |
| `unity-security-liveops-auditor` | Server authority, anti-cheat, UGS Cloud Code, IAP receipts, Netcode safety | `build-live-game`, `build-multiplayer-game`, `implement-in-app-purchases`, `levelplay-unity-integration` |
| `unity-game-feel-ux-auditor` | Core loop, juice, UI Toolkit/uGUI, responsiveness, visual polish | `craft-game-floors`, `create-ui`, `urp-postprocessing`, `route-audio-to-mixer-groups` |
| `unity-accessibility-auditor` | XAG/GAG accessibility, contrast, TMP scaling, remapping, localization, XR comfort | `localize-unity-project`, `optimize-text-mesh-pro`, `create-ui`, `create-xr` |

---

## Quick Start in Antigravity

1. Enable **Unity** (official plugin by Unity Technologies) in Antigravity Customizations (`customization://unity`).
2. Install this repo under `~/.gemini/config/plugins/unity-game-skills` and enable it (`customization://unity-game-skills`).
3. Open your Unity project workspace and start with `/gdd` → `/standards` → `/plan` → `/build`.
4. Before cutting a release build, run `/ship` for parallel multi-persona QA and a GO/NO-GO decision.

## License

MIT — see [LICENSE](LICENSE).
