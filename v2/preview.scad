/*
 * Preview-only OpenSCAD scene for regenerating the README renders.
 *
 * This file is NOT for printing. It includes the printable cover and adds a
 * simplified, non-printable PaperMono-Lite proxy (body, screen, bezel, back
 * label) for visualization.
 *
 * Usage:
 *   openscad -D preview_scene=0 ... -o preview_closed.png preview.scad
 *
 * preview_scene values:
 *   0 = exterior plate (wordmark side, cover only)
 *   1 = cover interior (cavity/lip/notches, cover only)
 *   2 = reading orientation (cover on back, screen exposed)
 *   3 = carry/protected orientation (cover on front, device back exposed)
 *
 * PNG export requires a working OpenGL context (normal OpenSCAD desktop;
 * headless Linux: use Xvfb/xvfb-run or an X server with GLX software rendering).
 */

preview_scene = 0;

include <paper_mono_lite_case.scad>

// Preview palette (not part of the printable model).
cover_color     = [0.165, 0.463, 0.820];
engraving_color = [0.085, 0.270, 0.500];
device_color    = [0.910, 0.910, 0.890];
panel_color     = [0.840, 0.850, 0.850];
screen_color    = [0.055, 0.070, 0.090];
label_color     = [0.420, 0.470, 0.520];

module proxy_device_reading() {
    // Body: 61 x 101 x 8 mm, sitting on the inside face of the cover plate.
    color(device_color)
        translate([W / 2, L / 2, cover_t])
            linear_extrude(height = device_t)
                rrect(device_w, device_l, body_edge_r);

    // Front panel: 59 x 99 mm with 4-R3 corners.
    color(panel_color)
        translate([W / 2, L / 2, cover_t + device_t - 0.25])
            linear_extrude(height = 0.25)
                rrect(59.0, 99.0, 3.0);

    // Active display area: 50.84 x 86.4 mm.
    color(screen_color)
        translate([W / 2, 49.99, cover_t + device_t + 0.01])
            linear_extrude(height = 0.04)
                square([50.84, 86.4], center = true);

    // Back label, visible when the device is flipped for carry/protection.
    color(label_color)
        translate([W / 2, L / 2, cover_t - 0.02])
            linear_extrude(height = 0.02)
                square([34, 20], center = true);
}

module proxy_device(flipped = false) {
    if (flipped)
        translate([0, L, H])
            rotate([180, 0, 0])
                proxy_device_reading();
    else
        proxy_device_reading();
}

// The cover is imported from the printable STL so preview rendering stays
// fast and clean in OpenSCAD's OpenCSG previewer, which preserves color().
module preview_cover() {
    color(cover_color) import("paper_mono_lite_case.stl");
}

// Visualization-only tint inside the 0.5 mm wordmark recess. OpenSCAD's
// previewer uses flat lighting without shadows, so a shallow same-color
// recess would be invisible straight-on. This thin plane has no effect on
// the printable STL/SCAD.
module preview_wordmark_tint() {
    translate([0, 0, 0.45])
        linear_extrude(height = 0.02)
            wordmark_2d();
}

if (preview_scene == 0) {
    // Exterior cover only (viewed from -Z).
    preview_cover();
    color(engraving_color) preview_wordmark_tint();
} else if (preview_scene == 1) {
    // Cover interior only (viewed from +Z).
    preview_cover();
} else if (preview_scene == 2) {
    // Reading: cover on the back, screen exposed.
    preview_cover();
    proxy_device(false);
} else if (preview_scene == 3) {
    // Protected/carry: cover on the front, device back exposed.
    preview_cover();
    proxy_device(true);
} else {
    assert(false, "preview_scene must be 0, 1, 2, or 3");
}
