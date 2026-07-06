# 01 — Evening News

Spec: [`incubator/01_evening_news`](../../../incubator/01_evening_news/01_evening_news.md)

| | |
|--|--|
| **Gym verdict** | thin |
| **Gym stations** | DSP bench (required), asset check (optional) |
| **Level** | Random deviation on enter + live scrub to optimal + win detection |

## Patterns (registry)

- P-nav-autoload, P-feature-static, P-component-api

## Traps expected

- T-input-esc, T-scene-changed, T-autoload-lifetime, T-ship-exit, T-static-vs-autoload, T-await-free (win timer)

Catalog: [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md)

## Build order

1. **Gym — DSP bench** ← start here
2. Gym — asset check (when Blender exports exist)
3. **Level** — Phase 1 MVP

## Open in Godot

Create the project here via **New Project** (Learn path) — see kata README after `project.godot` exists.

## CI builds (GameLauncher)

Workflow [`.github/workflows/export-evening-news.yml`](../../../.github/workflows/export-evening-news.yml) exports **MacOS Prod** and **Windows Prod** (`production` feature). Trigger manually (**Actions → Export evening_news → Run workflow**) or push tag `evening_news-v*` (e.g. `evening_news-v0.1.0`).

Each job uploads a **`game.zip`** artifact:

| Artifact | GameLauncher platform key | `executable_path` inside zip |
|----------|-------------------------|------------------------------|
| `evening_news-macos-universal-v…` | split to `macos-arm64` / `macos-x64` when registering | `01_evening_news.app/Contents/MacOS/01_evening_news` |
| `evening_news-windows-x64-v…` | `windows-x64` | `01_evening_news.exe` |

Deploy: copy zips into GameLauncher `r2_staging/games/evening_news/v{version}/{platform}/game.zip`, then `tools/deploy/register_version.py` (see GameLauncher `tools/deploy/README.md`). Thumbnail: `icon.svg` or a future `assets/evening_news/thumbnail.webp` on R2.
