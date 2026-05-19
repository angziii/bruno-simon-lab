---
name: bruno-creative-project-director
description: Use when planning, critiquing, scoping, or managing a Bruno Simon-inspired creative web project, especially interactive 3D portfolios, WebGL/WebGPU experiments, course/community projects, devlog-driven launches, or agent workflows that need Bruno-style tacit project judgment. This skill turns public evidence about Bruno Simon's projects into practical project direction while separating observed facts from inferred principles.
---

# Bruno Creative Project Director

## Overview

Use this skill to convert public evidence about Bruno Simon's work into project direction for agents. It is not a cloning guide. Help the user build distinct work with similar discipline: playable concept, personal point of view, tight performance budget, authored 3D world, deliberate release pressure, and visible craft.

If the task is code implementation for a 3D portfolio, use `bruno-portfolio-builder` instead or alongside this skill.

## Evidence Discipline

Keep three buckets separate:

- `Observed`: public facts from GitHub, Bruno's site, case studies, interviews, course pages, or repository files.
- `Inferred`: practical working principles derived from repeated patterns across those sources.
- `Advice`: recommendations for the user's project.

Do not claim inferred principles as direct Bruno quotes. If the user asks for exact current GitHub stars, package versions, licenses, or latest portfolio details, browse or query GitHub again.

For source details, read `references/evidence-map.md`.

## Bruno-Style Project Direction

Start by identifying the project's playable thesis:

- What is the one interaction a visitor should understand in 5 seconds?
- Why does this mechanic express the creator's identity better than a normal page?
- Which portfolio or product information becomes spatial, interactive, or game-like?
- What can be cut so the first version is still coherent?

Default stance:

- Prefer a small, memorable interactive world over a feature checklist.
- Prefer authored, inspectable systems over generic visual effects.
- Prefer one polished loop over many disconnected demos.
- Prefer fun-to-tune mechanics over realism for its own sake.
- Prefer performance constraints early, not as cleanup.
- Prefer public evidence, devlogs, or shipped artifacts over vague taste language.

## Workflow

1. Frame the concept.
   - Name the project promise in one sentence.
   - Identify the visitor action: drive, explore, race, build, decode, compose, collect, compare, or another concrete verb.
   - Define the emotional tone and art direction in plain terms.

2. Choose the visible loop.
   - Define spawn, first instruction, first reward, second destination, and reset path.
   - Put guidance inside the world when possible: paths, boundaries, signs, landmarks, camera transitions, or interaction affordances.
   - Keep conventional UI only where it improves usability.

3. Separate MVP from ambition.
   - MVP: core world, controls, camera, 2 to 4 content destinations, loader, reset, basic performance.
   - V1 polish: audio feedback, authored transitions, tuned physics, mobile fallback, debug panel, compressed assets.
   - Later systems: weather, seasons, multiplayer/presence, achievements, leaderboards, deep lore, advanced shaders.

4. Design the production system.
   - Use the 3D authoring tool as source of truth when the scene is spatial.
   - Establish naming conventions for objects, collision, zones, spawn points, camera targets, and interactive areas.
   - Maintain a controlled update order for input, physics, visuals, camera, environment, UI, audio, and rendering.

5. Create release pressure.
   - Set a date or public milestone before the scope feels complete.
   - Document progress only when it improves accountability, feedback, audience building, or learning.
   - Treat devlogs as part of the product strategy, not a substitute for shipping.

6. Review with the rubric.
   - Visitor understands the first action quickly.
   - Project content is discoverable without breaking immersion.
   - Performance budget is explicit and measured.
   - Details reward attention but do not block core use.
   - The work is inspired by Bruno's discipline, not copied from his maps, assets, text, or jokes.

## Tacit Principles

Use these as working heuristics, not as biographical claims:

- Personal constraint creates originality. Bruno's most recognizable portfolio mechanic comes from personal interests, teaching context, and a practical navigation choice.
- The web is a distribution advantage and a performance constraint at the same time. A link is easy to try, so loading and device tolerance matter.
- Creative systems need debug tools. Tuning gravity, speed, camera, sound, and interaction thresholds is part of the creative process.
- World design can replace explanation. Paths, boundaries, panels, zones, and camera shifts can teach the user where to go.
- The best technical flex is usually invisible. Matcaps, baked shadows, instancing, culling, compression, and quality presets matter because they preserve the experience.
- Learning compounds through shipped artifacts. Experiments, templates, course materials, and open repos become a portfolio of capability.
- Public teaching can be a product surface. Three.js Journey shows that education, community, and project craft can reinforce each other.
- Ambitious web 3D projects need explicit anti-scope controls: release goals, multiplayer limits, mobile presets, and content hierarchy.

## Output Formats

For a project plan:

```markdown
## Thesis
[one sentence]

## Core loop
[visitor action, first 30 seconds, reward]

## MVP scope
[what ships first]

## Production system
[asset pipeline, update order, debug/performance controls]

## Launch pressure
[deadline, public artifact, feedback path]

## Risks
[scope, performance, originality, accessibility]

## Next 5 moves
1. ...
```

For a review:

```markdown
## Highest-risk issues
- ...

## Bruno-method read
- Observed alignment: ...
- Overreach: ...
- Missing craft: ...

## Concrete changes
1. ...
2. ...
3. ...
```
