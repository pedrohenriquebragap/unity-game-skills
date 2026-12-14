# Unity Testing & Verification Patterns (UTF + `unity-pipeline`)

## 1. EditMode vs. PlayMode Split

- **EditMode Tests (`Tests/EditMode/`):** Run in milliseconds without loading a scene. Test pure C# gameplay rules, damage/economy math, state machines, inventory logic, ScriptableObject data validation, and save serialization.
- **PlayMode Tests (`Tests/PlayMode/`):** Run inside Unity's runtime loop (`[UnityTest]` yielding `null` or `WaitForFixedUpdate`). Test physics collisions/triggers, NavMesh pathing, UI button wiring, scene transitions, coroutines, and object pooling.

## 2. Assembly Definition (`.asmdef`) Test Setup

- Place pure C# domain logic in a runtime assembly (e.g., `Game.Domain.asmdef`) with minimal `UnityEngine` coupling.
- Create `Game.Tests.EditMode.asmdef` (`includePlatforms: ["Editor"]`, `overrideReferences: true`, `precompiledReferences: ["nunit.framework.dll"]`, `optionalUnityReferences: ["TestAssemblies"]`).
- Create `Game.Tests.PlayMode.asmdef` referencing `Game.Runtime.asmdef`.

## 3. Live Runtime Verification Loop (`using-unity` → `unity-pipeline` / `unity-cli`)

Never stop at green EditMode tests for visual or scene-driven features:
1. Trigger compilation and verify zero console errors/warnings via `unity-pipeline` or `unity-cli`.
2. Run EditMode & PlayMode UTF suites.
3. Enter Play Mode via `unity-pipeline`, exercise the gameplay flow, capture screenshots, and verify zero runtime exceptions.

## 4. The Prove-It Pattern for Gameplay Bugs

1. Write a failing EditMode or PlayMode test reproducing the exact bug (e.g., player clipping through a thin wall at high speed, or `OnTriggerEnter` failing to fire).
2. Diagnose root cause (consult `fix-3d-physics-collisions` or `create-2d-physics` in `using-unity` when physics-related).
3. Apply the minimal fix and prove the test turns green + verify in Play Mode.
