# Learning log — 01 Evening News

**Next:** CanvasLayer for dev sliders on gym (or 3D knobs)

## Done

| Area | State |
|------|--------|
| Boot + gym | boot → gym; `crt.tscn` instanced in `dsp_bench.tscn` (camera gym-only) |
| Audio | `audio/` + attribution; `Bench` → Amplify → BandPass → Panner |
| CRT + DSP | `crt.gd` — three 0–1 sliders → `volume_db`, `cutoff_hz`, `pan` via `_map_range` |
| Slider init | `_ready()` — `_unmap_range` syncs sliders from bus FX; `set_value_no_signal` avoids init `value_changed` |

## Near future (not blocking)

- **CanvasLayer** — dev sliders under `Node3D` work for now; move to gym `CanvasLayer` when polishing UI (Controls want 2D GUI layer, not 3D parent).
- **3D knobs** — replace sliders; rotation drives same `_map_range` paths.
- Level button; `scenes/level/`; Subsystem B.

## Decisions

- Reusable `crt.tscn`; gym = thin wrapper.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain; type-scan helper optional later.

## Quiz signal

- Bus = isolated FX chain.
- `get_bus_effect()` → type hint for autocomplete.
- Slider init: bus FX = source of truth; `_unmap_range` mirrors `_map_range`.
- `Range.value =` in script emits `value_changed`; init uses `set_value_no_signal`.
- Stale signal connections persist in `.tscn` until disconnected in editor.

---

*Append: milestone, commit, quiz gap, kata-specific decision only.*
