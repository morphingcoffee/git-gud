# git-gud

A centralized sandbox repository dedicated to deliberate practice, multi-engine tinkering, and messing around with low-level subsystems.

***💡 Get good is the mindset here. This workspace is a structured arena to refine programming patterns, test performance boundaries, and build clean pipeline systems without the pressure of a full production release.***


## 🧬 The Core Philosophy

Every project in this repository is a self-contained **technical kata**. The goal isn't to build sprawling, feature-crept games, but to isolate specific challenges—like audio routing, complex state logic, math tricks, or custom shaders—and package them into clean micro-prototypes.

Finished exports are launched through the [GameLauncher](https://github.com/morphingcoffee/GameLauncher/releases) desktop app.


## 📊 Active Katas & Prototypes

| # | Prototype                                                                        | Engine | Technical Focus                                                                                                                                                                                                                                                                                                                              | Status |
| :--- |:---------------------------------------------------------------------------------|:-------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------| :--- |
| **01** | [`evening_news`](katas/godot/01_evening_news/) · [spec](incubator/01_evening_news/01_evening_news.md) | Godot  | Audio Server DSP, deviation init + live tuning win, Blender-to-Godot static mesh pipeline                                                                                                                                                                                                                                                                                 | ✅ Active |
| **02** | [`under_ceiba_canopy`](incubator/02_under_ceiba_canopy/02_under_ceiba_canopy.md) | Godot  | Autonomous 2D route execution (`PathFollow2D`); real-time velocity-to-audio telemetry mapping (angular velocity -> stereo panning, linear velocity -> pitch/RPM); context-based audio state triggers (banana shop pit-stop logic); click-to-verify multi-exit UI validation matrix.                                                          | 🚧 In Incubator |
| **03** | [`cathode_afterglow`](incubator/03_cathode_afterglow/03_cathode_afterglow.md)    | Godot  | 3D rigid-body projectile physics (`RigidBody3D`) via mouse drag-and-release delta vectors; timed session loops (90-second match constraint) with scoreboard state tracking; 3D spatial audio physics collision matrix (backboard, metallic rim, net swish) to facilitate blind mechanical calibration under a environmental visual blackout. | 🚧 In Incubator |


## 🏛️ Workspace Architecture

```text
incubator/     Specs and scope gates (paper only)
katas/         Runnable engine projects
  godot/       Godot 4.x katas (active)
  unity/       Reserved — no projects until Path to CoreCLR
  unrealengine/ Reserved — not started
art_assets/    Blender, textures, audio masters (engine-agnostic)
docs/          Architecture notes and changelogs
```

Agent-facing plan: [docs/PLAN.md](docs/PLAN.md).


## ⚡ How to Clone Partially (Sparse Checkouts)

As this repo grows, a standard `git clone` will download a ton of heavy binary assets and music stems you might not need at that moment. If you just want to grab a single prototype folder without pulling down gigabytes of unrelated history, use this partial clone sequence:

### 1. Grab the Metadata Only
Download the commit history and folder structures, but **zero** actual file contents:
```bash
git clone --filter=blob:none --no-checkout https://github.com/morphingcoffee/git-gud.git
cd git-gud
```


### 2. Set the Filter
Tell Git exactly which folders you want to make visible on your local machine (e.g., pulling the incubator directory and a specific kata folder):

```bash
git sparse-checkout set incubator/ katas/godot/03_cathode_afterglow
```

### 3. Pull the Trigger
Download only the specific files that match the folders you selected:

```bash
git checkout
```

_The rest of the repository stays completely virtualized, taking up 0 bytes on your drive._

<br>

---

## ⚖️ License
This repository is licensed under the Apache License 2.0.

Do whatever you want with the code—copy it, fork it, or rip out subsystems for your own projects. If you end up using something cool from here in a public release, leaving a tiny nod as outlined in the NOTICE file is appreciated.
