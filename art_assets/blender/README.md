# Blender toolchain

**Pinned version:** Blender **5.1.2** (5.x line).

When guiding or troubleshooting in this repo, use **5.1 / 5.x** documentation — not 4.5 LTS.

| Resource | URL |
|----------|-----|
| Manual (5.1) | https://docs.blender.org/manual/en/5.1/ |
| glTF export | https://docs.blender.org/manual/en/5.1/addons/import_export/scene_gltf2.html |
| Release notes | https://developer.blender.org/docs/release_notes/5.1/ |

## Export convention (Godot katas)

- Masters: `art_assets/blender/<kata_id>/*.blend`
- Exports: `art_assets/blender/<kata_id>/exports/*.glb`
- Import into kata project (e.g. `katas/godot/01_evening_news/art/`) — manual `.glb` export preferred over Godot live `.blend` import.

## Per-kata layout

```text
art_assets/blender/01_evening_news/
  crt.blend
  room.blend
  exports/
    crt.glb
    room.glb
```
