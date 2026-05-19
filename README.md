# Bruno Simon Method Lab

Codex plugin and skills for turning public Bruno Simon project evidence into agent-usable workflows for creative 3D web projects.

## What is inside

- `plugins/bruno-simon-method/`: local Codex plugin manifest.
- `bruno-creative-project-director`: plans, scopes, and reviews Bruno-inspired creative web projects.
- `bruno-portfolio-builder`: builds or reviews interactive Three.js/WebGL/WebGPU portfolio implementations.
- `references/`: evidence notes, high-star repo snapshot, case-study notes, and implementation playbooks.

## How to use

Install globally for Codex:

```bash
curl -fsSL https://raw.githubusercontent.com/angziii/bruno-simon-lab/main/install.sh | bash
```

Or clone this repository and open it in Codex:

```bash
git clone https://github.com/angziii/bruno-simon-lab.git
cd bruno-simon-lab
```

Open this repository in Codex and use one of the skills directly:

```text
Use $bruno-creative-project-director to turn this 3D web idea into a shippable plan.
```

```text
Use $bruno-portfolio-builder to review this Three.js portfolio for interaction, asset pipeline, and performance.
```

The plugin entry is registered in `.agents/plugins/marketplace.json`. Public GitHub stars and source notes were snapshotted on 2026-05-19, so refresh them before using exact current counts.

The installer copies the plugin to `~/plugins/bruno-simon-method` and updates `~/.agents/plugins/marketplace.json`. Run it again to update an existing install.
