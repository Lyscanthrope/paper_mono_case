/*
 * Reversible minimal snap cover for M5Stack PaperMono-Lite (SKU C153-Lite) -- v2
 *
 * v2 changes over v1:
 *   - full solid cover plate (no screen-side window)
 *   - softer, cuter plan shape: 6 mm outer corner radius, 3 mm lip opening radius
 *   - larger rounded finger/pry notch (18 mm wide, 4.5 mm radius)
 *   - rounded roots on the corner-relief slits to reduce flex fatigue
 *   - larger radii on the control/USB notches
 *   - chamfered outer bottom and top edges
 *   - large debossed two-line cursive wordmark ("Paper" over "Mono") on the
 *     exterior plate, framed by two rows of five circular grip dimples
 *
 * The wordmark is defined upright for the protective/screen-covering
 * orientation (the visible front cover). When the cover is flipped onto the
 * back for reading, the engraving is 180 degrees rotated relative to the
 * device; swap the sign in wordmark_2d() if the other orientation is preferred.
 * The script outlines live in paper_mono_wordmark.scad.
 *
 * Design intent: the "EEGOREAD A4 minimal case" by MarcusWatts on Printables
 * (model 1970639): a slim reversible cover held by a perimeter lip and corner
 * clips. It can be clipped onto either face of the device:
 *
 *   - Reading:  cover on the back; screen exposed.
 *   - Carry:    cover on the front; screen covered, device back exposed.
 *
 * To flip the cover, remove it, turn it 180 degrees about the device's short
 * (width) axis, and clip it back on. The cover is deliberately symmetric
 * top-to-bottom:
 *   - one large control-side opening clears every control in either direction
 *   - USB-C relief notches are on BOTH short edges
 *   - finger notch, grip pattern and outer shape are centred
 *
 * The PaperMono-Lite has no lanyard openings, so retention is by a 1.0 mm
 * perimeter lip, flexible 1.6 mm walls, the open control edge, and the
 * corner-relief slits / finger notch on the non-control edge.
 *
 * Device data:
 *   - M5Stack C153-Lite model-size PDF: 61 x 101 x 8 mm body, 1 mm button
 *     protrusion, 4-R2 body corners.
 *   - Official PaperMono-Lite.stl: flat front and back faces are 60 x 100 mm.
 *   - Front panel is 59 x 99 mm with 4-R3 corners; active area 50.84 x 86.4 mm.
 *
 * Print: cover plate down (z = 0 on the build plate), 0.2 mm layers, 4 walls
 * (or 3-4 perimeters), inner/outer wall order helps the lip overhang.
 * The grip dimples are 3 mm diameter / 0.5 mm deep: printable as short bridges.
 *
 * Coordinate system: origin at cover-back-left-bottom. X = width, Y = length,
 * Z = thickness (0 = outside of cover plate, H = top of retaining lip).
 */

// Cursive "Paper Mono" vector outlines (Pacifico Regular, SIL OFL 1.1).
include <paper_mono_wordmark.scad>

$fn = 64;

// ---------------------------------------------------------------------------
// Device dimensions (mm)
// ---------------------------------------------------------------------------
device_w = 61.0;        // body width, without the 1 mm button protrusion
device_l = 101.0;       // body length
device_t = 8.0;         // body thickness
body_edge_r = 2.0;      // body corner radius
device_face_w = 60.0;   // flat face at both front and back (0.5 mm chamfer)
device_face_l = 100.0;

// ---------------------------------------------------------------------------
// Cover / fit parameters (mm)
// ---------------------------------------------------------------------------
side_clearance = 0.30;  // per side; increase for a looser fit
depth_clearance = 0.15; // axial play between device face and retaining lip
cover_t = 1.8;          // cover plate thickness
wall_t = 1.6;           // perimeter wall thickness (flexible enough to snap)
lip_overlap = 1.0;      // lip overlap onto the 60 x 100 mm face, front or back
lip_height = 1.6;       // retaining lip height above the device face

// Softer, cuter outline and edges
outer_edge_r = 6.0;
outer_bottom_chamfer = 0.8;
outer_top_chamfer = 0.8;
opening_chamfer = 0.6;
open_r = 3.0;           // front opening corner radius
cut_corner_r = 2.5;     // bottom corner radius of control/USB notches

// Finger/pry notch in the middle of the non-control long edge
finger_notch_w = 18.0;
finger_notch_r = 4.5;

// Control-side opening. Centred on the device length (6.7 + 94.3 = 101) and
// spans every control plus its top-bottom mirror.
control_open_y0 = 6.7;
control_open_y1 = 94.3;
control_cut_pad_z = 0.40; // below the lowest control (button caps, STL z=-5.9)

