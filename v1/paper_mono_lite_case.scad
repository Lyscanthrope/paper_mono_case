/*
 * Reversible minimal snap cover for M5Stack PaperMono-Lite (SKU C153-Lite).
 *
 * Design intent: the "EEGOREAD A4 minimal case" by MarcusWatts on Printables
 * (model 1970639): a slim reversible cover held by a perimeter lip and corner
 * clips. It can be clipped onto either face of the device:
 *
 *   - Reading:  cover on the back; screen exposed.
 *   - Carry:    cover on the front; screen covered, device back exposed.
 *
 * The cover plate is FULL and solid (no push-out window), so the e-ink screen
 * is protected across its whole area when the cover is on the front. Because
 * there is no window to push through, removal is instead aided by:
 *   - a 16 mm finger/pry notch in the middle of the non-control long edge;
 *   - two corner-relief slits splitting the non-control rail into flex flaps;
 *   - a large open control edge on the opposite side.
 *
 * To flip the cover, remove it, turn it 180 degrees about the device's short
 * (width) axis, and clip it back on. The cover is therefore deliberately
 * symmetric top-to-bottom:
 *   - one large control-side opening clears every control in either direction
 *   - USB-C relief notches are on BOTH short edges
 *   - finger notch and outer shape are centred
 *
 * The PaperMono-Lite has no lanyard openings (the reference EEGORead cover
 * uses them for locating tabs), so retention is by a 1.0 mm perimeter lip,
 * flexible 1.6 mm walls and the corner-relief slits on the non-control side.
 *
 * Device data:
 *   - M5Stack C153-Lite model-size PDF: 61 x 101 x 8 mm body, 1 mm button
 *     protrusion, 4-R2 body corners.
 *   - Official PaperMono-Lite.stl: flat front and back faces are 60 x 100 mm;
 *     buttons, microSD, LED/mic, USB-C locations below.
 *   - Front panel is 59 x 99 mm with 4-R3 corners; active area 50.84 x 86.4 mm.
 *
 * Print: cover plate down (z = 0 on the build plate), 0.2 mm layers, 4 walls
 * (or 3-4 perimeters), inner/outer wall order helps the 1.3 mm lip overhang.
 * No supports are needed: all side openings and corner slits are open upward.
 *
 * Coordinate system: origin at cover-back-left-bottom. X = width, Y = length,
 * Z = thickness (0 = outside of cover plate, H = top of retaining lip).
 */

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
lip_height = 1.5;       // retaining lip height above the device face
outer_edge_r = 4.5;
outer_top_chamfer = 0.6;
opening_chamfer = 0.4;  // lead-in chamfer on the open edge of the lip
cut_corner_r = 1.5;

// Finger/pry notch in the middle of the non-control long edge. It cuts the
// side wall and lip down to the cover plate, giving a grip for peeling the
// cover off without putting any load on the screen.
finger_notch_w = 16.0;
finger_notch_r = 2.0;

// Control-side opening. It is centred on the device length (6.7 + 94.3 = 101)
// and spans every control (microSD y=11.9..23.2, power y=39.4..49.9, LED/mic
// y=56.5..69.2, buttons y=71.4..93.9) as well as their top-bottom mirror.
control_open_y0 = 6.7;  // measured from device bottom
control_open_y1 = 94.3;
control_cut_pad_z = 0.40; // below the lowest control (button caps, STL z=-5.9)

// USB-C is on the bottom short edge near the control side. Both short edges
// get the same notch so the cover remains symmetric top-to-bottom.
usb_stl_x0 = 6.3;       // opening extents in official STL coordinates
usb_stl_x1 = 15.3;
usb_stl_z0 = -5.7;
usb_stl_body_x0 = 0.26;
usb_cut_pad_x = 0.40;
usb_cut_pad_z = 0.40;

// Relief slits on the two non-control corners decouple the long rail from the
// short rails, making unclipping/reclipping easier without losing retention.
corner_relief = true;
corner_relief_w = 1.2;
corner_relief_offset = 1.0; // from the tangent point of the outer corner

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
open_r = 2.0;
dev_x0 = wall_t + side_clearance; // device body left edge in cover coordinates
dev_y0 = wall_t + side_clearance; // device body bottom edge in cover coordinates

// Official STL z: 0 = front face, -8 = back face. The device sits on the
// inside of the cover plate in either orientation.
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

// Rounded rectangular slice centred on the cover axis.
module case_slice(z, w, l, r, h = 0.01) {
    translate([W / 2, L / 2, z])
        linear_extrude(height = h)
            rrect(w, l, r);
}

// Solid outer envelope with a chamfered edge on the open (lip) side.
module outer_blank() {
    eps = 0.01;
    hull() {
        case_slice(0, W, L, outer_edge_r, eps);
        case_slice(H - outer_top_chamfer, W, L, outer_edge_r, eps);
        case_slice(H - eps, W - 2 * outer_top_chamfer, L - 2 * outer_top_chamfer,
                   max(0, outer_edge_r - outer_top_chamfer), eps);
    }
}

// Inner cavity. Stops at lip_z so the solid cap above it becomes the lip.
module cavity_cut() {
    translate([W / 2, L / 2, cover_t])
        linear_extrude(height = lip_z - cover_t + 0.01)
            rrect(cav_w, cav_l, cav_r);
}

// Retaining lip opening, with a lead-in chamfer on its open top edge.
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

// U-shaped finger/pry notch in the non-control (right) wall, open through the
// lip. Unlike the other notches it goes down to the cover plate, exposing the
// device edge so the cover can be peeled off without touching the screen.
module right_notch(y_c, length_y, r = finger_notch_r) {
    z_bottom = cover_t - 0.05; // tiny overlap avoids coplanar faces; plate stays solid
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

// Vertical relief slit through the right wall/lip at a given Y position.
// It stops at the inside face of the cover plate, so the plate stays solid.
module right_corner_slit(y_c) {
    x_inner = W / 2 + open_w / 2 - 0.5;
    translate([x_inner, y_c - corner_relief_w / 2, cover_t - 0.01])
        cube([W - x_inner + 1, corner_relief_w, H - cover_t + 2]);
}

// ---------------------------------------------------------------------------
// Openings
// ---------------------------------------------------------------------------
module device_cutouts() {
    // One control-side opening covers microSD, power, LED/mic and buttons A/B.
    // Symmetric in Y so it still aligns after a top-bottom flip.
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
    }
}

paper_mono_lite_cover();
