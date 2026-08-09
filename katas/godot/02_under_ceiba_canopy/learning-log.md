# Learning log — 02 Under Ceiba Canopy

**Next:** gym — Path replay (Subsystem A)

## Done

| Area | State |
|------|--------|
| Incubator spec | Graduated — gym yes, 3 stations, Phase 1 MVP scoped |
| Kata folder | `README.md`, layout convention documented |
| Project scaffold | Godot project; `Navigator` + `FeatureInteractor`; dev boot picker |
| Boot / gym / level | Full-screen boot; `Node2D` roots; `CanvasLayer` debug UI; ESC → `leave_scene()` |
| Production path | `run/main_scene.production` → level; export presets with `production` feature |

## Near future (not blocking)

- CI export workflow + GameLauncher catalog (v0.1.0 ship)
- Phase 2 path-draw reconstruction (incubator backlog)

## Decisions

- **Gym verdict:** yes — path, audio telemetry, and guess UI are separable stations before level composition.
- **Level gate:** no player steering during autonomous run; single exit pick only; hand-crafted paths only.
- **Compose, don't redo:** car/path rig lives in `scenes/components/`; gym wrappers stay thin.

## Quiz signal

*(append as milestones land)*

---

*Append: milestone, commit, quiz gap, kata-specific decision only.*
