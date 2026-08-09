# Learning log — 01 Evening News

**Next:** v0.3.0 — not started (Phase 2 narrative re-tune candidate); ship when ready (tag `evening_news-v0.3.0`, CI export, GameLauncher catalog). Or stay on kata 02.

## Done (current)

| Area | State |
|------|--------|
| Ship v0.1.0 / v0.2.0 | GameLauncher catalog; CI export; project version **0.3.0** post-release |
| Level MVP | `room.tscn` + Subsystem B (detune, win, 5s → boot) + Subsystem C art/lighting |
| Gym + component API | `crt.tscn` get/set fraction; thin `dsp_bench` wrapper; 3D knobs |

## Near future (not blocking)

- Narrative re-tune trigger (Phase 2).
- **Knob turn SFX (polish):** Gear-Click-like ticks while dragging 3D knobs; spatial on knob mesh; must not fight the Bench DSP chain.

## Decisions (still in force)

- Reusable `crt.tscn`; gym = thin wrapper; component API (get/set fraction).
- Live scrubbing is the level loop; Subsystem B = deviation on enter + win validation.
- Blender 5.1.x for Subsystem C — use the [5.1 manual](https://docs.blender.org/manual/en/5.1/).
- Art pipeline: `.blend` in `art_assets/`; export `.glb` once into the kata `art/`.

## Quiz signal

- T-range-init, T-node-infer, T-ship-exit, T-static-vs-autoload
- Bus = isolated FX chain; `get_bus_effect()` type hint; gym pull-init (no push from CRT)
- Emission ≠ Glow; Editable Children; Albedo Color multiplies texture; UV stretch vs island aspect

<details>
<summary>Archive — earlier milestones (v0.1 scaffolding detail)</summary>

### Done history

| Area | State |
|------|--------|
| Boot + gym | boot → gym; `crt.tscn` in `dsp_bench.tscn` (camera gym-only) |
| Audio | `Bench` → Amplify → BandPass → Panner |
| CRT + DSP | `class_name Crt`; bus FX + `SPANS` map/unmap |
| Gym UI | `CanvasLayer` sliders; pull init |
| 3D knobs | `knob.tscn`; drag → fraction → CRT |
| Subsystem C | `crt.glb` / `room.glb`; Poly Haven PBR; WorldEnvironment + glow |

### Decision history

- Gate 1 revised: live scrubbing, not pre-set lockout.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain.
- Materials: textures from Poly Haven 1K ZIP; `art/textures/ATTRIBUTION.md`.
- Room UVs: per visible face; apply scale before unwrap.

### Quiz signal history

- Slider init: bus FX source of truth; `_unmap_range` mirrors `_map_range`.
- `$NodePath` → `Node`; typed `@onready` via `class_name`.
- glTF Apply Modifiers bakes bevel; fix Blender source, not export toggles.
- Blender Z-up → Godot Y-up via exporter **+Y Up**.

</details>

---

*Append: milestone, commit, quiz gap, kata-specific decision only. Keep the open sections under ~100 lines; archive older detail.*
