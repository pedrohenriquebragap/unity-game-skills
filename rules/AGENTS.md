# Unity Game Engineering Rules (Antigravity + Official Unity Plugin)

When working on any Unity game, prototype, shader, UI, multiplayer, or LiveOps task in Antigravity:

1. **Dual-Layer Skill Discipline:**
   - Follow the engineering lifecycle (`DEFINE -> PLAN -> BUILD -> VERIFY -> REVIEW -> SHIP`) using `unity-game-skills`.
   - **Always consult the official Unity plugin (`using-unity`)** before writing Unity C#, URP/Shader Graph, UI Toolkit/uGUI, 2D/3D Physics, Audio, Localization, Netcode, UGS, IAP, LevelPlay, or CLI/Pipeline automation — never rely on stale training data when an official `using-unity` reference exists.
2. **Play Mode & Compile Proof Mandatory:** Never declare a gameplay feature or bug fix done just because C# edits were saved. Verify compilation, run EditMode/PlayMode Unity Test Framework tests, and inspect live Play Mode behavior/screenshots via `unity-pipeline` or `unity-cli`.
3. **Zero Hot-Path GC & Clean Architecture:** Keep `Update()`/`FixedUpdate()` free of per-frame heap allocations (`new`, LINQ, `GetComponent`, string concat, `Camera.main` in legacy setups). Organize code with Assembly Definitions (`.asmdef`), decoupled events/ScriptableObjects, and clean `.meta` file hygiene.
4. **Token-Efficient Session Context:** Maintain `GEMINI.md` and a compact `GAME_CONTEXT.md` (~60–120 lines) so fresh Antigravity chats resume cleanly without re-reading every C# script.
5. **Single-Writer Unity Editor Rule:** In Antigravity multi-agent workflows (`invoke_subagent`), never let two subagents mutate the live Unity Editor or run `unity-cli`/`unity-pipeline` writes concurrently. Parallelize read-only audits (`unity-code-reviewer`, `unity-security-liveops-auditor`, `unity-gameplay-qa-engineer`) or non-overlapping C# file authoring, then compile and verify sequentially.
