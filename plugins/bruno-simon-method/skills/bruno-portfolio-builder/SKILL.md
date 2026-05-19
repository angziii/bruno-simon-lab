---
name: bruno-portfolio-builder
description: Build, review, or refactor interactive 3D portfolio websites inspired by Bruno Simon's folio-2019 and folio-2025. Use when the user wants a playable portfolio, Three.js or React Three Fiber scene, Blender-to-web asset pipeline, GLB export workflow, vehicle or player controls, physics, hotspots, performance optimization, or Codex implementation instructions for a Bruno-like portfolio. Prioritize a small shippable MVP over copying Bruno directly.
---

# Bruno Portfolio Builder

## Overview

Use this skill to design, implement, review, or refactor a Bruno Simon-inspired interactive 3D portfolio. Build distinct work; do not copy Bruno's map, car, sounds, copy, secrets, UI text, or exact visual composition.

For upstream concept and project-management judgment, also use `bruno-creative-project-director`.

Detailed implementation guidance lives in `references/implementation-playbook.md`.

## Core Stance

Prefer:

- small playable world over long scroll page
- low-poly coherent art direction over high-fidelity asset dumping
- asset pipeline over one-off manual exports
- simplified colliders over visible mesh collision
- first shippable loop over advanced weather/world systems
- measured performance over decorative complexity

Avoid:

- starting with multiplayer, achievements, weather, foliage, or postprocessing
- loading all world assets at once when they can be split
- using `.blend` directly in Three.js
- treating physics, audio, and hotspots as afterthoughts
- making the first version resemble folio-2025 in scope

## Reference Model

- `folio-2019`: concept loop. Vehicle control, physics, small 3D world, portfolio information as spatial destinations.
- `folio-2025`: production architecture. Resource pipeline, explicit game loop ordering, weather/environment systems, world organization, polish, performance discipline.

General rule:

- 2019 teaches the memorable loop.
- 2025 teaches the production system.

## Default Assumptions

If requirements are missing, assume:

- frontend: Vite + TypeScript + Three.js, or React Three Fiber if the repo already uses React
- assets: Blender source files exported to GLB
- deployment: static hosting or Vercel
- target: desktop-first with mobile fallback
- first version: small scene with player or vehicle, 3 hotspots, loading screen, contact link, reset

Ask at most one clarifying question only when implementation would be blocked.

## Build Order

1. Static Three.js/R3F scene.
2. Camera, lights, resize handling, loading state.
3. Placeholder player or vehicle primitive.
4. Movement controls without physics.
5. World GLB loading from public assets.
6. Hotspot data loading from JSON.
7. Panels for About, Projects, Contact.
8. Physics with simplified colliders.
9. Replace placeholders with GLB assets.
10. Audio feedback after first user gesture.
11. Asset compression and mobile fallback.
12. Production build and browser verification.

## Recommended Structure

Use the existing repo conventions when present. For new projects:

```text
portfolio-3d/
|-- blender/
|   |-- scene.blend
|   `-- scripts/
|-- public/
|   |-- models/
|   |-- data/
|   `-- audio/
|-- src/
|   |-- core/
|   |-- world/
|   |-- player/
|   |-- physics/
|   |-- camera/
|   |-- ui/
|   `-- main.ts
`-- package.json
```

Preserve conceptual boundaries even if the project uses fewer files: resources, world, player, physics, camera, UI.

## Update Order

For non-trivial projects, centralize the loop. Do not let every module attach an unmanaged `requestAnimationFrame`.

Default order:

1. input
2. player intent
3. controller or vehicle
4. physics step
5. sync visual meshes
6. hotspot checks
7. camera follow and smoothing
8. environment animation
9. UI state bridge
10. audio
11. render

## Asset Rules

- Runtime assets are `.glb`, `.gltf`, textures, audio, and JSON.
- `.blend` files are source assets, not web runtime assets.
- For Vite, `public/models/world.glb` loads as `/models/world.glb`.
- Use Draco, Meshopt, KTX2/Basis, or WebP only when the asset pipeline and loader support them.
- Keep visible meshes separate from collision meshes.
- Use authored empties or named objects for hotspots, respawns, camera targets, zones, and semantic anchors.

## Review Order

When reviewing a project, report in this order:

1. Ship risk: deploy, build, asset paths, loading, runtime exceptions.
2. Interaction loop: can a visitor understand what to do in 5 seconds?
3. Asset pipeline: source files, GLB exports, colliders, hotspots, compression.
4. Runtime architecture: controlled update order, resource loading, debug tools.
5. Performance: first-load weight, draw calls, shadows, postprocessing, physics, mobile quality.
6. UX polish: loader, hints, audio, accessibility, mobile fallback, reset.
7. Originality: inspired by Bruno rather than copied.
8. Next 3 concrete changes.

## Completion Checks

Before claiming completion, verify the relevant checks:

- `npm run dev` starts without errors
- `npm run build` succeeds
- asset URLs resolve from `public/`
- loading state appears before the world is ready
- camera initially sees the player/world
- controls work with keyboard and at least one non-keyboard fallback
- hotspots trigger reliably
- panels are readable and closeable
- colliders are simplified and debuggable
- mobile path is defined
- first-load asset size is acceptable
- no copied Bruno assets/text unless license and attribution are explicitly handled
