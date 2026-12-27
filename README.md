# PaperMono-Lite Minimal Reversible Case (v2)

Parametric OpenSCAD snap-on cover for the **M5Stack PaperMono-Lite (SKU C153-Lite)**, inspired by the slim lip-and-corner-clip concept of the **EEGOREAD A4 minimal case** by MarcusWatts on Printables.

The cover is fully reversible: it clips over the back while reading with the screen exposed, or over the front for carry/protection with the screen covered. It keeps the PaperMono-Lite's controls and USB-C accessible in either orientation.

The v2 model has been tested with [OpenSCAD 2021.01](https://openscad.org/) and [OpenRSCAD 0.14.2](https://openrscad.com/), the fast OpenSCAD-compatible engine behind the [OpenRSCAD playground](https://openrscad.com/playground).

![PaperMono-Lite v2 exterior cover](v2/preview_closed.png)

## Project scope

**In scope**

- A slim, reversible snap-fit cover for the M5Stack PaperMono-Lite (`C153-Lite`).
- Full solid cover plate — no screen-side push-out window.
- Two use positions:
  - **Reading:** cover on the back; screen exposed.
  - **Carry / protected:** cover on the front; screen covered, device back exposed.
- Retention using a `1.0 mm` perimeter lip, flexible `1.6 mm` walls, corner-relief slits, and a finger/pry notch.
- Access to all controls and ports in both orientations:
  - one long control-side opening clears microSD, power, LED/mic, and A/B buttons;
  - USB-C relief notches on both short edges.
- Exterior finish: large debossed two-line cursive **“Paper” / “Mono”** wordmark plus two rows of five shallow grip dimples.
- Support-free, plate-down FDM printing.

**Out of scope / notes**

- This is an independent design, not an official M5Stack accessory.
- No electronics, screen window, lanyard attachment, waterproofing, or drop-rated enclosure.
- The PaperMono-Lite has no lanyard openings; retention therefore relies on the perimeter lip and flexible walls.
- Fit was verified against the official dimensions and official STL mesh, not yet against a physical print. Print one and tune `side_clearance` / `depth_clearance` if your printer needs it.
- Only **v2** is documented in this README.

## Renders (v2)

Preview images are software renders using a simplified, non-printable device proxy.

| Reading orientation | Carry / protected orientation |
| --- | --- |
| <img src="v2/preview_front.png" alt="Cover on the back with the screen exposed" width="420"> | <img src="v2/preview_protected.png" alt="Cover on the front with the device back exposed" width="420"> |
| Cover on the back; screen and controls exposed. | Cover on the front; screen protected, device back exposed. |

| Cover interior | Exterior plate |
| --- | --- |
| <img src="v2/preview_cover_inside.png" alt="Inside of the cover showing the cavity, lip, notches and relief slits" width="420"> | <img src="v2/preview_closed.png" alt="Exterior plate with Paper / Mono wordmark and grip dimples" width="420"> |
| Cavity, retaining lip, control opening, USB-C reliefs, finger notch, and corner-relief slits. | Two-line cursive wordmark and 2 × 5 grip dimples. |

<p align="center">
  <img src="v2/preview_emblem.png" alt="Close-up of the Paper / Mono cursive wordmark and grip dimples" width="620">
</p>

<p align="center"><em>Close-up of the debossed “Paper” / “Mono” wordmark and grip dimples.</em></p>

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

Official STL coordinates were used for control, microSD, LED/mic, button, and USB-C locations.

## Case specification (v2)

| Feature | Value |
| --- | --- |
| Overall size (`W × L × H`) | `64.8 × 104.8 × 11.55 mm` |
| Cover plate thickness | `1.8 mm` |
| Inner cavity | `61.6 × 101.6 mm`, `R2.5` |
| Side clearance | `0.30 mm` per side |
| Axial depth clearance | `0.15 mm` |
| Perimeter wall | `1.6 mm` |
| Retaining lip overlap | `1.0 mm` onto the `60 × 100 mm` face |
| Retaining lip height | `1.6 mm` above the device face |
| Lip opening | `58.0 × 98.0 mm`, `R3.0`, `0.6 mm` lead-in chamfer |
| Outer corners | `R6.0 mm` |
| Outer plate/lip chamfers | `0.8 mm` top and bottom |
| Control-side opening | `87.6 mm` long (device Y `6.7–94.3 mm`), full height through the lip |
| USB-C reliefs | One on each short edge, rounded, aligned to the official STL |
| Finger/pry notch | `18 mm` wide, `R4.5`, centered on the non-control long edge, cuts down to the plate |
| Corner-relief slits | `1.2 mm` wide, rounded root, on both non-control corners |
| Grip dimples | 10 total: 2 rows × 5; spherical `R2.5`, `0.5 mm` deep (`3.0 mm` surface diameter) |
| Grip dot centers | X: `-16, -8, 0, +8, +16 mm`; Y: `±33 mm` from cover center |
| Wordmark | “Paper” / “Mono” on two centered lines, Pacifico Regular, `53.0 × 45.82 mm` |
| Wordmark depth | `0.5 mm` deboss |
| Print-ready STL | `v2/paper_mono_lite_case.stl` |

The cover is deliberately symmetric top-to-bottom so that the control opening, USB-C reliefs, finger notch, and outline work after turning the cover 180°:

- **Reading:** cover on the back; screen exposed.
- **Carry / protected:** cover on the front; screen covered, device back exposed.
- To flip, remove the cover, turn it 180° about the device's short (width) axis, and clip it back on.
- The wordmark is upright when the cover is on the front; it appears rotated 180° when the cover is on the back.

## Printing

- Print with the cover plate face down (`z = 0` on the build plate).
- Suggested: `0.2 mm` layers, 4 walls / 3–4 perimeters, no supports.
- Inner/outer wall order helps the retaining-lip overhang.
- The grip dimples are `0.5 mm` deep and print as short bridges.
- Main tuning parameters are at the top of `v2/paper_mono_lite_case.scad`:
  - `side_clearance` (`0.30 mm` default)
  - `depth_clearance` (`0.15 mm` default)
  - `lip_overlap` (`1.0 mm` default)

## Files

| Path | Purpose |
| --- | --- |
| `v2/paper_mono_lite_case.scad` | Main parametric OpenSCAD model |
| `v2/paper_mono_wordmark.scad` | Generated vector outlines for the two-line Pacifico wordmark; included by the main SCAD |
| `v2/paper_mono_lite_case.stl` | Print-ready STL mesh |
| `v2/preview_closed.png` | Exterior plate render |
| `v2/preview_emblem.png` | Wordmark close-up render |
| `v2/preview_front.png` | Reading-orientation render |
| `v2/preview_protected.png` | Carry/protected-orientation render |
| `v2/preview_cover_inside.png` | Cover interior render |
| `v2/preview_cover_plate.png` | Exterior plate render without device proxy |

Keep `paper_mono_lite_case.scad` and `paper_mono_wordmark.scad` in the same folder. The wordmark is stored as flattened polygon outlines, so no font installation or external library is needed to render the SCAD.

### Rebuild the STL

Using OpenSCAD 2021.01 or newer:

```sh
openscad -o v2/paper_mono_lite_case.stl v2/paper_mono_lite_case.scad
```

Or open `v2/paper_mono_lite_case.scad` in the OpenSCAD GUI and export the STL.

OpenRSCAD 0.14.2 can also render the same model. In the [OpenRSCAD playground](https://openrscad.com/playground), load both `paper_mono_lite_case.scad` and `paper_mono_wordmark.scad` into the same project so the `include` resolves. With the OpenRSCAD desktop/CLI build, keep the two files together and run:

```sh
openrscad v2/paper_mono_lite_case.scad -o v2/paper_mono_lite_case.stl
```

## OpenRSCAD testing and image export

The v2 model was rendered with the official OpenRSCAD 0.14.2 engine (the same WASM core used by the openrscad.com playground):

- Render completed successfully with no diagnostics, warnings, or errors.
- Mesh: `10,368` triangles, `5,186` vertices.
- Bounding box: `64.8 × 104.8 × 11.55 mm`.
- Volume: `15,436.01 mm³`, matching the OpenSCAD-generated STL (`15,436.01 mm³`).

### Can image export be specified in SCAD?

Not completely. The `.scad` language does not declare the output filename, format, or raster image size; those are export/CLI settings. OpenRSCAD's headless PNG export is controlled from the command line:

```sh
openrscad v2/paper_mono_lite_case.scad -o v2/preview_openrscad.png \
  --imgsize 1200,900 --viewall
```

However, OpenRSCAD does honor **script-driven camera** variables in the `.scad` file, so the view angle and framing can be made repeatable:

```scad
$vpr = [60, 0, 30];              // camera rotation (Euler angles, degrees)
$vpt = [32.4, 52.4, 5.8];        // view target (cover center)
$vpd = 200;                       // camera distance
$vpf = 45;                        // field of view (degrees)
```

When any `$vp*` viewport variable is set in the script, OpenRSCAD uses that camera for PNG export unless `--camera` overrides it. `--imgsize W,H` still controls pixel dimensions. For animation, `--animate N` exports numbered frames (`out00000.png`, …) while sweeping `$t`.

## Verification notes

- Generated STL verified as one connected solid.
- STL bounding box: `64.8 × 104.8 × 11.55 mm`.
- Debossed wordmark strokes/counters, grip dimples, and functional Y-symmetry above the engraving layer were sampled successfully.
- Tested with OpenRSCAD 0.14.2: rendered successfully with zero diagnostics/warnings, matching bounding box and volume (`15,436.01 mm³`) against the OpenSCAD STL.
- Fit is derived from M5Stack's published dimensions and official device STL; a physical test print has not yet been performed.
- Preview renders use a simplified device proxy for visualization only; the proxy is not included in the printable model.

## Sources and links

### Reference design

- [EEGOREAD A4 minimal case by MarcusWatts — Printables model 1970639](https://www.printables.com/model/1970639-eegoread-a4-minimal-case)  
  Used as the concept reference for the slim reversible lip/corner-clip cover. The Printables page may reject automated requests; open it in a browser if a fetch returns HTTP 403.

### Device references

- [M5Stack PaperMono-Lite documentation (SKU C153-Lite)](https://docs.m5stack.com/en/core/PaperMono-Lite)
- [PaperMono-Lite model-size drawing — PDF](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1268/C153-Lite_PaperMono-Lite_model_size.pdf)
- [PaperMono-Lite model-size drawing — PNG](https://m5stack-doc.oss-cn-shenzhen.aliyuncs.com/1268/C153-Lite_PaperMono-Lite_model_size_page_01.png)
- [Official M5Stack PaperMono-Lite hardware files and `PaperMono-Lite.stl`](https://github.com/m5stack/M5_Hardware/tree/master/Products/C153-Lite_PaperMono-Lite/Structures)

### Tools and font

- [OpenSCAD](https://openscad.org/)
- [OpenSCAD 2021.01 Linux AppImage used to generate the STL](https://files.openscad.org/OpenSCAD-2021.01-x86_64.AppImage)
- [OpenRSCAD](https://openrscad.com/) — tested with the OpenRSCAD 0.14.2 engine
- [OpenRSCAD playground](https://openrscad.com/playground)
- [OpenRSCAD source and CLI/desktop releases](https://github.com/matthova/openrscad/releases/latest)
- [Pacifico on Google Fonts](https://fonts.google.com/specimen/Pacifico)
- [Pacifico Regular TTF in Google Fonts GitHub](https://github.com/google/fonts/raw/main/ofl/pacifico/Pacifico-Regular.ttf) — Pacifico by Vernon Adams, SIL Open Font License 1.1. Outlines are embedded in `v2/paper_mono_wordmark.scad`.
