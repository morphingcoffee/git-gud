# Learning log — 01 Evening News

**Next:** v0.3.0 — not started (Phase 2 narrative re-tune candidate); ship when ready (tag `evening_news-v0.3.0`, CI export, GameLauncher catalog). Or switch to kata 02.

## Done

| Area | State |
|------|--------|
| Boot + gym | boot → gym; `crt.tscn` instanced in `dsp_bench.tscn` (camera gym-only) |
| Audio | `audio/` + attribution; `Bench` → Amplify → BandPass → Panner; default bus layout in project |
| CRT + DSP | `class_name Crt` in `scenes/components/crt/` — get/set fraction API; bus FX + `SPANS` map/unmap |
| Gym dev UI | `dsp_bench.gd` + `CanvasLayer`/`Control` sliders; pull init; wires to `Crt` setters |
| 3D knobs | Reusable `knob.tscn`; drag → fraction → CRT setters; `new_state` syncs gym sliders |
| Level MVP | `room.tscn` + Subsystem B: detune on enter, progress, win label, 5s → boot |
| Ship v0.1.0 | GameLauncher catalog; CI export |
| Subsystem C | `crt.blend` + `room.blend`; `crt.glb` + `room.glb` (per-face UVs); `room_floor.tres` / `room_wall.tres` (Poly Haven 1K PBR + albedo tint); surface overrides on `room` instance; `WorldEnvironment` + glow + omni + emissive screen |
| Ship v0.2.0 | GameLauncher catalog; CI export; project version bumped to **0.3.0** post-release |

## Near future (not blocking)

- Narrative re-tune trigger (Phase 2).
- **Knob turn SFX (polish):** dynamic Gear-Click-like mechanical ticks while dragging 3D knobs — click rate follows player turn speed; volume (and/or pitch) may scale with drag velocity too. Spatial on knob mesh; must not fight the Bench static/DSP chain.

## Decisions

- Reusable `crt.tscn`; gym = thin wrapper; **component API** (get/set fraction) — gym UI does not live on CRT.
- **Gate 1 revised:** live scrubbing is the level loop; Subsystem B = deviation on enter + win validation, not pre-set lockout.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain; type-scan helper optional later.
- **Blender 5.1.2** (5.x) for Subsystem C — agent/UI help must use [5.1 manual](https://docs.blender.org/manual/en/5.1/), not 4.5 LTS docs.
- **Art pipeline:** `.blend` masters in `art_assets/`; export `.glb` once to `katas/godot/…/art/` (no duplicate `exports/` copy required).
- **Lighting:** `WorldEnvironment` on level only; emission on mesh ≠ Glow — omni/glow are scene-wide, material overrides are per mesh.
- **Materials in Godot:** textures from Poly Haven 1K ZIP (Diffuse + Rough + Normal GL); Blender UV backdrop only — no shipped Blender materials. `art/textures/ATTRIBUTION.md` for credits (CC0).
- **Room UVs:** per visible face in Edit Mode (not whole-cube unwrap); finalize dimensions in edit mode + apply scale before unwrap.

## Quiz signal

- Bus = isolated FX chain.
- `get_bus_effect()` → type hint for autocomplete.
- Slider init: bus FX = source of truth; `_unmap_range` mirrors `_map_range`.
- `Range.value =` in script emits `value_changed`; init uses `set_value_no_signal`.
- `$NodePath` infers `Node`; `class_name Crt` + typed `@onready` for gym wiring.
- Component API: gym pull-init in `_ready()`; no push signal from child CRT.
- glTF: **Apply Modifiers** bakes bevel into mesh; sharp corners with export settings correct → fix **Blender source**, not re-toggle export.
- **Emission** brightens a surface; **Glow** (Environment) post-processes bloom on bright pixels.
- Blender Z-up → glTF/Godot Y-up via exporter **+Y Up** (default).
- **Editable Children:** material on `Screen` mesh only; omni still lights whole corner.
- **Albedo Color** multiplies albedo texture (tint for mood); not shine/glow/normal.
- **UV stretch** = world face aspect ≠ UV island aspect; `StandardMaterial3D` has offset/scale only — no UV rotation.

---

*Append: milestone, commit, quiz gap, kata-specific decision only.*