// USB-C relief on both short edges, same X position
usb_stl_x0 = 6.3;
usb_stl_x1 = 15.3;
usb_stl_z0 = -5.7;
usb_stl_body_x0 = 0.26;
usb_cut_pad_x = 0.40;
usb_cut_pad_z = 0.40;

// Relief slits on the two non-control corners
corner_relief = true;
corner_relief_w = 1.2;
corner_relief_offset = 1.0;

// Shallow spherical grip dimples on the exterior of the cover plate
// R=2.5, depth=0.5 -> 3.0 mm diameter circular opening in the surface.
// Two rows of five dots frame the stacked "Paper" / "Mono" wordmark.
grip_dot_r = 2.5;
grip_dot_depth = 0.5;
grip_dot_dx = [-16, -8, 0, 8, 16];
grip_dot_dy = [-33, 33];

// Large debossed two-line cursive wordmark on the exterior plate.
wordmark_depth = 0.5;

// ---------------------------------------------------------------------------
// Derived dimensions
// ---------------------------------------------------------------------------
W = device_w + 2 * (side_clearance + wall_t);
L = device_l + 2 * (side_clearance + wall_t);
cav_w = device_w + 2 * side_clearance;
cav_l = device_l + 2 * side_clearance;
cav_r = 2.5;
lip_z = cover_t + device_t + depth_clearance;
H = lip_z + lip_height;
open_w = device_face_w - 2 * lip_overlap;
open_l = device_face_l - 2 * lip_overlap;
dev_x0 = wall_t + side_clearance;
dev_y0 = wall_t + side_clearance;

// Official STL z: 0 = front face, -8 = back face.
function stl_z_to_case(z) = cover_t + (z + device_t);

// ---------------------------------------------------------------------------
// Primitives
// ---------------------------------------------------------------------------
module rrect(w, l, r) {
    if (r <= 0) {
        square([w, l], center = true);
    } else {
        hull() {
            for (sx = [-1, 1])
                for (sy = [-1, 1])
                    translate([sx * (w / 2 - r), sy * (l / 2 - r)])
                        circle(r = r);
        }
    }
}

module case_slice(z, w, l, r, h = 0.01) {
    translate([W / 2, L / 2, z])
        linear_extrude(height = h)
            rrect(w, l, r);
}

// Solid outer envelope with chamfered edges on both plate (bottom) and lip
// (top) sides.
module outer_blank() {
    eps = 0.01;
    hull() {
        case_slice(0,
                   W - 2 * outer_bottom_chamfer,
                   L - 2 * outer_bottom_chamfer,
                   max(0, outer_edge_r - outer_bottom_chamfer), eps);
        case_slice(outer_bottom_chamfer, W, L, outer_edge_r, eps);
        case_slice(H - outer_top_chamfer, W, L, outer_edge_r, eps);
        case_slice(H - eps,
                   W - 2 * outer_top_chamfer,
                   L - 2 * outer_top_chamfer,
                   max(0, outer_edge_r - outer_top_chamfer), eps);
    }
}

// Inner cavity. Stops at lip_z so the solid cap above it becomes the lip.
module cavity_cut() {
    translate([W / 2, L / 2, cover_t])
        linear_extrude(height = lip_z - cover_t + 0.01)
            rrect(cav_w, cav_l, cav_r);
}

// Retaining lip opening with a soft lead-in chamfer on its open top edge.
module opening_cut() {
    z0 = lip_z - 0.5;
    z1 = H - opening_chamfer;
    translate([W / 2, L / 2, z0])
        linear_extrude(height = z1 - z0 + 0.01)
            rrect(open_w, open_l, open_r);
    hull() {
        case_slice(z1 - 0.01, open_w, open_l, open_r, 0.01);
        case_slice(H - 0.01,
                   open_w + 2 * opening_chamfer,
                   open_l + 2 * opening_chamfer,
                   open_r + opening_chamfer, 0.01);
    }
}

// U-shaped notch in the control-side (left) wall, open through the lip.
module left_notch(y_c, length_y, z_bottom, r = cut_corner_r) {
    h = H + 2 - z_bottom;
    z_c = z_bottom + h / 2;
    multmatrix([
        [0, 0, 1, -1],
        [1, 0, 0, y_c],
        [0, 1, 0, z_c],
        [0, 0, 0, 1]
    ])
        linear_extrude(height = 8)
            rrect(length_y, h, r);
}

