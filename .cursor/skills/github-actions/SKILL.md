---
name: github-actions
description: >-
  Create and update GitHub Actions workflows in git-gud. Use when adding
  .github/workflows, Godot kata export CI, workflow_dispatch, artifact uploads,
  or bumping actions/checkout and actions/upload-artifact versions.
---

# GitHub Actions (git-gud)

Read this **before** authoring or editing `.github/workflows/`. Reference implementation: [`.github/workflows/export-evening-news.yml`](../../.github/workflows/export-evening-news.yml).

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

- [ ] Read reference workflow + this skill
- [ ] Pin `checkout@v7` and `upload-artifact@v7` (or current latest from `gh api`)
- [ ] Godot: correct runner per platform; `mkdir` before export; verify binaries
- [ ] `env.PROJECT_DIR` + artifact paths relative to **workspace root**
- [ ] `concurrency` group if repeated dispatches should cancel
- [ ] Triggers: `workflow_dispatch` + optional tag pattern (`evening_news-v*`)
- [ ] Workflow file on **`main`** before expecting Actions UI / `gh workflow run` without `--ref`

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

---

## Related

- Ship profile / presets: [kata-gym-level SKILL](../kata-gym-level/SKILL.md) § Dev vs production
- PR description rules: [git-branches.mdc](../../rules/git-branches.mdc)
- Inspect runs: [github-gh-cli SKILL](../github-gh-cli/SKILL.md)
