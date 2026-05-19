# Bruno Portfolio Builder Implementation Playbook

Use this when implementing or reviewing an interactive 3D portfolio. It compresses the user's first `bruno_agent_skill.md` into a reference file so the main skill stays small.

## Blender Source of Truth

Use Blender as the source of truth for spatial layout.

Recommended collections:

```text
World        visible static scene
Player       visible vehicle/avatar/player model
Collision    simplified collision meshes
Hotspots     empties used as UI/gameplay data
Decorations  trees, rocks, signs, non-critical details
Lights       authored lights if needed
Ignore       experiments not exported
```

Recommended names:

```text
Hotspot_About
Hotspot_Projects
Hotspot_Contact
Collider_Road
Collider_Wall_001
Spawn_Player
Camera_Target_Default
Sign_Project_001
```

Rules:

- Apply scale/rotation before export when practical.
- Keep visible meshes and collider meshes separate.
- Use boxes, cylinders, capsules, or convex shapes for colliders.
- Use empties for semantic data: hotspots, spawn points, camera targets, content anchors, zone bounds.
- Keep world units consistent; default to 1 Blender unit = 1 meter.
- Do not export hidden experiments, unused high-poly references, or huge source-only objects.

## Blender Export Script Pattern

For Codex/Blender integration, create scripts that can run headlessly:

```bash
blender -b blender/scene.blend --python blender/scripts/export_all.py
```

`export_all.py` should usually:

- export visible world collections to GLB
- export `Collision` separately
- export `Hotspots` empties to JSON
- fail loudly if required collections are missing
- write outputs under `public/models` and `public/data`

Default hotspot JSON shape:

```json
{
  "about": {
    "label": "About",
    "position": [0, 0, 0],
    "rotation": [0, 0, 0],
    "radius": 2.5
  }
}
```

Minimal Blender Python pattern:

```python
import bpy
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MODELS = ROOT / "public" / "models"
DATA = ROOT / "public" / "data"
MODELS.mkdir(parents=True, exist_ok=True)
DATA.mkdir(parents=True, exist_ok=True)

REQUIRED = ["World", "Collision", "Hotspots"]
for name in REQUIRED:
    if name not in bpy.data.collections:
        raise RuntimeError(f"Missing required collection: {name}")

def select_collection(name):
    bpy.ops.object.select_all(action="DESELECT")
    objects = list(bpy.data.collections[name].all_objects)
    for obj in objects:
        obj.select_set(True)
    bpy.context.view_layer.objects.active = objects[0] if objects else None

select_collection("World")
bpy.ops.export_scene.gltf(
    filepath=str(MODELS / "world.glb"),
    export_format="GLB",
    use_selection=True,
    export_apply=True,
)

select_collection("Collision")
bpy.ops.export_scene.gltf(
    filepath=str(MODELS / "colliders.glb"),
    export_format="GLB",
    use_selection=True,
    export_apply=True,
)

hotspots = {}
for obj in bpy.data.collections["Hotspots"].all_objects:
    if obj.name.startswith("Hotspot_"):
        key = obj.name.replace("Hotspot_", "").split(".")[0].lower()
        hotspots[key] = {
            "label": key.title(),
            "position": [obj.location.x, obj.location.y, obj.location.z],
            "rotation": [obj.rotation_euler.x, obj.rotation_euler.y, obj.rotation_euler.z],
            "radius": float(obj.get("radius", 2.5)),
        }

(DATA / "hotspots.json").write_text(json.dumps(hotspots, indent=2), encoding="utf-8")
```

Adjust for project structure; do not force this exact script into an existing pipeline.

## Three.js Loading Rules

Use runtime assets, not Blender source files:

```text
.blend = authoring file
.glb   = runtime model file
.gltf  = debuggable split format
```

For Vite public assets:

- file path: `public/models/world.glb`
- runtime URL: `/models/world.glb`
- wrong URL: `/public/models/world.glb`

Minimal Three.js loader:

```ts
import * as THREE from 'three'
import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader.js'

const loader = new GLTFLoader()
loader.load('/models/world.glb', (gltf) => {
  scene.add(gltf.scene)
})
```