// U-shaped USB-C notch in a short (bottom or top) wall, open through the lip.
module end_notch(x_c, length_x, z_bottom, at_top = false, r = cut_corner_r) {
    h = H + 2 - z_bottom;
    z_c = z_bottom + h / 2;
    if (!at_top) {
        multmatrix([
            [1, 0, 0, x_c],
            [0, 0, 1, -1],
            [0, 1, 0, z_c],
            [0, 0, 0, 1]
        ])
            linear_extrude(height = 8)
                rrect(length_x, h, r);
    } else {
        multmatrix([
            [1, 0, 0, x_c],
            [0, 0, -1, L + 1],
            [0, 1, 0, z_c],
            [0, 0, 0, 1]
        ])
            linear_extrude(height = 8)
                rrect(length_x, h, r);
    }
}

// Rounded U-shaped finger/pry notch in the non-control (right) wall. It goes
// down to the cover plate, exposing the device edge for peeling the cover off.
module right_notch(y_c, length_y, r = finger_notch_r) {
    z_bottom = cover_t - 0.05;
    h = H + 2 - z_bottom;
    z_c = z_bottom + h / 2;
    multmatrix([
        [0, 0, -1, W + 1],
        [1, 0, 0, y_c],
        [0, 1, 0, z_c],
        [0, 0, 0, 1]
    ])
        linear_extrude(height = W - 50)
            rrect(length_y, h, r);
}

// Vertical relief slit through the right wall/lip with a rounded root at the
// plate, reducing stress concentration during repeated clipping.
module right_corner_slit(y_c) {
    x_inner = W / 2 + open_w / 2 - 0.5;
    z0 = cover_t - 0.05;
    h = H + 2 - z0;
    z_c = z0 + h / 2;
    multmatrix([
        [0, 0, 1, x_inner],
        [1, 0, 0, y_c],
        [0, 1, 0, z_c],
        [0, 0, 0, 1]
    ])
        linear_extrude(height = W - x_inner + 1)
            rrect(corner_relief_w, h, corner_relief_w / 2);
}

// Shallow spherical grip dimples cut into the outside face of the cover.
module grip_dots_cut() {
    z_c = grip_dot_depth - grip_dot_r;
    for (dx = grip_dot_dx)
        for (dy = grip_dot_dy)
            translate([W / 2 + dx, L / 2 + dy, z_c])
                sphere(r = grip_dot_r, $fn = 28);
}

// Two-line cursive "Paper" / "Mono" wordmark. wordmark_* polygons are
// defined in design coordinates (u = right, v = up), centered on the cover.
module wordmark_2d() {
    translate([W / 2, L / 2])
        scale([1, -1])
            difference() {
                union() {
                    for (poly = wordmark_outers)
                        polygon(points = poly);
                }
                union() {
                    for (poly = wordmark_holes)
                        polygon(points = poly);
                }
            }
}

module wordmark_cut() {
    translate([0, 0, -0.05])
        linear_extrude(height = wordmark_depth + 0.05)
            wordmark_2d();
}

// ---------------------------------------------------------------------------
// Openings
// ---------------------------------------------------------------------------
module device_cutouts() {
    // One control-side opening spans microSD, power, LED/mic and buttons A/B.
    left_notch(
        y_c = dev_y0 + (control_open_y0 + control_open_y1) / 2,
        length_y = control_open_y1 - control_open_y0,
        z_bottom = stl_z_to_case(-5.9) - control_cut_pad_z
    );

    // Centred finger/pry notch in the non-control long edge.
    right_notch(
        y_c = L / 2,
        length_y = finger_notch_w
    );

    // USB-C relief on both short edges, same X position.
    usb_x0 = usb_stl_x0 - usb_stl_body_x0 - usb_cut_pad_x;
    usb_x1 = usb_stl_x1 - usb_stl_body_x0 + usb_cut_pad_x;
    usb_xc = dev_x0 + (usb_x0 + usb_x1) / 2;
    usb_len = usb_x1 - usb_x0;
    usb_z_bottom = stl_z_to_case(usb_stl_z0) - usb_cut_pad_z;
    end_notch(usb_xc, usb_len, usb_z_bottom, at_top = false);
    end_notch(usb_xc, usb_len, usb_z_bottom, at_top = true);

    if (corner_relief) {
        right_corner_slit(outer_edge_r + corner_relief_offset);
        right_corner_slit(L - outer_edge_r - corner_relief_offset);
    }
}

// ---------------------------------------------------------------------------
// Finished cover
// ---------------------------------------------------------------------------
module paper_mono_lite_cover() {
    difference() {
        outer_blank();
        cavity_cut();
        opening_cut();
        device_cutouts();
        grip_dots_cut();
        wordmark_cut();
    }
}

// Direct renders and STL exports instantiate the cover; preview.scad defines
// preview_scene and instantiates the modules it needs itself.
if (is_undef(preview_scene))
    paper_mono_lite_cover();
