---
name: kata-gym-level
description: >-
  Gym vs Level workflow for git-gud katas. Use when graduating an incubator spec,
  scaffolding a new kata, deciding gym stations, implementing kata mechanics, or
  working out what ships to GameLauncher.
---

# Kata gym and level

## Start here

Scaffolding a new kata:

1. `cp -R katas/godot/_template katas/godot/NN_name` — golden `common/`, README skeleton, ship checklist.
2. Fill the README from the incubator spec: gym verdict, stations, pattern IDs, trap IDs.
3. Create the Godot project in the editor (Learn mode — the user does this).
4. Work the build order below: gym stations → level → ship.
5. Before every export: `scripts/verify_kata.sh katas/godot/NN_name` and the checklist in `_template/ship-checklist.md`.

Implementing in an existing kata: state `Mode: gym | level` and the target station, then go.

## Terms

| Term | What it is |
|------|------------|
| **Gym** | Dev station — unpolished, one mechanic (or small cluster) interactable in isolation. Debug-friendly; polish optional. |
| **Level** | Composed experience — incubator **Phase 1 MVP** with real constraints, presentation, and win/exit state. |

No shared gym framework. Each kata owns its own scenes/scripts.

**GameLauncher note:** [`arcade_gym`](https://github.com/morphingcoffee/GameLauncher) shipped a gym because no level existed yet. Same rule here: ship **level** when ready; ship **gym** only as a temporary catalog entry if the level is not done.

---

## Before writing code

1. Read `incubator/NN_<name>/` spec.
2. List **Subsystem A/B/C** — candidate gym stations.
3. Read **MVP Scope (Phase 1)** — that defines the **level**.
4. Decide **gym: yes / thin / skip** (see below).
5. **Ask or infer:** is this session building **gym** or **level**? Do not mix both without stating which.

### First time on an engine track

If the user has not created a project in this engine for this repo yet, follow [learn-or-delegate](../learn-or-delegate/SKILL.md) **before** writing `project.godot`, scenes, or folder scaffolds. Picking a kata number is not permission to skip that gate.

---

## Gym decision

| Verdict | When |
|---------|------|
| **Yes** | 2+ separable subsystems (e.g. cathode: throw, rim audio, net audio, timer) |
| **Thin** | One integrated loop but a debug/calibration scene helps (e.g. knobs without win/deviation logic) |
| **Skip** | Single inseparable loop; gym would duplicate the level |

Document the choice in the kata README (`katas/<engine>/NN_<name>/README.md`) with a short station list when gym applies.

---

## Godot layout (convention)

Golden copy of this layout: [`katas/godot/_template/`](../../../katas/godot/_template/).

```text
katas/godot/NN_name/
  README.md           # gym verdict + pattern IDs + level scope pointer
  common/             # autoloads + class_name utilities (NOT .tscn)
    navigation/
    features/
  audio/              # clips reused by gym + level
  scenes/
    components/       # reusable rigs (CRT bench, throw hoop, path rig, …)
    gym/              # thin wrapper per station — instances components
    level/            # Phase 1 MVP — same components + constraints
  build/              # gitignored export output
```

Boot flow: dev picker (gym vs level) or separate export presets. Default **GameLauncher export = level**.

Pattern catalog: [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md). Autoload/layout detail: [godot-typing.mdc](../../rules/godot-typing.mdc).

---

## Dev vs production (ship profile)

| Layer | Dev (run in the Godot editor) | Production (export preset) |
|-------|-------------------|----------------------------|
| Main scene | `boot.tscn` (dev picker) | `room.tscn` via `run/main_scene.production` override |
| Export feature | none | `production` on each ship preset |
| Runtime check | `OS.has_feature("production")` via `FeatureInteractor` | same |
| Win / ESC exit | `Navigator.leave_scene()` → boot | → `get_tree().quit()` |
| Gym | reachable from boot | not shipped |

**Export presets (Godot reality):**

- One preset **per platform** (unavoidable); duplicate for Mac/Windows; same `custom_features="production"`.
- Paths: `build/macos-universal/…app`, `build/windows-x64/…exe`; **`build/` gitignored**.
- Universal Mac OK locally; GameLauncher catalog keys remain `macos-arm64` / `macos-x64` at register time.
- Shader baker off for v0.1; ETC2 ASTC on for universal Mac.
- Main-scene override: Project Settings feature tag (`All` / `+ Add`) or `run/main_scene.production` in `project.godot` — not in Export dialog.

**GameLauncher exit contract** ([`docs/PLAN.md`](../../../docs/PLAN.md) § GameLauncher shipping checklist):

- Launch-only integration: **process exit** = return to launcher.
- Win must not land in dev boot in prod builds.
- Mid-run abandon: ESC → `quit()` in prod (or pause menu → quit).
- Manifest/R2/CI is GameLauncher repo — git-gud ships exportable binaries.

**Git-gud export CI:** [github-actions SKILL](../github-actions/SKILL.md) — reusable workflow [`.github/workflows/export-godot-kata.yml`](../../../.github/workflows/export-godot-kata.yml), caller [`.github/workflows/export-evening-news.yml`](../../../.github/workflows/export-evening-news.yml).

## Creating a new kata

Run when incubating or scaffolding kata N (e.g. kata 4, 5):

1. Draft incubator spec ([`incubator/template.md`](../../../incubator/template.md)) — subsystems A/B/C, gym verdict, exit state, scope gates.
2. Open [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md):
   - Apply all **Ship invariants**.
   - Tag matching **Pattern IDs** (P-*) per subsystem in spec or kata README.
   - List anticipated **Trap IDs** (T-*) the kata will surface.
3. Gym decision (yes / thin / skip) + station list.
4. `cp -R katas/godot/_template katas/godot/NN_name` — golden `common/` (Navigator, FeatureInteractor), README skeleton, `learning-log.md`, ship checklist, `.gitignore`. Copy and adjust scene paths; do not retype these from the pattern doc.
5. Fill the kata README: gym verdict, patterns exercised (IDs), level scope pointer.
6. Set **Next:** in `learning-log.md`.

Do not rewrite skills per kata — append new rows to the pattern registry when a kata surfaces a new trap or pattern.

---

## Gym ≠ throwaway (compose, don't redo)

**Thin gym** = small debug scene around **real pieces** the level will instance later — not a parallel architecture you rip out.

| Layer | Gym | Level |
|-------|-----|-------|
| **Component scenes** (`scenes/components/`) | Build & prove here (mesh, audio, knobs, scripts) | **Same scenes** — instance, don't rewire |
| **Gym scene** (`scenes/gym/`) | Camera, floor, debug UI only | Stays dev-only |
| **Level scene** (`scenes/level/`) | — | Room + validation + win state |
| **Project-wide** | `audio/`, `default_bus_layout.tres`, bus DSP | Unchanged |

**Agent:** before prescribing nodes/buses/wiring, ask the user's design stab; then compare to incubator spec. Do not front-load the spec answer and steal the layout decision.

**Example (`01_evening_news`):** `components/crt/` (CRT mesh, `AudioStreamPlayer3D`, `Bus = Bench`, knobs) → instanced in `gym/dsp_bench.tscn` and `level/room.tscn`. Gym adds debug camera + sliders; level adds Subsystem B (random deviation on enter, live scrub to optimal, win detection) — not a second audio graph.

---

## Build order

1. **Gym stations** — prove each subsystem inside **component scenes**; gym wrapper stays thin.
2. **Level** — **instance** those components under spec constraints (occlusion, timers, validation gates, etc.).
3. **Ship** — level export → manifest. Gym stays dev-only unless user explicitly ships it interim.

When user picks a kata to start, prefer **gym first** if gym verdict is yes/thin and subsystems are not proven yet.

---

## Session discipline

At the start of implementation work, state explicitly:

```text
Mode: gym | level
Target: <station name or "Phase 1 MVP">
```

If scope is unclear, ask before coding. Scope gates in the incubator spec are hard limits for **level**; gym may relax them only for isolation testing.

---

## Examples (this repo)

| Kata | Gym | Stations (if gym) | Level |
|------|-----|-------------------|-------|
| `01_evening_news` | Thin | DSP knobs/filters, no win/deviation | Deviation on enter + live scrub; Navigator + prod export |
| `02_under_ceiba_canopy` | Yes | path visible, audio-only run, guess UI alone | canopy + listen + mark exit |
| `03_cathode_afterglow` | Yes | throw, backboard/rim/net audio, timer | blackout + 90s composed loop |

---

## Incubator specs

New specs should fill the **Gym** and **Level** sections in [`incubator/template.md`](../../../incubator/template.md). Existing specs may be updated when that kata graduates.
