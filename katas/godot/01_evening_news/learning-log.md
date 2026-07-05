# Learning log — 01 Evening News

**Next:** level deviation init + win detection (Subsystem B)

## Done

| Area | State |
|------|--------|
| Boot + gym | boot → gym; `crt.tscn` instanced in `dsp_bench.tscn` (camera gym-only) |
| Audio | `audio/` + attribution; `Bench` → Amplify → BandPass → Panner; default bus layout in project |
| CRT + DSP | `class_name Crt` in `scenes/components/crt/` — get/set fraction API; bus FX + `SPANS` map/unmap |
| Gym dev UI | `dsp_bench.gd` + `CanvasLayer`/`Control` sliders; pull init; wires to `Crt` setters |
| 3D knobs | Reusable `knob.tscn`; drag → fraction → CRT setters; `new_state` syncs gym sliders |

## Near future (not blocking)

- Level: random starting deviation from optimal; live scrub to converge; win/exit.

## Decisions

- Reusable `crt.tscn`; gym = thin wrapper; **component API** (get/set fraction) — gym UI does not live on CRT.
- **Gate 1 revised:** live scrubbing is the level loop; Subsystem B = deviation on enter + win validation, not pre-set lockout.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain; type-scan helper optional later.

## Quiz signal

- Bus = isolated FX chain.
- `get_bus_effect()` → type hint for autocomplete.
- Slider init: bus FX = source of truth; `_unmap_range` mirrors `_map_range`.
- `Range.value =` in script emits `value_changed`; init uses `set_value_no_signal`.
- `$NodePath` infers `Node`; `class_name Crt` + typed `@onready` for gym wiring.
- Component API: gym pull-init in `_ready()`; no push signal from child CRT.

---

*Append: milestone, commit, quiz gap, kata-specific decision only.*
