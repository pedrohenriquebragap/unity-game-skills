# Official Unity Plugin (`using-unity`) Integration Bridge

`unity-game-skills` is designed to work **hand-in-hand** with Unity Technologies' official Antigravity plugin (`customization://unity`, which exposes `/using-unity` and 35 curated official Unity skills).

**Golden Rule:** Never guess Unity APIs, UPM package IDs, URP Render Graph passes, UGS CLI flags, or Play Mode automation commands from training memory when an official `using-unity` skill covers the topic. Always load `/using-unity` and read the exact referenced `<name>.md` guide first.

## Complete 35-Skill Routing Table

| Domain | Official `using-unity` Skill | When to Delegate |
|---|---|---|
| **Project Bootstrap & Core Loop** | `new-unity-project` | Starting a new Unity project, choosing templates/platforms/packages |
| | `craft-game-floors` | Making a prototype genuinely playable: core loop, art, juice, sound, menus, saves |
| **CLI, Pipeline & Editor Tools** | `unity-cli` | Installing/managing Editors, licenses, builds, tests, C# eval, scripting API/manual lookup |
| | `unity-pipeline` | Driving a running Unity Editor/Player (`com.unity.pipeline`): compile, UTF tests, method-reload, Play Mode, screenshots |
| | `unity-package-management` | Adding, removing, upgrading, or choosing UPM packages outside the Editor |
| | `generate-editor-search-query` | Finding/filtering assets, GameObjects, components, or references in Editor Search |
| | `project-auditor-fixes` | Running Project Auditor scans and fixing code/asset/settings issues in batches |
| | `build-gtk` | Unity Graph Toolkit (GTK 6.6+), state machines (6.7+), GraphView migrations |
| **2D Systems** | `configure-2d-pixel-perfect` | PixelPerfectCamera in URP/Built-in for crisp pixel-art games |
| | `create-2d-physics` | 2D Physics Core and legacy Rigidbody 2D setup & fixes |
| | `create-tile-palette-or-rule-tiles` | 2D Tile Palettes and neighbor-aware Rule Tiles |
| | `manage-sprite-atlas` | Master/variant SpriteAtlas prebuild pipelines and platform overrides |
| | `sprite-editor` | Programmatic sprite slicing, pivots, borders, outlines via C# Editor scripts |
| | `sprite-segment-3x3grid` | 3x3 sprite grid segmentation and color-distribution analysis |
| **3D Physics, AI & CAD** | `fix-3d-physics-collisions` | 3D PhysX collisions, triggers, raycasts, and MeshCollider debugging |
| | `initialize-ai-navigation` | NavMesh surfaces, agents, obstacles, patrol routes, and off-mesh links |
| | `import-and-optimize-cad-models` | Asset Transformer Toolkit (Pixyz) CAD/point-cloud import, RuleSets, LODs |
| | `transform-cli` | Headless Pixyz Transform CLI conversion, optimization, and export |
| **Rendering, Shaders & XR** | `migrate-birp-to-urp` | Migrating projects, scenes, materials, and shaders from Built-in to URP |
| | `urp-postprocessing` | URP Volume framework, bloom, tonemapping, depth of field |
| | `validate-urp-render-graph-renderer-feature` | Reviewing Unity 6 URP Render Graph `ScriptableRendererFeature` passes |
| | `shader-graph-create-custom-node` | Generating custom Shader Graph nodes from HLSL via reflection |
| | `create-xr` | XR, OpenXR, Quest graphics, and XR Rig configuration |
| **UI, Text, Audio & L10n** | `create-ui` | UI Toolkit, uGUI, or IMGUI menus, HUDs, and Editor windows |
| | `optimize-text-mesh-pro` | TMP SDF font assets, CJK fallbacks, memory, and rendering optimization |
| | `localize-unity-project` | Unity Localization locales, String/Asset Tables, and CJK fonts |
| | `optimize-audio` | Audio memory, CPU cost, Load Types, sample rates, codecs, mono 3D audio |
| | `route-audio-to-mixer-groups` | Classifying and routing Audio Sources to Audio Mixer Groups |
| **Multiplayer, LiveOps & Monetization** | `build-multiplayer-game` | Online multiplayer, Netcode, matchmaking, sessions, desync fixes |
| | `setup-vivox-voice-chat` | Vivox voice/text chat, proximity voice, mute controls |
| | `build-live-game` | UGS: Player Auth, Cloud Code, Cloud Save, Remote Config, Achievements, Battle Pass, Leaderboards |
| | `implement-in-app-purchases` | Unity IAP, subscriptions, receipt validation, Stripe/Coda D2C |
| | `levelplay-unity-integration` | LevelPlay ad mediation (rewarded, interstitial, banner), privacy, Android/iOS ad builds |
| | `instrument-game-telemetry` | Unity Insights Events for retention, difficulty, and economy telemetry |
| **Web Optimization** | `optimize-web` | WebGL and WebGPU build size, load speed, memory, and browser smoothness |

## Enabling Both Plugins in Antigravity

If the official Unity plugin is currently disabled, prompt the user with its clickable Antigravity link: `[Unity](customization://unity)` so they can enable it live with one click alongside `[Unity Game Skills](customization://unity-game-skills)`.
