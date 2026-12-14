# Game Accessibility & Localization Checklist (GAG / XAG)

Cross-reference official `using-unity` skills: `create-ui`, `optimize-text-mesh-pro`, `localize-unity-project`, `route-audio-to-mixer-groups`, `create-xr`.

## 1. Visual & Readability
- [ ] Text contrast ratio `>= 4.5:1` (`>= 3:1` for large text/icons) against HUD backgrounds (use subtle dark scrims over bright 3D scenes).
- [ ] Scalable UI / TextMeshPro font sizes readable on target screen distance (handheld, desktop, 10-foot TV).
- [ ] Colorblind safety: never convey critical state (ally/enemy, health/poison, puzzle color) by hue alone — pair with distinct icons, shapes, or patterns.
- [ ] Toggleable screen shake, flash intensity, and motion blur.

## 2. Audio & Subtitles
- [ ] Independent Audio Mixer volume sliders for Master, Music, SFX, Voice, and UI (`route-audio-to-mixer-groups`).
- [ ] Subtitles / closed captions with speaker labels and legible background box; visual indicators for critical off-screen gameplay audio cues.

## 3. Motor & Input
- [ ] Full keyboard & gamepad remapping via Unity Input System.
- [ ] Toggle alternatives for sustained hold or rapid button-mash mechanics.
- [ ] Full keyboard/controller navigation on every menu (clear focus highlight, zero mouse-only traps).

## 4. Localization & XR Comfort
- [ ] Zero hardcoded player-facing strings — all routed through Unity Localization String/Asset Tables (`localize-unity-project`).
- [ ] UI layouts handle `+35–40%` text expansion (German, Portuguese, Russian) and CJK font fallbacks (`optimize-text-mesh-pro`).
- [ ] XR titles provide snap-turn, tunneling vignette, seated/standing height calibration, and stable target frame rate (`create-xr`).
