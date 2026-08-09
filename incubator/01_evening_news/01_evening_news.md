# 01: Evening News

![Concept Render](render.jpeg)

### 🎯 The Hook
* **Core Loop:** The player interacts with 3D UI controls to manipulate audio panning and frequency filters, stripping away thick, harsh static to cleanly tune into a hidden television transmission.
* **Aesthetic/Vibe:** Late-night analog isolation. A warm, glowing CRT screen sitting in a dark room, focusing heavily on tactile hardware feedback and atmospheric tension.

### 🎬 The Payoff
* **The Hook-Execution:** The high-friction noise floor smoothly melts away into a crystal-clear, stable audio stream, providing a highly satisfying sensory transition the moment the signal aligns.
* **The Exit State:** Once the transmission is perfectly resolved, a clean exit handshake path opens up, allowing a seamless drop back into the GameLauncher interface.

### 🛠️ The Tech Drill (Underlying Lessons)
* **Engine Target:** Godot 4.x
* **Subsystem A (Audio Server DSP):** Real-time audio bus manipulation using built-in Godot effects. Dynamically modulating an `AudioEffectAmplify` (for noise floor mapping), an `AudioEffectBandPassFilter`, and an `AudioEffectPanner` tied directly to the physical rotation calculations of the 3D knobs.
* **Subsystem B (Deviation Init + Win Validation):** On level entry, apply **random bounded offsets** to the three bus parameters away from a fixed **optimal** coordinate. The player **live-scrubs** knobs (same tactile loop as real analog tuning) until current fractions match optimal within tolerance — then trigger payoff and exit. Separates **target state** (ideal) from **starting state** (deviated) and validates convergence at runtime.
* **Subsystem C (Blender-to-Engine Pipeline):** Working through a clean `.gltf`/`.glb` material derivation export loop from Blender into Godot 4, establishing a reusable workflow for high-end static mesh assets.

### 🏋️ Gym (optional dev station)

* **Gym verdict:** thin
* **Stations:**
  * **DSP bench** — Subsystem A: knobs drive amplify, band-pass, and panner on a live static feed; hear the filter chain respond in real time.
  * **Asset check** (optional) — Subsystem C: CRT and room meshes from Blender; verify import, materials, and scale only.
* **Gym rules:** No win/exit state; ideal target and live fractions may show in a debug readout; knobs always scrub freely for calibration.

### 🎮 Level (Phase 1 MVP)

* **Level scope:** One coherent tuning puzzle — the hook, payoff, and exit state above.
* **Uses gym work:** Same instanced CRT component and bus graph; level adds Subsystem B (deviation on enter, win when tuned back).

* **Core Focus:** Live knob scrubbing in the room, deviation initialization on `_ready`, proximity/win detection against one optimal coordinate.
* **Static Presentation:** CRT and room as static Blender exports; un-rigged.
* **Single optimal target:** Exactly one ideal frequency-and-panning coordinate to converge on; each level enter randomizes **starting** knob/bus values away from that target (bounded offsets).

### 🚧 Scope Gates

* **Gate 1:** Live scrubbing **is** the level loop — no separate pre-set-only config phase or locked knobs in MVP.
* **Gate 2:** No animation or rigged characters in Phase 1.
* **Gate 3:** One fixed optimal target; procedural **starting deviation** per enter is allowed — do not change the optimal coordinate or generate a new target each run in Phase 1.

---

## 📡 Future Expansions (Backlog)
If this kata is revisited to layer on advanced engine subsystems, the architectural upgrade path is:
* **Phase 2 (Narrative Re-tune Trigger):** In-world event disrupts the signal (e.g. a kid outside kicks a ball through the window; it hits the TV and knocks the antenna) — static returns, knobs are offset again, player re-tunes for a replay loop.
* **Polish — knob turn SFX:** Dynamic Gear-Click-like mechanical ticks while the player drags CRT knobs; tick rate follows turn speed; volume (and/or pitch) may scale with drag velocity. Spatial feedback separate from the Bench DSP chain.
* **Phase 3 (Dynamic Scaling):** Shift from one optimal coordinate to multi-tier or progressive signal degradation between re-tune events.
* **Phase 4 (Physicalized UI):** Swap basic raycast clicking for full physics-based knob twisting or rigid-body interactions.
