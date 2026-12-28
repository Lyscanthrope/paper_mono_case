/*
 * Reversible minimal snap cover for M5Stack PaperMono-Lite (SKU C153-Lite) -- v2
 *
 * v2 changes over v1:
 *   - full solid cover plate (no screen-side window)
 *   - softer, cuter plan shape: 6 mm outer corner radius, 3 mm lip opening radius
 *   - single rounded right-side push notch: 18 mm wide along the non-control
 *     long edge, 4 mm deep into the protective cover plate, through both wall
 *     and plate with R3 inner plan corners; pushes the device bezel/edge
 *     without reaching the active display
 *   - partial retention lip: a full-width lip on one short edge that wraps
 *     gracefully around both bottom corners, plus L-shaped corner clips at
 *     both opposite top corners; the top short edge and long edges between
 *     corners have no lip, so the case is peeled/lifted off easily
 *   - all lip zones have a full 45-degree underside chamfer over their whole
 *     width (no horizontal shelf) plus a soft top lead-in chamfer
 *   - larger radii on the control/USB notches
 *   - chamfered outer bottom and top edges
 *   - corner-relief slits removed; the partial lip provides the flex relief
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
 * (model 1970639): a slim reversible cover with a full short-edge lip that
 * wraps the bottom corners, plus top-left and top-right corner clips. It can
 * be clipped onto either face of the device:
 *
 *   - Reading:  cover on the back; screen exposed.
 *   - Carry:    cover on the front; screen covered, device back exposed.
 *
 * To flip the cover, remove it, turn it 180 degrees about the device's short
 * (width) axis, and clip it back on. Reversibility is preserved because:
 *   - one large control-side opening clears every control in either direction
 *   - USB-C relief notches are on BOTH short edges
 *   - finger notch, grip pattern and outer shape are centred
 *   - the full short-edge lip wraps both bottom corners; the top-left and
 *     top-right corner clips are clear of the control opening and USB-C
 *     relief when the cover is flipped end-for-end
 *
 * The PaperMono-Lite has no lanyard openings, so retention is by the partial
 * 1.0 mm lip (full short edge with wrapped bottom corners + top-left/top-right
 * corner clips), flexible 1.6 mm walls, the open control edge, and the
 * finger/pry notch on the non-control edge.
 *
 * Device data:
 *   - M5Stack C153-Lite model-size PDF: 61 x 101 x 8 mm body, 1 mm button
 *     protrusion, 4-R2 body corners.
 *   - Official PaperMono-Lite.stl: flat front and back faces are 60 x 100 mm,
 *     with an R0.5 rounded fillet around both face edges.
 *   - Front panel is 59 x 99 mm with 4-R3 corners; active area 50.84 x 86.4 mm.
 *
 * Print: cover plate down (z = 0 on the build plate), 0.2 mm layers, 4 walls
 * (or 3-4 perimeters), inner/outer wall order helps the lip overhang. The
 * chamfered partial lip is designed for support-free printing. The grip
 * dimples are 3 mm diameter / 0.5 mm deep: printable as short bridges.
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
device_face_w = 60.0;   // flat face at both front and back (R0.5 edge fillet)
device_face_l = 100.0;

// ---------------------------------------------------------------------------
// Cover / fit parameters (mm)
// ---------------------------------------------------------------------------
side_clearance = 0.30;  // per side; increase for a looser fit
depth_clearance = 0.35; // axial play between device face and lip plane; clears the
                        // device R0.5 edge fillet by ~0.10 mm with the 45-degree lip
cover_t = 1.8;          // cover plate thickness
wall_t = 1.6;           // perimeter wall thickness (flexible enough to snap)
lip_overlap = 1.0;      // lip overlap onto the 60 x 100 mm face, front or back
lip_height = 1.6;       // lip vertical height from lip plane (lip_z) to top H
lip_root_overlap = 0.15; // embed lip root into wall for a clean CGAL union
corner_clip_leg = 12.0; // top-right clip arm length from outer edges
corner_wrap = 6.6;      // bottom corner wrap / top-left vertical endpoint from outer edge
top_left_clip_x = 5.5;  // top-left short-edge endpoint from left outer edge (clears USB-C notch)

// Softer, cuter outline and edges
outer_edge_r = 6.0;
outer_bottom_chamfer = 0.8;
outer_top_chamfer = 0.8;
opening_chamfer = 0.6;
open_r = 3.0;           // front opening corner radius
cut_corner_r = 2.5;     // bottom corner radius of control/USB notches

// Rounded right-side push notch centered on the non-control (right) long edge.
// One vertical cut passes through both the side wall and the protective cover
// plate: 18 mm wide along the edge, 4 mm deep into the plate from the right
// outer edge, with R3 rounded inner corners in plan. It exposes the device's
// right bezel/edge for pushing while staying 2.98 mm clear of the active
// display, and avoids any step between the wall notch and plate notch.
push_notch_w = 18.0;
push_notch_depth = 4.0;
push_notch_r = 3.0;       // rounded inner plan corners
push_notch_mouth_r = 0.8; // round the outer mouth corners of the remaining wall
                          // (push_notch_r + push_notch_mouth_r <= push_notch_depth)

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

// Full-height inner cavity. The top is open to the cavity footprint all
// around; the partial lip is added separately only in the retained zones.
module cavity_cut() {
    translate([W / 2, L / 2, cover_t])
        linear_extrude(height = H - cover_t + 1.0)
            rrect(cav_w, cav_l, cav_r);
}

// 2D ring between the cavity wall and the lip opening (centered on the cover).
// The outer profile is expanded slightly (lip_root_overlap) so the lip solid
// overlaps the wall for a watertight union.
module lip_ring_2d() {
    difference() {
        rrect(cav_w + 2 * lip_root_overlap,
              cav_l + 2 * lip_root_overlap,
              cav_r + lip_root_overlap);
        rrect(open_w, open_l, open_r);
    }
}

// 2D plan of the zones that retain the lip: the full bottom short edge with
// rounded wraps around both bottom corners, plus L-shaped clips at both top
// corners (top-right full length; top-left shortened to clear USB-C/control).
module lip_keep_zones_2d() {
    // Full-width short-edge lip at Y = 0 (bottom in centered coordinates).
    // The extra 1 mm above the opening edge avoids tangent 2D boundaries.
    y0 = -L / 2 - 5;
    y1 = -open_l / 2 + 1.0;
    translate([0, (y0 + y1) / 2])
        square([W + 10, y1 - y0], center = true);

    // Bottom corners: rounded wrap-up legs on both long edges. The capsule
    // ends cap the corner lip smoothly; corner_wrap is chosen to stop before
    // the control opening (which starts 8.6 mm from the bottom edge).
    x_side = W / 2 - 2.5;
    y_bot = -L / 2 + 2.5;
    y_wrap = -L / 2 + corner_wrap;
    hull() {
        translate([-x_side, y_bot]) circle(r = 1.2);
        translate([-x_side, y_wrap]) circle(r = 1.2);
    }
    hull() {
        translate([x_side, y_bot]) circle(r = 1.2);
        translate([x_side, y_wrap]) circle(r = 1.2);
    }

    // Top-left corner clip: shorter arms than top-right because it must clear
    // the control opening on the left edge and the USB-C relief on the top
    // short edge (which starts 7.54 mm from the left).
    translate([-W / 2 - 5, L / 2 - 5])
        square([10, 10]);
    hull() {
        translate([-x_side, L / 2 - 2.5]) circle(r = 1.2);
        translate([-W / 2 + top_left_clip_x, L / 2 - 2.5]) circle(r = 1.2);
    }
    hull() {
        translate([-x_side, L / 2 - 2.5]) circle(r = 1.2);
        translate([-x_side, L / 2 - corner_wrap]) circle(r = 1.2);
    }

    // Top-right corner clip: full 12 mm L-shaped clip on the non-control side.
    // Corner blocks and capsule legs intentionally overlap the cavity/opening
    // boundaries so the 2D boolean intersections cross cleanly instead of
    // being tangent. The ring intersection trims them to the lip footprint.
    translate([W / 2 - 5, L / 2 - 5])
        square([10, 10]);
    hull() {
        translate([W / 2 - corner_clip_leg, L / 2 - 2.5]) circle(r = 1.2);
        translate([W / 2 - 4.0, L / 2 - 2.5]) circle(r = 1.2);
    }
    hull() {
        translate([W / 2 - 2.5, L / 2 - corner_clip_leg]) circle(r = 1.2);
        translate([W / 2 - 2.5, L / 2 - 4.0]) circle(r = 1.2);
    }
}

// Printable chamfered lip solids in the retained zones.
//
// Underside profile (45 degrees over the full lip width):
//   - root at cavity wall:  z_root  = lip_z - (cav_w - device_face_w)/2
//   - 60 x 100 face edge:   z       = lip_z
//   - lip inner opening:    z_inner = lip_z + lip_overlap
//
// The radial run is (cav_w - open_w)/2 = 1.8 mm and the vertical rise is
// 1.8 mm, so the lip has no horizontal underside shelf. With
// depth_clearance = 0.35 mm, the 45-degree underside clears the device's R0.5
// face-edge fillet by about 0.10 mm and stays out of the body cavity; every
// printed layer is supported by the layer below at a 45-degree overhang.
module lip_solid() {
    z_root = lip_z - (cav_w - device_face_w) / 2;
    z_inner = lip_z + lip_overlap;
    z_top_start = H - opening_chamfer;

    difference() {
        translate([W / 2, L / 2, z_root])
            linear_extrude(height = H - z_root)
                intersection() {
                    lip_ring_2d();
                    lip_keep_zones_2d();
                }

        // Remove everything below the 45-degree underside chamfer.
        hull() {
            translate([W / 2, L / 2, z_root])
                linear_extrude(height = 0.01)
                    rrect(cav_w, cav_l, cav_r);
            translate([W / 2, L / 2, z_inner - 0.01])
                linear_extrude(height = 0.01)
                    rrect(open_w, open_l, open_r);
        }

        // Top lead-in chamfer: opening widens toward the top edge.
        hull() {
            translate([W / 2, L / 2, z_top_start - 0.01])
                linear_extrude(height = 0.01)
                    rrect(open_w, open_l, open_r);
            translate([W / 2, L / 2, H - 0.01])
                linear_extrude(height = 0.01)
                    rrect(open_w + 2 * opening_chamfer,
                          open_l + 2 * opening_chamfer,
                          open_r + opening_chamfer);
        }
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

// Single vertical rounded cut through the right wall and cover plate. The 2D
// profile extends beyond the right outer edge, leaving R3 rounded inner
// corners and a smooth continuous opening with no wall/plate step. Small R0.8
// mouth-radius cuts round the outer wall corners where the notch opens.
module right_push_notch_2d() {
    cut_len = push_notch_depth + 10;
    cut_xc = W - push_notch_depth + cut_len / 2;
    r_m = push_notch_mouth_r;
    y_lo = L / 2 - push_notch_w / 2;
    y_hi = L / 2 + push_notch_w / 2;

    union() {
        translate([cut_xc, L / 2])
            rrect(cut_len, push_notch_w, push_notch_r);

        // Lower outer mouth corner: remove the curved triangle outside the
        // quarter-round fillet on the remaining wall.
        translate([W - r_m, y_lo - r_m])
            difference() {
                square([r_m, r_m]);
                circle(r = r_m);
            }

        // Upper outer mouth corner.
        translate([W - r_m, y_hi])
            difference() {
                square([r_m, r_m]);
                translate([0, r_m]) circle(r = r_m);
            }
    }
}

module right_push_notch_cut() {
    translate([0, 0, -0.05])
        linear_extrude(height = H + 0.1)
            right_push_notch_2d();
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

    // Rounded right-side push notch through the non-control wall and cover
    // plate, exposing the device bezel/edge without touching the screen.
    right_push_notch_cut();

    // USB-C relief on both short edges, same X position.
    usb_x0 = usb_stl_x0 - usb_stl_body_x0 - usb_cut_pad_x;
    usb_x1 = usb_stl_x1 - usb_stl_body_x0 + usb_cut_pad_x;
    usb_xc = dev_x0 + (usb_x0 + usb_x1) / 2;
    usb_len = usb_x1 - usb_x0;
    usb_z_bottom = stl_z_to_case(usb_stl_z0) - usb_cut_pad_z;
    end_notch(usb_xc, usb_len, usb_z_bottom, at_top = false);
    end_notch(usb_xc, usb_len, usb_z_bottom, at_top = true);
}

// ---------------------------------------------------------------------------
// Finished cover
// ---------------------------------------------------------------------------
module base_shell() {
    difference() {
        outer_blank();
        cavity_cut();
    }
}

module paper_mono_lite_cover() {
    difference() {
        union() {
            base_shell();
            lip_solid();
        }
        device_cutouts();
        grip_dots_cut();
        wordmark_cut();
    }
}

// Direct renders and STL exports instantiate the cover; preview.scad defines
// preview_scene and instantiates the modules it needs itself.
if (is_undef(preview_scene))
    paper_mono_lite_cover();
