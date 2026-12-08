# PSX & Horror 3D Shaders Essentials (Godot 4)

A free, open-source (**MIT**) starter collection of **5 WebGL2-safe Godot 4 shaders** and **15 ready-to-use `.tres` `ShaderMaterial` presets** designed for PS1-era retro 3D, analog horror, and Compatibility/WebGL2 projects.

![PSX & Horror 3D Shaders Essentials Preview](assets/preview_16x9.png)

## Included Shaders & Presets (`addons/psx_horror_shaders_essentials/`)

### 3D Spatial Shaders (`Shaders/Spatial/`)
1. **`psx_vertex_snap.gdshader`** — Screen-grid integer vertex snapping & polygon jitter (`Subtle`, `Authentic PS1`, `Extreme Wobble`)
2. **`psx_affine_lit.gdshader`** — Perspective-incorrect PS1 affine texture warp paired with horror distance fog (`Mild Warp`, `Classic Horror`, `Dense Abyss`)

### Post-FX Overlays (`Shaders/PostFX/`) — WebGL2 Compatibility Safe
3. **`post_ps1_ordered_dither.gdshader`** — Pure-math `4x4` ordered Bayer dithering & color bit quantization without dynamic GLSL arrays (`Subtle 6-Bit`, `True PS1 RGB555`, `Crushed 3-Bit`)
4. **`post_vhs_tracking_cam.gdshader`** — Analog camcorder horizontal tracking wobble, scanlines, RGB chroma bleed & film grain (`Home Cam 1998`, `Corrupted Tape`, `Bad Tracking`)

### Sky Shader (`Shaders/Sky/`)
5. **`sky_psx_bloodmoon_void.gdshader`** — Banded PS1 night sky with glowing crimson moon & horizon haze (`Midnight Blue`, `Blood Eclipse`, `Toxic Void`)

## Quick Installation
1. Copy `addons/psx_horror_shaders_essentials/` into your Godot 4.3+ project's `addons/` folder (or install directly from Godot **AssetLib / Godot Asset Store**).
2. Drag any `.tres` preset from `addons/psx_horror_shaders_essentials/Presets/` onto:
   - a `MeshInstance3D` **Material Override** (`Spatial` presets),
   - a full-screen `ColorRect` **Material** with `Mouse -> Filter: Ignore` (`PostFX` presets), or
   - a `WorldEnvironment` `Sky` **Sky Material** (`Sky` presets).
3. Tested on **Godot 4.3** & **Godot 4.7.2** (`Compatibility` / HTML5 WebGL2, `Mobile`, and `Forward+`).

## Shader Parameter Reference

| Shader | Key Uniforms | Default / Range |
| :--- | :--- | :--- |
| `psx_vertex_snap.gdshader` | `snap_resolution`, `jitter_strength`, `roughness_val`, `use_texture`, `base_color`, `albedo_tex` | `snap_resolution`: `160.0` (`32–480`), `jitter_strength`: `1.0` (`0–1`) |
| `psx_affine_lit.gdshader` | `affine_strength`, `snap_res`, `fog_density`, `tint_color`, `fog_color` | `affine_strength`: `0.85` (`0–1`), `snap_res`: `160.0` (`48–360`), `fog_density`: `0.09` (`0–0.35`) |
| `post_ps1_ordered_dither.gdshader` | `color_steps`, `dither_strength`, `pixel_scale` | `color_steps`: `8.0` (`3–32`), `dither_strength`: `1.0` (`0–1`), `pixel_scale`: `3.0` (`1–6`) |
| `post_vhs_tracking_cam.gdshader` | `strength`, `warp_amt` | `strength`: `0.85` (`0–1`), `warp_amt`: `0.014` (`0–0.04`) |
| `sky_psx_bloodmoon_void.gdshader` | `sky_top`, `horizon_col`, `moon_col`, `bands` | `bands`: `12.0` (`4–32`) |

> **Stacking Tip:** For authentic 1998 horror camcorder visuals, place `ColorRect` overlays inside a `CanvasLayer` and combine `post_ps1_ordered_dither` under `post_vhs_tracking_cam` using `BackBufferCopy` between layers.

## License & Transparency
- Licensed under the **MIT License** (`LICENSE`) — free for personal and commercial Godot projects.
- **AI Disclosure:** Shaders and preview artwork were created with AI assistance and manually audited/tested in Godot 4.3 and 4.7.2.

---

## Companion Packs & Full Shader Suites by SK Circuit Lab
Looking to expand your PSX / retro horror project? Explore our companion asset packs on itch.io:

- **[Godot 4 3D PSX & Horror Shaders Pack (24 Shaders · 72 Presets)](https://skcircuitlab.itch.io/godot-4-3d-psx-horror-shaders-pack)** — Expands this 5-shader starter with CCTV/bodycam feeds, CRT security monitors, volumetric flashlight cones, stalker silhouettes, sanity hallucination Post-FX, blood wetness, rain window streaks, horror depth fog, and more WebGL2-safe shaders.
- **[PSX Survival Horror Weapons, FP Arms & Pickups](https://skcircuitlab.itch.io/psx-survival-horror-weapons-fp-arms-and-pickups)** — Low-poly first-person weapons, rigged arms, and horror inventory pickups.
- **[PSX Survival Horror Cursed Ward & Stalker Kit](https://skcircuitlab.itch.io/psx-survival-horror-cursed-ward-stalker-kit-blend-fbx-glb)** — Modular horror hospital environments and stalker monster models (`.blend` / `.fbx` / `.glb`).
- **[PSX Horror Dungeon Synth Adaptive Music Vault](https://skcircuitlab.itch.io/psx-horror-dungeon-synth-adaptive-music-vault-wav-ogg-mp3-godot-4)** — Loopable retro horror tracks and Godot 4 adaptive audio stems.
- **[The 100 Essential Godot 4 Shaders VFX Suite](https://skcircuitlab.itch.io/the-100-essential-godot-4-shaders-vfx-suite)** — 100 Godot 4 shaders & VFX presets for sprites, UI, dissolve, CRT, and stylized effects.
- **Full Studio Catalog:** https://skcircuitlab.itch.io/
