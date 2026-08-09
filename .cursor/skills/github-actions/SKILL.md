---
name: github-actions
description: >-
  Create and update GitHub Actions workflows in git-gud. Use when adding
  .github/workflows, Godot kata export CI, workflow_dispatch, artifact uploads,
  or bumping actions/checkout and actions/upload-artifact versions.
---

# GitHub Actions (git-gud)

## Start here

Shipping a new kata? **Do not copy an existing export workflow.** Add a caller:

```yaml
name: Export under_ceiba_canopy
on:
  workflow_dispatch:
  push:
    tags: ["under_ceiba_canopy-v*"]
jobs:
  export:
    uses: ./.github/workflows/export-godot-kata.yml
    with:
      project_dir: katas/godot/02_under_ceiba_canopy
      game_id: under_ceiba_canopy
      app_name: 02_under_ceiba_canopy
      macos_preset: MacOS Prod
      windows_preset: Windows Prod
```

Everything else — runners, import, `mkdir`, export, output verification, packaging, artifact upload — lives in the reusable workflow [`export-godot-kata.yml`](../../../.github/workflows/export-godot-kata.yml). Fix bugs there, once.

Anything else in `.github/workflows/`: read the rest of this file first.

GameLauncher deploy/R2 workflows live in **GameLauncher** — git-gud workflows **build artifacts only**.

---

## Pinned action versions (this repo)

Verify before bumping:

```bash
gh api repos/actions/checkout/releases/latest --jq .tag_name
gh api repos/actions/upload-artifact/releases/latest --jq .tag_name
```

| Action | Pin | Notes |
|--------|-----|-------|
| `actions/checkout` | **v7** | v4 targets Node 20 → deprecation noise on runners |
| `actions/upload-artifact` | **v7** | same |
| `chickensoft-games/setup-godot` | **v2** | Godot 4.x katas only |

Match GameLauncher when sharing patterns (`morphingcoffee/GameLauncher` workflows use `checkout@v7`).

---

## Godot kata export CI

Follow [godot-ci](https://github.com/abarichello/godot-ci) cross-platform export — **do not invent a Windows-native export path** without reading this section.

### Setup Godot

```yaml
- uses: chickensoft-games/setup-godot@v2
  with:
    version: 4.7.0-stable   # major.minor.patch — NOT 4.7-stable
    include-templates: true
    use-dotnet: false       # GDScript katas
```

Align `version` with `config/features` / editor version in `project.godot`.

### Runners (required)

| Platform | `runs-on` | Why |
|----------|-----------|-----|
| **macOS** ship preset | `macos-14` | Native universal `.app` export |
| **Windows** ship preset | `ubuntu-latest` | Cross-export from Linux ([godot-ci pattern](https://github.com/abarichello/godot-ci)) |

**Do not** use `windows-latest` for Godot `--export-release` — GUI `bin\godot` shim breaks headless; rcedit/`modify_resources` issues on GHA ([godot#82452](https://github.com/godotengine/godot/issues/82452)).

### Export steps (every platform job)

1. `defaults.run.working-directory` → kata project dir (e.g. `katas/godot/01_evening_news`)
2. `godot --headless --path . --import --quit-after 5`
3. **`mkdir -p`** export parent dir (`build/macos-universal`, `build/windows-x64`) — Godot does not create it
4. `godot --headless --path . --export-release "<Preset Name>"` — name must match `export_presets.cfg` exactly
5. **Verify output** before zip (`test -f build/.../game.exe` or `.app`)
6. Package `game.zip` for GameLauncher staging
7. `actions/upload-artifact@v7` with `if-no-files-found: error`

Preset names are project-specific (`MacOS Prod`, `Windows Prod` for `01_evening_news`).

### Version string for artifacts

```bash
VERSION=$(grep '^config/version=' project.godot | sed -E 's/^config\/version="([^"]+)".*/\1/')
```

Use `shell: bash` on all runners for this step.

---

## New workflow checklist

- [ ] Kata export? Use the reusable workflow — caller only (see **Start here**)
- [ ] Pin `checkout@v7` and `upload-artifact@v7` (or current latest from `gh api`)
- [ ] Godot: correct runner per platform; `mkdir` before export; verify binaries
- [ ] Paths passed to `upload-artifact` are relative to the **workspace root**, not `working-directory`
- [ ] `concurrency` group if repeated dispatches should cancel
- [ ] Triggers: `workflow_dispatch` + optional tag pattern (`evening_news-v*`)
- [ ] Workflow file on **`main`** before expecting Actions UI / `gh workflow run` without `--ref`

Local dry run before pushing CI changes: `scripts/verify_kata.sh <project_dir>`.

---

## Anti-patterns (git-gud lessons)

| Mistake | Fix |
|---------|-----|
| `GODOT_VERSION: 4.7-stable` | `4.7.0-stable` for setup-godot |
| Windows job on `windows-latest` | `ubuntu-latest` cross-export |
| Resolve `*_console.exe` beside `bin\godot` | Use Linux cross-export instead |
| Skip `mkdir` for `build/...` | Create export dir before `--export-release` |
| Assume export succeeded (no logs) | `test -f` output; `--verbose` on first debug |
| `checkout@v4` / `upload-artifact@v4` | **v7** on current GHA runners |
| R2 secrets / `register_version` in git-gud | Artifacts here; deploy via GameLauncher |
| Workflow only on feature branch | Merge to `main` or dispatch with `--ref <branch>` |
| Copy-pasting a whole export workflow per kata | Call `export-godot-kata.yml` with `uses:` |

---

## Related

- Ship profile / presets: [kata-gym-level SKILL](../kata-gym-level/SKILL.md) § Dev vs production
- Reusable workflow: [`export-godot-kata.yml`](../../../.github/workflows/export-godot-kata.yml)
- Caller example: [`export-evening-news.yml`](../../../.github/workflows/export-evening-news.yml)
- PR description rules: [git-branches.mdc](../../rules/git-branches.mdc)
- Inspect runs: [github-gh-cli SKILL](../github-gh-cli/SKILL.md)
