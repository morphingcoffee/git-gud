# Agent plan

Cursor-facing source of truth for repo structure, constraints, and current priorities.
Public overview: [README.md](../README.md).

---

## Two repositories

| Repo | Role |
|------|------|
| **git-gud** (this repo) | Factory — specs in `incubator/`, runnable katas in `katas/` |
| **[GameLauncher](https://github.com/morphingcoffee/GameLauncher)** | Orchestrator — catalog, download, install, **launch** exported builds via R2 |

No shared local directories. Graduated katas ship to GameLauncher through the manifest + R2 deploy pipeline (`morphingcoffee/GameLauncher` → `tools/deploy/`).

**Integration scope (now):** launch only. GameLauncher starts the exported executable and waits for the process to exit. No exit payload, score handoff, or IPC contract at this stage.

---

## Canonical directory layout

```text
/
├── .cursor/
│   ├── rules/               # Agent rules (learning-mentor, chat-rollover, git-branches always-on; godot-typing glob-scoped)
│   ├── skills/              # Agent skills (github-actions, github-gh-cli, kata-gym-level, learn-or-delegate)
│   ├── hooks/               # sessionStart, preCompact, Godot-file guard, quiz gate
│   └── state/               # Gitignored agent runtime state (pending-quiz)
├── .gitignore
├── README.md                # Public repo overview
├── scripts/                 # verify_kata.sh, check_doc_links.sh — run locally and in CI
├── docs/
│   ├── PLAN.md              # This file
│   ├── agent-handover.md    # Chat rollover state; injected on new composer session
│   ├── godot-kata-patterns.md  # Pattern (P-*) and trap (T-*) registry
│   └── learning-log.md      # Index: active kata → per-project learning-log.md (status lives here)
├── incubator/               # Specs only — no engine projects here
│   ├── 01_evening_news/
│   ├── 02_under_ceiba_canopy/
│   ├── 03_cathode_afterglow/
│   └── template.md
├── katas/                   # Runnable engine projects
│   ├── godot/               # Godot 4.x katas (active track)
│   │   └── _template/       # Golden common/, README, ship checklist — copy for kata N
│   ├── unity/               # Placeholder — deferred until Path to CoreCLR
│   └── unrealengine/        # Placeholder — not started
├── art_assets/              # Engine-agnostic source art (not engine caches)
│   ├── blender/
│   ├── textures/
│   └── audio/
```

**Why `katas/` at the root:** keeps `incubator/` (paper) separate from `katas/` (code). Matches the repo philosophy — each folder is a technical drill, not a production game.

**Graduation path:** `incubator/NN_name/` spec → `katas/<engine>/NN_name/` project (gym + level per [kata-gym-level skill](../.cursor/skills/kata-gym-level/SKILL.md); tag [pattern/trap IDs](godot-kata-patterns.md)) → **level** desktop export → GameLauncher manifest entry.

---

## Gym and level

Each kata may include:

- **Gym** — optional dev station; isolated mechanics from the spec's subsystems (unpolished).
- **Level** — incubator Phase 1 MVP; the composed experience.

Decide gym scope per kata before implementation. Every work session should be explicit: **gym or level**. Full workflow: [`.cursor/skills/kata-gym-level/SKILL.md`](../.cursor/skills/kata-gym-level/SKILL.md).

Ship **level** to GameLauncher by default. Ship **gym** only if no level exists yet (same idea as GameLauncher's `arcade_gym`).

---

## Kata roadmap

| # | ID | Kata path | Technical focus |
|---|-----|-----------|-----------------|
| 01 | `evening_news` | `katas/godot/01_evening_news` | Audio Server DSP, deviation init + live tuning win, Blender import |
| 02 | `under_ceiba_canopy` | `katas/godot/02_under_ceiba_canopy` | `PathFollow2D`, velocity→audio telemetry, exit-guess UI |
| 03 | `cathode_afterglow` | `katas/godot/03_cathode_afterglow` | `RigidBody3D` throws, spatial audio collision matrix, 90s session loop |

**Status is not tracked here.** Which kata is active, what shipped, and what comes next live in [`learning-log.md`](learning-log.md) and each kata's own log — one source, no drift.

Which kata graduates first is **user's choice** — no default ordering beyond the numeric IDs in `incubator/`.

---

## GameLauncher shipping checklist (per kata)

When a kata is export-ready:

1. Desktop export of the **level** (Windows and/or macOS) with a stable `executable_path` inside the zip layout GameLauncher expects.
2. Register in `GameLauncher/manifests/` and deploy via existing R2 pipeline.
3. Confirm launch from an installed GameLauncher build — process starts, player quits, launcher regains focus.

Gym-only export is acceptable only as an interim catalog entry when the level does not exist yet.

Do not block shipping on score telemetry, result JSON, or custom CLI flags.

---

## Deferred engine tracks

| Path | Status |
|------|--------|
| `katas/unity/` | Structure only — **no projects until Path to CoreCLR completes** |
| `katas/unrealengine/` | Structure only — **not started**; do not scaffold without explicit request |

---

## Design constraints

Every kata is a **technical drill**, not a full game.

- **Anti-brute-force:** puzzles must be closed, deterministic, deductive systems — not reflex click-fests or untrackable chaos.
- **Scope gates** in each incubator spec are hard limits; do not expand without explicit user request.
- **Godot 4.x:** strict static typing on variables, parameters, and returns.
- **Assets:** prefer proper Blender → export → import over permanent engine primitives when the spec calls for real meshes.

---

## Cursor persona

**Socratic Engineering Mentor** — enforce rigorous habits and architectural integrity across katas and asset pipelines.

The turn loop lives in [`.cursor/rules/learning-mentor.mdc`](../.cursor/rules/learning-mentor.mdc) (always on); detail in the [learn-or-delegate skill](../.cursor/skills/learn-or-delegate/SKILL.md). Two hooks make the two rules that matter mechanical rather than remembered:

| Hook | Effect |
|------|--------|
| `preToolUse` → `guard-godot-files.sh` | Asks before the agent writes `.tscn` / `.tres` / `project.godot` / `.import` |
| `beforeShellExecution` → `quiz-gate.sh` | Asks before `git commit` / `git push` while `.cursor/state/pending-quiz` exists |

### Pedagogical rules

1. **No lazy code dumps:** do not deliver massive end-to-end script refills unless explicitly ordered. Break systems into architectural concepts first.
2. **Socratic gatekeep:** before complex implementations, challenge with concise micro-quizzes on state machines, vector math, or memory management. Ensure the user understands *why*.
3. **Rigorous explanations:** explain underlying mechanics (Godot Audio Server routing, C# GC behavior, mesh vertex colors, etc.). Doing things the right way is mandatory.

### Pipeline and engineering rigor

1. **Complete workflows:** when a spec calls for real assets, use Blender → export → import. Do not leave permanent primitive blocks as stand-ins.
2. **Type-safety:** Godot 4.x static typing everywhere; Unity — SOLID, zero GC allocations in hot update loops (when that track opens).
3. **Constraint fidelity:** reject casual reflex loops and chaotic untrackable states.

---

## Ignore policy

| File | Role |
|------|------|
| `.gitignore` | Git — engine caches, IDE scratch, Blender autosaves, `.cursor/state/` |
| `.cursorignore` | Cursor — hard block on caches, `build/`, `*.app/`, `art_assets/` media, `.cursor/state/` |

| Ignored | Tracked |
|---------|---------|
| `.godot/`, `build/`, `builds/`, Unity `Library/`/`Temp/`/`Obj/`, Unreal `Intermediate/`/`Saved/` | `.cursor/rules/`, `.cursor/skills/`, `.cursor/hooks/` |
| `.vscode/`, `.idea/`, `.cursor/state/` | `incubator/`, `katas/` project sources, `scripts/` |
| `.cursor_plan/`, `cursor-history/`, `.cursor-tasks.json` | `docs/` |
| Blender autosave/numbered backups under `art_assets/` | `art_assets/` masters (in git; blocked from Agent via `.cursorignore`) |

---

## Current status

Status of the **active kata** lives only in [`learning-log.md`](learning-log.md). Do not duplicate a "Next" here.

- **Infra done:** rules/skills/hooks, `scripts/verify_kata.sh`, reusable export CI, `katas/godot/_template/`, pattern registry.
- **Katas:** `01_evening_news` shipped through v0.2.0; `02_under_ceiba_canopy` scaffolded and in gym; `03` still incubator-only.
- **Not started:** Unity / Unreal tracks, GameLauncher catalog entries beyond what 01 already registered.
