# Bruno Simon Method Evidence Map

Snapshot date: 2026-05-19. Refresh GitHub/API data before using exact counts in a current report.

This file separates public observations from project-direction inferences. Use it to ground advice, not to imitate Bruno Simon's exact work.

## Primary Public Sources

- GitHub profile: https://github.com/brunosimon
- GitHub API profile snapshot: `brunosimon`, 85 public repos, 21,882 followers, company `Creative Journey`, location Paris, blog `https://bruno-simon.com`.
- Current portfolio: https://bruno-simon.com/
- Three.js Journey: https://threejs-journey.com/
- 2019 case study by Bruno Simon: https://medium.com/@bruno_simon/bruno-simon-portfolio-case-study-960402cc259b
- 2026 Awwwards case study by Bruno Simon: https://www.awwwards.com/brunos-portfolio-case-study.html
- 2024 Mux interview: https://www.mux.com/blog/3d-web-development-and-beyond-a-chat-with-bruno-simon
- 2020 Pastel interview: https://usepastel.com/blog/how-a-design-portfolio-got-the-attention-of-400-000-visitors
- 2022 Double Slash podcast listing: https://double-slash.dev/podcasts/three-js/

## High-Star GitHub Repos

Collected from GitHub Search API on 2026-05-19.

| Rank | Repo | Stars | Forks | Language | License | What it suggests |
| --- | --- | ---: | ---: | --- | --- | --- |
| 1 | https://github.com/brunosimon/folio-2019 | 4674 | 1019 | JavaScript | MIT | Viral playable portfolio as career catalyst. |
| 2 | https://github.com/brunosimon/my-room-in-3d | 4410 | 608 | JavaScript | none detected | Smaller room-scale 3D scene and teaching-adjacent craft. |
| 3 | https://github.com/brunosimon/keppler | 1932 | 105 | JavaScript | MIT | Real-time code sharing for lectures/presentations. |
| 4 | https://github.com/brunosimon/folio-2025 | 1383 | 224 | JavaScript | MIT | Large production portfolio with WebGPU/TSL-era architecture. |
| 5 | https://github.com/brunosimon/infinite-world | 584 | 97 | JavaScript | none detected | Procedural world experiment made for fun. |
| 6 | https://github.com/brunosimon/threejs-template-complex | 294 | 95 | JavaScript | none detected | Reusable project scaffolding for complex Three.js work. |
| 7 | https://github.com/brunosimon/webgl-black-hole | 276 | 38 | JavaScript | none detected | Focused shader/visual experiment. |
| 8 | https://github.com/brunosimon/organic-sphere | 239 | 69 | JavaScript | none detected | Focused organic WebGL experiment. |
| 9 | https://github.com/brunosimon/threejs-template-simple | 219 | 92 | JavaScript | none detected | Reusable simple starter. |
| 10 | https://github.com/brunosimon/three.js-tsl-sandbox | 187 | 27 | JavaScript | none detected | Exploration of Three.js TSL/WebGPU-era tooling. |
| 11 | https://github.com/brunosimon/doom-portal-in-webgl | 160 | 31 | JavaScript | none detected | Playful WebGL experiment tied to game references. |
| 12 | https://github.com/brunosimon/webpack-three-js-template | 114 | 34 | JavaScript | none detected | Older reusable Three.js template. |

Observed pattern: the top repos cluster into portfolio products, spatial scene demos, reusable teaching templates, visual experiments, and lecture/community tools.

## Observed: 2019 Portfolio

Sources: Medium case study, Pastel interview, GitHub repo.

- Goal included making something original, entertaining, playable, and understandable.
- The concept used a remote-control car in a small world, influenced by gaming and Micro Machines.
- Bruno wanted the experience to avoid traditional interface where possible and keep immersion high.
- Navigation was guided through world design: paths, boundaries, panels, interactive areas, and sectioning.
- The world was organized into intro, crossroads, playground, projects, and contact/info areas.
- Debug tooling stayed available during tuning and was disabled in production except through a debug URL.
- Rendering used Three.js, matcaps, baked/static shadow tricks, dynamic shadow planes, cheap postprocessing, and camera smoothing.
- Physics used Cannon.js with primitive collision shapes mapped to more detailed visuals.
- Blender was used for modeling; GLTF and Draco reduced model sizes substantially.
- Audio used collision-triggered randomized sounds and variation to avoid repetition.
- Mobile needed explicit UI controls despite the no-interface preference.
- Bruno reported about 3 months of evenings/weekends, 2.8 MB total website weight at the time, 160,000 first-week visits, and 3,000 new Twitter followers in the first week.
- Pastel interview notes the project began partly as a better example for his students and produced many opportunities after launch.

