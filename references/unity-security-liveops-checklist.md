# Unity Security, Anti-Cheat & LiveOps Checklist

Cross-reference official `using-unity` skills: `build-live-game`, `build-multiplayer-game`, `implement-in-app-purchases`, `levelplay-unity-integration`, `setup-vivox-voice-chat`.

## 1. Server Authority & Anti-Cheat
- [ ] Never trust client-reported currency amounts, inventory grants, damage calculations, cooldowns, or leaderboard scores — validate on Dedicated Server or UGS Cloud Code (`build-live-game`).
- [ ] Every Netcode `ServerRpc` validates sender ownership (`OwnerClientId`), rate limits, and value bounds (`build-multiplayer-game`).
- [ ] Local save files (for offline/single-player) handle corruption gracefully and never expose exploitable shared-economy authority.

## 2. Monetization & Privacy Compliance
- [ ] In-App Purchases perform server-side receipt validation and idempotent fulfillment so network retries never double-grant items (`implement-in-app-purchases`).
- [ ] LevelPlay ads and Unity Insights telemetry gate initialization behind GDPR / CCPA / iOS ATT / COPPA consent where required (`levelplay-unity-integration`, `instrument-game-telemetry`).
- [ ] Vivox voice/text chat enforces authentication tokens, mute/block controls, and moderation policies (`setup-vivox-voice-chat`).

## 3. Secrets & Build Hygiene
- [ ] Zero private API keys, UGS admin tokens, or signing passwords committed in C# scripts, `Resources/`, `StreamingAssets/`, or Git history.
- [ ] Debug consoles, god-mode cheats, and QA teleports wrapped in `#if UNITY_EDITOR || DEVELOPMENT_BUILD` and stripped from Release builds.
- [ ] IL2CPP + Managed Code Stripping enabled for production builds.
