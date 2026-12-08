# PSX & Horror 3D Shaders Essentials (Godot 4)

A free, open-source (**MIT**) starter collection of **5 WebGL2-safe Godot 4 shaders** and **15 ready-to-use `.tres` `ShaderMaterial` presets** designed for PS1-era retro 3D, analog horror, and Compatibility/WebGL2 projects.

![PSX & Horror 3D Shaders Essentials Preview](assets/preview_16x9.png)

## Included Shaders & Presets (`addons/psx_horror_shaders_essentials/`)

### 3D Spatial Shaders (`Shaders/Spatial/`)
1. **`psx_vertex_snap.gdshader`** — Authentic screen-grid vertex snapping & polygon jitter (`Subtle`, `Authentic PS1`, `Extreme Wobble`)
2. **`psx_affine_lit.gdshader`** — Perspective-incorrect PS1 affine texture warp + horror distance fog (`Mild Warp`, `Classic Horror`, `Dense Abyss`)

### Post-FX Overlays (`Shaders/PostFX/`) — WebGL2 Compatibility Safe
3. **`post_ps1_ordered_dither.gdshader`** — Pure-math `4x4` ordered Bayer dithering & color bit quantization (`Subtle 6-Bit`, `True PS1 RGB555`, `Crushed 3-Bit`)
4. **`post_vhs_tracking_cam.gdshader`** — Analog camcorder tracking bar warp, chroma bleed, scanlines & film grain (`Home Cam 1998`, `Corrupted Tape`, `Bad Tracking`)

### Sky Shader (`Shaders/Sky/`)
5. **`sky_psx_bloodmoon_void.gdshader`** — Banded PS1 night sky with glowing crimson moon & horizon haze (`Midnight Blue`, `Blood Eclipse`, `Toxic Void`)

## Quick Installation
1. Copy `addons/psx_horror_shaders_essentials/` into your Godot 4.3+ project's `addons/` folder (or install directly from Godot **AssetLib / Godot Asset Store**).
2. Drag any `.tres` preset from `addons/psx_horror_shaders_essentials/Presets/` onto:
   - a `MeshInstance3D` **Material Override** (`Spatial` presets),
   - a full-screen `ColorRect` **Material** (`PostFX` presets), or
   - a `WorldEnvironment` `Sky` **Sky Material** (`Sky` presets).
3. Tested on **Godot 4.3** & **Godot 4.7.2** (`Compatibility` / HTML5 WebGL2, `Mobile`, and `Forward+`).

---

Created by **SK Circuit Lab** — More Godot 4 3D kits, shaders, and retro audio tools: https://skcircuitlab.itch.io/