## Observed: 2025 Portfolio

Sources: current portfolio, Awwwards case study, folio-2025 repo.

- Bruno kept the 2019 core concept but rebuilt it for newer Three.js/WebGPU/TSL capabilities.
- He set a release goal for the end of 2025 to avoid endless self-client perfectionism.
- He documented the journey through devlogs.
- The world was built in Blender and uses naming conventions to control component behavior.
- Empties are used for collision shapes, respawn points, area boundaries, and similar semantic data.
- Portfolio content is split into client work and Lab experiments and represented through 3D interaction where possible.
- Multiplayer-like features are limited rather than full physics multiplayer: whispers, shared counters, daily leaderboard.
- Whispers have constraints such as max active messages and moderation.
- Performance is treated as a creative constraint.
- Optimizations include instancing, looping environmental surfaces, frustum culling, manual model cleanup, merged geometry, palette texture coloring, GPU-friendly texture compression, Draco quantization, and mobile quality presets.
- Sound design is treated as emotion and UX feedback, including environmental, object, vehicle, and UI sounds.
- The project includes game-like goals, achievements, rewards, a race circuit, reset/respawn, and multiple input modes.
- The front-end code is public under MIT; Bruno notes the portfolio works without the private server code.
- The repo readme documents an explicit game loop order with priorities from time/input through physics, world systems, audio, rendering, and monitoring.
- The repo uses Vite, Three.js, Rapier, Howler, GSAP, camera-controls, tweakpane, glTF-Transform, KTX tooling, and related build/compression tooling.

## Observed: Teaching and Productization

Sources: Three.js Journey, Mux interview, Double Slash podcast listing, GitHub repos.

- Three.js Journey positions Bruno as a French creative developer specialized in WebGL.
- The site lists 66 lessons, 93 hours of video, subtitles, private Discord, future updates, certificate, and lifetime access.
- The site listed 50,268 enrolled students and more than 21k Discord members at the time of this snapshot.
- Course topics include Three.js foundations, shaders, performance, Blender scene creation/export, React Three Fiber, physics, and games.
- Mux interview notes he chose managed video infrastructure because paid access, encoding, thumbnails, global delivery, and process simplicity mattered.
- He says students can start building after a few chapters rather than completing everything.
- He describes video plus text plus Discord support as a more personal teaching model.
- Keppler supports real-time code sharing for lectures, including file tree, file history, code copying, project download, image preview, chat, and presenter feedback.

## Observed: Learning and Career Operating System

Sources: Mux interview, Pastel interview, Medium case study.

- Bruno connects creative coding to personal enjoyment, not just client necessity.
- He treats hard-to-learn skills as valuable because they create differentiation.
- He sees web 3D as constrained by performance, loading, and device variability, but advantaged by link-based distribution.
- He keeps some client work because it forces him to learn and respond to external constraints.
- He schedules learning from saved articles/videos rather than passively accumulating links.
- He is skeptical of overcomplication in modern web stacks, especially for beginners.
- He treats AI as a tool for efficiency rather than a reason not to learn craft.

## Inferred Principles for Agents

Use these as project heuristics:

- Anchor the concept in a personal mechanic, not a generic visual style.
- Make the first interaction teach the rest of the experience.
- Hide complexity behind a simple playable promise.
- Turn navigation into world design before adding UI.
- Use debug tools to tune feel; do not rely on first guesses.
- Treat 3D authoring files, runtime assets, colliders, and semantic data as separate concerns.
- Put performance into the concept phase because web 3D performance changes what is possible.
- Add multiplayer/presence as ambience unless the core experience truly needs it.
- Use public building only when it increases feedback, accountability, or audience trust.
- Productize repeated teaching/workflow pain into tools, templates, references, and courses.

## Anti-Patterns

- Copying Bruno's map, red car, copy, jokes, secrets, or exact interaction layout.
- Starting with weather, achievements, multiplayer, or advanced shaders before the visitor loop works.
- Calling a portfolio "game-like" when the user has no clear goal, reward, reset, or feedback.
- Treating a 3D scene as decoration over a normal website instead of making spatial interaction meaningful.
- Publishing without a loader, fallback, reset path, mobile behavior, or performance budget.
- Using exact star counts, course metrics, or license claims without refreshing sources.