Minimal React Three Fiber loader:

```tsx
import { useGLTF } from '@react-three/drei'

function World() {
  const gltf = useGLTF('/models/world.glb')
  return <primitive object={gltf.scene} />
}
```

Only add `DRACOLoader`, Meshopt, or KTX2 loaders when the assets are actually compressed that way.

## Physics Rules

Use physics to create game feel, not simulation realism.

Recommended libraries:

- Rapier for modern web physics.
- Cannon/Cannon-es if following older Three.js examples.

Rules:

- Keep colliders simple.
- Use a separate collision GLB or generated primitive colliders.
- Do not use dense visible meshes for collision.
- Sleep/deactivate inactive rigid bodies when supported.
- Cap physics timestep; use a fixed timestep if needed.
- Expose debug view for colliders.
- Tune controls for fun before physical realism.

Vehicle MVP options:

- easiest: kinematic body with acceleration, friction, turning
- medium: dynamic body with raycast wheels
- advanced: full vehicle controller; avoid for first release

## Hotspot Interaction

Start with simple distance checks unless the physics system is already stable.

Behavior:

- Show a hint when entering radius.
- Open panel on key/click/tap, not automatically if intrusive.
- Close panel without trapping keyboard/mouse.
- Keep text short inside overlays.
- Link out to detailed case studies or GitHub.

Default content mapping:

```text
About      = home/base/sign near spawn
Projects   = display boards or booths
Skills     = workshop/lab/tool area
Experience = road/path with milestones
Contact    = exit gate/mailbox/radio tower
```

## Resource and Performance Budget

Default first-release budget:

```text
initial JS + CSS + required GLB + required textures <= 15-25 MB
ideal first load <= 10-15 MB
single GLB preferably < 20 MB
```

Optimization order:

1. Delete unused objects and materials.
2. Reduce texture sizes.
3. Merge or instance repeated objects.
4. Split first-load assets from optional area assets.
5. Use compressed textures such as KTX2/Basis when texture-heavy.
6. Use Meshopt or Draco for geometry when model-heavy.
7. Lazy-load audio and non-critical decorations.
8. Disable heavy shadows/postprocessing on mobile.

Do not add postprocessing before measuring baseline FPS.

Recommended split:

```text
world-base.glb      first load
player.glb          vehicle/avatar
colliders.glb       simplified collision meshes
hotspots.json       interaction data
decorations.glb     optional props
projects-area.glb   lazy-loaded if large
audio/*             load after first user interaction
```

## Audio Rules

Audio is UX feedback, not decoration.

Use audio for:

- vehicle engine/rolling loop
- collision bump
- hotspot enter/confirm
- UI open/close
- ambient loop after user gesture

Rules:

- Start audio only after user interaction.
- Provide mute toggle.
- Keep loops short and compressed.
- Avoid requiring audio to understand content.

## Mobile Fallback

Always decide mobile behavior:

- simplified 3D scene with touch joystick
- guided tap-to-move navigation
- static scroll portfolio using the same content
- video/GIF preview plus project cards

Checks:

- no hover-only interactions
- no tiny text inside canvas
- no mandatory keyboard controls
- reduced shadows/postprocessing/particles
- lower pixel ratio cap

## Useful Prompts

Project setup:

```text
Create a Vite + TypeScript Three.js project for an original Bruno Simon-inspired interactive 3D portfolio. Implement a small scene loader for /models/world.glb, a loading screen, camera controls, and module boundaries for core, world, player, physics, camera, and ui. Do not add advanced weather or multiplayer.
```

Blender export:

```text
Write blender/scripts/export_all.py. It must run with `blender -b blender/scene.blend --python blender/scripts/export_all.py`, export the World collection to public/models/world.glb, export Collision to public/models/colliders.glb, and export Hotspot_ empties from Hotspots to public/data/hotspots.json.
```

Performance review:

```text
Review this Three.js/R3F portfolio for first-load and runtime performance. Check GLB sizes, texture sizes, render loop structure, physics collider complexity, pixel ratio, shadows, postprocessing, mobile fallback, and lazy loading. Produce specific code/file changes.
```
