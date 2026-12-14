---
name: unity-git-lfs-and-versioning
description: Structures Git, Git LFS, .meta file integrity, UnityYAML Smart Merge, atomic commits, and semantic release tagging for Unity projects — paired with Unity's official unity-cli version-control and worktrees guidance. Use when initializing Git, committing Unity changes, resolving scene/prefab conflicts, or cutting releases.
---

# Unity Git LFS & Versioning Workflow

## Overview

Unity repositories break easily when `.meta` files are omitted, `Library/` is committed, or large `.png`/`.fbx`/`.wav` assets bloat standard Git history. This skill enforces clean Unity version-control hygiene paired with `using-unity` → `unity-cli` (`version-control` & `worktrees`).

## When to Use

- Initializing Git & Git LFS on a new Unity repository.
- Committing C# scripts, scenes, prefabs, and assets atomically.
- Resolving `.unity` / `.prefab` merge conflicts or branching parallel features.
- Tagging playable milestones, betas, and store releases.

## Process

1. **Configure Unity-Safe Git & LFS Upfront (`using-unity` → `unity-cli` `version-control`):**
   - Set **Asset Serialization: Force Text** and **Version Control: Visible Meta Files** in Project Settings.
   - Ignore `Library/`, `Temp/`, `Obj/`, `Build/`, `Builds/`, `Logs/`, `UserSettings/`, `*.csproj`, `*.sln`.
   - Track binary assets via **Git LFS** (`.png`, `.psd`, `.tga`, `.exr`, `.fbx`, `.blend`, `.glb`, `.wav`, `.ogg`, `.mp3`, `.mp4`, `.ttf`, `.otf`).
   - Configure **UnityYAMLMerge** (`SmartMerge`) for `.unity` and `.prefab` merges.
2. **Enforce `.meta` Atomicity on Every Commit:**
   - Never commit a new/moved script, folder, or asset without its matching `.meta` file.
   - Split unrelated refactors, C# logic, and large asset imports into clean atomic commits (`feat(combat): ...`, `fix(physics): ...`, `perf(audio): ...`).
3. **Avoid Scene Merge Hell:** Prefer Prefab Variants and additive scenes so multiple systems don't edit the same monolithic `.unity` scene simultaneously.
4. **Tag Releases Semantically:** Tag every store/beta build (`v0.1.0-vertical-slice`, `v1.0.0`) aligned with Unity's `PlayerSettings.bundleVersion`.

## Common Rationalizations

- *"I moved a folder in Windows Explorer without its `.meta` file, Unity will regenerate it."* → Regenerating `.meta` creates brand-new GUIDs, silently breaking every Prefab and Scene reference across the project!

## Red Flags

- Committing `Library/` or `.csproj` files into Git.
- Untracked `.meta` files left behind in `git status` after a commit.

## Verification

- `git status` clean with every committed asset paired with its `.meta` file.
- `.gitignore` and `.gitattributes` (Git LFS) properly configured.
