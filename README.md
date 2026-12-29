# PaperMono-Lite Minimal Reversible Case (v3)

Parametric OpenSCAD snap-on cover for the **M5Stack PaperMono-Lite (SKU C153-Lite)**, inspired by the slim lip-and-corner-clip concept of the **EEGOREAD A4 minimal case** by MarcusWatts on Printables.

The cover is fully reversible: it clips over the back while reading with the screen exposed, or over the front for carry/protection with the screen covered. It keeps the PaperMono-Lite's controls and USB-C accessible in either orientation.

**v3** keeps the v2 fit and retention, removes the debossed “Paper / Mono” wordmark and grip dimples, and adds comfortable 45° chamfers on both the front plate edge and the back rim.

The v3 model and all preview images are generated with [standard OpenSCAD](https://openscad.org/) 2021.01. See [Rebuild the STL and preview images](#rebuild-the-stl-and-preview-images) for the exact commands.

![PaperMono-Lite v3 exterior cover](v3/preview_closed.png)

## Project scope

**In scope**

- A slim, reversible snap-fit cover for the M5Stack PaperMono-Lite (`C153-Lite`).
- Full solid cover plate — no screen-side window.
- Two use positions:
  - **Reading:** cover on the back; screen exposed.
  - **Carry / protected:** cover on the front; screen covered, device back exposed.
- Retention using a partial `1.0 mm` lip: a full-width lip on one short edge that wraps around both bottom corners, plus L-shaped corner clips at both opposite top corners. The top short edge and long edges between the corners have no lip, so the cover can still be peeled/lifted off easily. Flexible `1.6 mm` walls and the centered right-side push notch remain.
- Access to all controls and ports in both orientations:
  - one long control-side opening clears microSD, power, LED/mic, and A/B buttons;
  - USB-C relief notches on both short edges.
- Smooth exterior: no wordmark, no grip dimples, no decorative recesses.
- Comfortable grip:
  - `2.0 mm` 45° front perimeter chamfer around the protective plate;
  - `1.4 mm` 45° back rim chamfer fed by a subtle `0.6 mm` outward rim flare over `2.0 mm` (about `16.7°` ramp), preserving a `0.8 mm` top land and keeping the main flexible wall at `1.6 mm`.
- Single rounded right-side push notch: `18 mm` wide along the non-control long edge and `4 mm` deep into the protective cover plate, cut continuously through wall, flared rim, and plate with `R3` rounded inner plan corners and `R0.8` rounded outer mouth corners. The opening exposes only the device's right bezel/edge (~`2.98 mm` clear of the active display), so the device can be pushed out without touching the screen.
- Support-free, plate-down FDM printing.

**Out of scope / notes**

- This is an independent design, not an official M5Stack accessory.
- No electronics, screen window, lanyard attachment, waterproofing, or drop-rated enclosure.
- The PaperMono-Lite has no lanyard openings; retention therefore relies on the partial chamfered lip and flexible walls.
- Fit was verified against the official dimensions and official STL mesh, not yet against a physical print. Print one and tune `side_clearance` / `depth_clearance` if your printer needs it.
- Only **v3** is documented in this README; v1 and v2 remain in the repository unchanged for history.

## Renders (v3)

Preview images are standard OpenSCAD renders produced from `v3/preview.scad`, which adds a simplified, non-printable device proxy to the printable cover STL. Regenerate all of them with `sh v3/render_previews.sh`.

| Reading orientation | Carry / protected orientation |
| --- | --- |
| <img src="v3/preview_front.png" alt="Cover on the back with the screen exposed" width="420"> | <img src="v3/preview_protected.png" alt="Cover on the front with the device back exposed" width="420"> |
| Cover on the back; screen and controls exposed. | Cover on the front; screen protected, device back exposed. |

| Cover interior | Plain exterior plate |
| --- | --- |
| <img src="v3/preview_cover_inside.png" alt="Inside of the cover showing the cavity, partial lip with corner wraps, notches and flared chamfered rim" width="420"> | <img src="v3/preview_closed.png" alt="Smooth exterior plate with broad front perimeter chamfer" width="420"> |
| Cavity, short-edge lip with wrapped bottom corners, top-left/top-right corner clips, control opening, USB-C reliefs, finger notch, and flared back rim. | Smooth front plate with a `2.0 mm` comfort chamfer around the perimeter, plain face, and continuous rounded push notch. |

## Device data used

| Item | Value |
| --- | --- |
| Device | M5Stack PaperMono-Lite, SKU `C153-Lite` |
| Body dimensions (from M5Stack PDF) | `61 × 101 × 8 mm` |
| Button protrusion | `1 mm` |
| Body corner radius | `4-R2` |
| Flat front/back faces (official STL) | `60 × 100 mm` |
| Front panel | `59 × 99 mm`, `4-R3` corners |
| Active display area | `50.84 × 86.4 mm` |
| Active display offset | `4.89 mm` from the device bottom body edge (large top bezel: `9.71 mm`) |

Official STL coordinates were used for control, microSD, LED/mic, button, and USB-C locations.

## Case specification (v3)

| Feature | Value |
| --- | --- |
| Overall size (`W × L × H`, including back rim flare) | `66.0 × 106.0 × 11.75 mm` |
| Base outer envelope (before `0.6 mm` rim flare) | `64.8 × 104.8 mm` |
| Cover plate thickness | `1.8 mm` |
| Inner cavity | `61.6 × 101.6 mm`, `R2.5` |
| Side clearance | `0.30 mm` per side |
| Axial depth clearance | `0.35 mm` (clears the device R0.5 face-edge fillet by ~`0.10 mm`) |
| Perimeter wall | `1.6 mm` flexible wall from `z = 2.0` to `z = 8.35 mm`; flares outward to `2.2 mm` at the back rim peak so the `0.8 mm` top land is preserved |
| Front exterior | Plain solid plate; `2.0 mm` 45° perimeter chamfer; flat front face `60.8 × 100.8 mm` (`R4` corners) |
| Back rim | `0.6 mm` outward flare ramped over `2.0 mm` (starts `z = 8.35`, peaks at `z = 10.35`), then `1.4 mm` 45° chamfer to the top; `0.8 mm` flat top land |
| Retention lip zones | Full-width bottom short-edge lip with rounded wraps around both bottom corners + L-shaped clips at both top-left and top-right corners |
| Corner clip lengths | Top-right: `12 mm` legs; top-left: shorter arms (`5.5 mm` along top, `6.6 mm` down left) to clear the USB-C relief and control opening |
| Open perimeter | No inward lip on the top short edge between corners or on either long edge between corners; top opening matches the cavity footprint (`61.6 × 101.6 mm`, `R2.5`) |
| Retaining lip overlap | `1.0 mm` onto the `60 × 100 mm` face (in the retained zones only) |
| Retaining lip height | `1.6 mm` from lip plane to top (`1.95 mm` total above device face at `0.35 mm` axial clearance) |
| Lip opening | `58.0 × 98.0 mm`, `R3.0`, used only within the retained zones |
| Lip profile | Full 45° underside chamfer across the whole lip width (1.8 mm run / 1.8 mm rise; no horizontal shelf) + `0.60 mm` top lead-in chamfer; positioned to clear the device R0.5 fillet by ~`0.10 mm` |
| Outer corners | `R6.0 mm` (base envelope) |
| Control-side opening | `87.6 mm` long (device Y `6.7–94.3 mm`), full height through the wall and flared rim |
| USB-C reliefs | One on each short edge, rounded, aligned to the official STL, through the wall and flared rim |
| Right-side push notch | Single continuous vertical rounded cut through wall, flared rim, and plate: `18 mm` wide along the non-control long edge × `4 mm` deep into the plate, `R3.0` rounded inner plan corners + `R0.8` rounded outer mouth corners; `~2.98 mm` clear of the active display, exposing only the device right bezel/edge for pushing it out |
| Corner-relief slits | Removed; the partial lip provides the removal flex |
| Exterior decoration | None — no wordmark, no grip dimples |
| Print-ready STL | `v3/paper_mono_lite_case.stl` |

The cover remains reversible even though the retention lip is asymmetric. The control opening, USB-C reliefs on both short edges, finger notch, and outer outline work after turning the cover 180°; the full lip and both corner clips swap short edges, and the clips remain clear of the control opening and USB-C relief in either orientation.

- **Reading:** cover on the back; screen exposed.
- **Carry / protected:** cover on the front; screen covered, device back exposed.
- To flip, remove the cover, turn it 180° about the device's short (width) axis, and clip it back on.
- The exterior plate is plain in both orientations.

## Printing

- Print with the cover plate face down (`z = 0` on the build plate).
- Suggested: `0.2 mm` layers, 4 walls / 3–4 perimeters, no supports.
- First-layer footprint is `60.8 × 100.8 mm` (the front face inside the `2.0 mm` perimeter chamfer), leaving ample bed contact.
- The `2.0 mm` front chamfer, the `16.7°` back-rim ramp, and the `1.4 mm` back-rim chamfer are all support-free: outward expansions stay at or below 45° from vertical, and the back chamfer narrows upward.
- The partial lip underside is a full 45° chamfer over its whole `1.8 mm` width (wall root to inner edge), with no horizontal overhang shelf. The `0.35 mm` axial clearance positions it to clear the device's `R0.5` face-edge fillet by about `0.10 mm` without intruding into the body cavity.
- The top lead-in chamfer is `0.60 mm`.
- Inner/outer wall order helps the 45° lip chamfer start cleanly from the wall.
- The exterior is plain, so there are no wordmark strokes or dimple bridges to print or clean up.
- Main tuning parameters are at the top of `v3/paper_mono_lite_case.scad`:
  - `side_clearance` (`0.30 mm` default)
  - `depth_clearance` (`0.35 mm` default; clears the device R0.5 edge fillet)
  - `lip_overlap` (`1.0 mm` default)
  - `front_chamfer` (`2.0 mm` default)
  - `back_rim_flare` (`0.6 mm` default), `back_rim_ramp` (`2.0 mm` default), `back_top_land` (`0.8 mm` default)

## Files

| Path | Purpose |
| --- | --- |
| `v3/paper_mono_lite_case.scad` | Main parametric OpenSCAD model |
| `v3/paper_mono_lite_case.stl` | Print-ready STL mesh |
| `v3/preview.scad` | Non-printable OpenSCAD preview scene (imports the STL, adds device proxy) |
| `v3/render_previews.sh` | Rebuilds the STL and regenerates all preview PNGs with OpenSCAD |
| `v3/preview_closed.png` | Plain exterior plate render |
| `v3/preview_front.png` | Reading-orientation render |
| `v3/preview_protected.png` | Carry/protected-orientation render |
| `v3/preview_cover_inside.png` | Cover interior render |
| `v1/`, `v2/` | Earlier versions retained for history; not documented here |

### Rebuild the STL and preview images

Requirements: **OpenSCAD 2021.01 or newer**. PNG export requires an OpenGL/GLX display; on a normal desktop just run the commands below. On headless Linux, run them under an X server with GLX software rendering (for example `xvfb-run -a ...`; if your Xvfb lacks GLX, use an Xorg dummy driver with Mesa llvmpipe).

#### Generate the STL

From the repository root:

```sh
openscad -o v3/paper_mono_lite_case.stl v3/paper_mono_lite_case.scad
```

Or open `v3/paper_mono_lite_case.scad` in the OpenSCAD GUI, render it, and export the STL.

#### Generate all preview images

The preview script builds the STL first, then regenerates every preview PNG from the repository contents using standard OpenSCAD:

```sh
sh v3/render_previews.sh
```

If `openscad` is not on `PATH`, point the script at it:

```sh
OPENSCAD=/path/to/openscad sh v3/render_previews.sh
```

On a headless Linux machine:

```sh
xvfb-run -a sh v3/render_previews.sh
```

The script uses `v3/preview.scad`, which imports the printable STL and adds a simplified non-printable device proxy. It runs OpenSCAD in preview mode so `color()` is preserved and rendering is fast. Neither the proxy nor the preview labels are part of the printable model.

Images generated by the script (`--imgsize=1200,900 --colorscheme=Tomorrow`):

| Output image | `preview_scene` | Camera / projection |
| --- | --- | --- |
| `preview_closed.png` | `0` | Orthographic, `32.4,52.4,0,180,0,0,200`, `--viewall --autocenter` |
| `preview_front.png` | `2` | Perspective, `32.4,52.4,6,60,0,-30,180`, `--viewall --autocenter` |
| `preview_protected.png` | `3` | Perspective, `32.4,52.4,6,60,0,-30,180`, `--viewall --autocenter` |
| `preview_cover_inside.png` | `1` | Perspective, `32.4,52.4,6,55,0,25,180`, `--viewall --autocenter` |

For example, to render a single view directly from the repo root:

```sh
openscad -o v3/preview_front.png -D preview_scene=2 \
  --imgsize=1200,900 --colorscheme=Tomorrow \
  --camera=32.4,52.4,6,60,0,-30,180 --viewall --autocenter \
  v3/preview.scad
```

`preview_scene` values: `0` exterior cover, `1` cover interior, `2` reading orientation (cover on the back, screen exposed), `3` carry/protected orientation (cover on the front, device back exposed). Set `preview_scene` with `-D`; the STL must exist before rendering `preview.scad`.

## Verification notes

- Generated STL verified as one connected solid, `3440` triangles, volume `15,123.44 mm³`.
- STL bounding box: `66.0 × 106.0 × 11.75 mm` (base envelope `64.8 × 104.8 mm` plus the `0.6 mm` rim flare all around; `Z = 0…11.75 mm`).
- First-layer contact footprint verified `60.8 × 100.8 mm` at `z = 0` (`R4` corners).
- Front `2.0 mm` 45° chamfer verified: the outer envelope expands from the `60.8 × 100.8 mm` flat face at `z = 0` to the full `64.8 × 104.8 mm` envelope at `z = 2.0`; the inner cavity and `1.6 mm` walls above it are unchanged; wall thickness at the cavity floor is `1.4 mm`.
- Back rim verified: wall stays at `1.6 mm` through `z = 8.35 mm`; the flare ramps outward `0.6 mm` over `2.0 mm` (`16.7°`) to `66.0 × 106.0 mm` at `z = 10.35 mm`; the `1.4 mm` 45° chamfer then narrows to `63.2 × 103.2 mm` at `z = 11.75 mm`, leaving the `0.8 mm` flat top land.
- Plain exterior verified: no wordmark or grip dimples remain; the former dimple positions and plate center are solid material.
- Retention lip presence/absence, cavity, control opening, USB-C reliefs, right-side push notch, and corner clips sampled successfully and match v2 where unchanged.
- Right-side push notch verified as one continuous rounded vertical cut through the wall, flared rim, and plate: `18 mm` wide, `4 mm` deep with `R3` inner corners and `R0.8` rounded outer mouth corners, no wall/plate step or overhang, solid plate beyond the inner boundary, and `2.98 mm` clear of the active display edge in both orientations.
- Printability check: front chamfer `45°`, back-rim ramp `16.7°`, back chamfer narrows upward, lip underside `45°`; no overhang exceeds 45°.
- The lip plane was checked against the device's `R0.5` face-edge fillet from the official STL; at `0.35 mm` axial clearance the minimum fillet clearance is about `0.10 mm` (positive, no interference).
- STL and all preview images were regenerated with standard OpenSCAD 2021.01 by running `v3/render_previews.sh` successfully.
- Fit is derived from M5Stack's published dimensions and official device STL; a physical test print has not yet been performed.
- Preview renders use the simplified device proxy in `v3/preview.scad`; it is not included in the printable model.

## Sources and links

### Reference design

- [EEGOREAD A4 minimal case by MarcusWatts — Printables model 1970639](https://www.printables.com/model/1970639-eegoread-a4-minimal-case)  
  Used as the concept reference for the slim reversible lip/corner-clip cover. The Printables page may reject automated requests; open it in a browser if a fetch returns HTTP 403.

### Device references

- [M5Stack PaperMono-Lite documentation (SKU C153-Lite)](https://docs.m5stack.com/en/core/PaperMono-Lite)
- [PaperMono-Lite model-size drawing — PDF](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1268/C153-Lite_PaperMono-Lite_model_size.pdf)
- [PaperMono-Lite model-size drawing — PNG](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1268/C153-Lite_PaperMono-Lite_model_size_page_01.png)
- [Official M5Stack PaperMono-Lite hardware files and `PaperMono-Lite.stl`](https://github.com/m5stack/M5_Hardware/tree/master/Products/C153-Lite_PaperMono-Lite/Structures)

### Tools

- [OpenSCAD](https://openscad.org/)
- [OpenSCAD 2021.01 Linux AppImage used to generate the STL and preview images](https://files.openscad.org/OpenSCAD-2021.01-x86_64.AppImage)
