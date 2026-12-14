---
name: game-accessibility-and-localization
description: Audits and remediates Unity games for Game Accessibility Guidelines (GAG/XAG), UI contrast, scalable TextMeshPro, input remapping, subtitles, Audio Mixer sliders, localization, and XR comfort — paired with Unity's official localize-unity-project, optimize-text-mesh-pro, create-ui, route-audio-to-mixer-groups, and create-xr skills. Use when building inclusive UI or preparing global releases.
---

# Game Accessibility & Localization

## Overview

Accessible, properly localized games reach vastly more players and pass console/store certification smoothly. This skill pairs `references/game-accessibility-checklist.md` with Unity Technologies' official `using-unity` UI, TMP, Audio, Localization, and XR skills.

## When to Use

- Designing menus, HUDs, subtitles, or input bindings.
- Adding multi-language support (including CJK fonts and +40% text expansion languages).
- Running `/a11y` or preparing a game for PC, Console, Mobile, or XR launch.

## Process

1. **Audit Against `references/game-accessibility-checklist.md`:**
   - **Visual:** `4.5:1` UI text contrast, scalable TMP/UI Toolkit text (`optimize-text-mesh-pro`, `create-ui`), colorblind-safe iconography (never color alone), toggleable screen shake/flashes.
   - **Audio:** Independent Master/Music/SFX/Voice/UI Audio Mixer sliders (`route-audio-to-mixer-groups`), subtitles with speaker labels, visual cues for critical audio events.
   - **Motor & Input:** Remappable Unity Input System bindings, toggle alternatives for hold/mash actions, full keyboard/gamepad menu focus navigation.
   - **Localization:** Route all player-facing text/assets through Unity Localization String & Asset Tables (`localize-unity-project`), test pseudo-localization (`+40%` width) and CJK fallbacks.
   - **XR Comfort (when applicable):** Snap-turn, vignette, seated/standing calibration (`create-xr`).
2. **Remediate & Verify in Play Mode:** Test keyboard-only/gamepad-only menu traversal and live locale switching in Play Mode (`unity-pipeline`), capturing screenshots to confirm zero clipped/overflowing text.

## Common Rationalizations

- *"We'll add localization and controller navigation after launch."* → Hardcoding strings across 80 scripts and building mouse-only UI makes retrofitting localization and gamepad support 5x slower than wiring it cleanly upfront.

## Red Flags

- Hardcoded English UI strings in C# or prefabs on a localized project.
- Red/green-only gameplay indicators with no icon or shape difference.
- Menus that cannot be navigated or paused without a mouse.

## Verification

- `unity-accessibility-auditor` reports zero Critical accessibility blockers.
- Play Mode verification confirms controller/keyboard navigation, contrast, mixer sliders, and live locale switching.
