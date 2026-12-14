---
name: unity-security-and-liveops-hardening
description: Hardens Unity games against cheating, client-authority exploits, IAP receipt tampering, Netcode RPC abuse, privacy violations, and leaked credentials — integrated directly with Unity's official build-live-game, build-multiplayer-game, implement-in-app-purchases, levelplay-unity-integration, and setup-vivox-voice-chat skills. Use whenever building connected, multiplayer, or monetized Unity features.
---

# Unity Security & LiveOps Hardening

## Overview

In connected and monetized games, **the client is always untrusted** — players can inspect IL2CPP/Mono binaries, tamper with local saves, and forge network packets. This skill hardens Unity LiveOps, multiplayer, IAP, ads, and builds using `references/unity-security-liveops-checklist.md` and Unity's official `using-unity` backend skills.

## When to Use

- Implementing online multiplayer (`using-unity` → `build-multiplayer-game`) or voice chat (`setup-vivox-voice-chat`).
- Implementing UGS authentication, Cloud Code, Cloud Save, economy, leaderboards, or battle passes (`build-live-game`).
- Integrating real-money purchases (`implement-in-app-purchases`) or ads (`levelplay-unity-integration`).
- Auditing a Release build before store submission.

## Process

1. **Load Official `using-unity` Security & Backend Guides:** Read the relevant `SECURITY.md` and skill guide inside `using-unity` (`build-live-game`, `build-multiplayer-game`, `implement-in-app-purchases`, `levelplay-unity-integration`).
2. **Enforce Server Authority:**
   - Move economy grants, reward rolls, leaderboard validation, and battle-pass unlocks into **UGS Cloud Code** or a Dedicated Game Server.
   - Validate every Netcode `ServerRpc` for sender ownership, rate limits, and physical/economy bounds.
3. **Harden Monetization & Privacy:**
   - Validate IAP receipts server-side with idempotent transaction keys to prevent double-grants.
   - Gate LevelPlay ads and Unity Insights telemetry behind GDPR/CCPA/ATT/COPPA consent flows.
4. **Harden Builds & Secrets:**
   - Scan scripts, `Resources/`, and `StreamingAssets/` for hardcoded secrets/API keys.
   - Wrap all debug menus, cheat hotkeys, and QA overrides in `#if UNITY_EDITOR || DEVELOPMENT_BUILD`.
   - Enable IL2CPP + Managed Code Stripping for production targets.

## Common Rationalizations

- *"We're an indie game, nobody will bother cheating our leaderboard or IAP."* → Automated memory editors and fake-receipt tools target every mobile and Steam release on day one.

## Red Flags

- Client C# code directly crediting virtual currency or submitting unvalidated scores.
- Debug cheat menus left active in Release builds.
- Hardcoded private keys or UGS admin tokens in the Unity repo.

## Verification

- Every item in `references/unity-security-liveops-checklist.md` audited and passing.
- `unity-security-liveops-auditor` reports zero Critical/High blockers.
