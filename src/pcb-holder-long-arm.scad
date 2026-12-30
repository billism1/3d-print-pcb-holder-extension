//==============================================================================
// PCB Holder Long Arm
//==============================================================================
// Target: Standard PCB holders with ~200x140mm max PCB capacity
// Compatible with:
//   - Noah NH-11E (Amazon B0CY4DRHWK)
//   - Pro's Kit SN-390 (Adafruit 3791)
//
// Function: Full replacement for the holder's stock arm. A rail base at the
//           bottom slides over the holder's fixed rectangular rail; the body
//           rises above the rail to a top boss + nut pocket that mate with
//           the original spring-loaded PCB bracket and hand screw. Provides
//           extra reach above the rail vs. the stock arm.
//
// Coordinate system (single piece, "right arm" version):
//   +X = outer side  — OPEN side of the body cavity; rail enters/exits in X
//   -X = inner side  — closed wall; faces PCB center; carries top boss
//   +Y = front       — closed wall; carries hand-screw through-hole
//   -Y = back        — closed wall; carries hand-screw nut pocket
//   +Z = up          — internally, Z = 0 sits at the bottom of the tapered
//                      body, where it meets the top of the rail base. The
//                      final long_arm() output is lifted so the bottom of
//                      the rail base rests on the Z = 0 plane (ready to
//                      drop straight onto a printer bed).
//==============================================================================

//==============================================================================
// 1. INTERFACING HARDWARE (must match the existing PCB bracket)
//==============================================================================

render_mirrored_piece = false;

// Retainer bolt: axis runs along X. Hole passes through the upper part of
// the body and through the inside cylindrical boss on the cavity side.
retainer_bolt_hole_d        = 5;     // mm
retainer_boss_od            = 16.5;  // mm - boss OD on the inner (-X) side face
retainer_boss_protrude      = 3.5;   // mm - how far the boss sticks in -X direction

// Hand screw (locks the retainer bolt; threads in from the -Y back face)
hand_screw_thread_d  = 4;  // mm - measured at thread crests
hand_screw_nut_af    = 7;     // mm - hex nut, across-flats (M4)
hand_screw_nut_thick = 3.0;   // mm - M4 hex nut typical axial thickness

//==============================================================================
// 2. BODY DIMENSIONS
//==============================================================================

// The body is a single tapered tube running from the rail base at the
// bottom (Z = 0) up to a closed top cap (Z = body_height). The
// cross-section tapers linearly across the full height.

// Body OUTER cross-section at the BOTTOM (Z = 0)
body_x_bottom = 29.875;   // mm - X width  (left-right, retainer bolt axis)
body_y_bottom = 31.25;    // mm - Y depth  (front-to-back, hand screw axis)

// Body OUTER cross-section at the TOP (Z = body_height)
body_x_top    = 18.5;     // mm
body_y_top    = 20;     // mm

// Total body height: tapered tube from the rail base up to the top cap
body_height = 146;   // mm

wall_thickness = 3;  // mm

// Trim on the open (+X) side of the body. Shrinks the outer body width by
// this amount on +X only so the -X wall position is preserved and the +X
// face moves inward.
wall_x_trim = 3.5;   // mm

// Upper bolt hole position, measured down from the top of the body
top_bolt_offset_from_top = 12;

// Inside boss: cylindrical sleeve on the cavity side of the -X wall around
// the upper bolt hole. Reinforces the bolt mount with material around the
// 4 mm hole.
inside_boss_od     = 10;    // mm - OD (3 mm wall around 4 mm bolt hole)
inside_boss_length = 13;    // mm - extent into cavity in +X direction

// Nut holder block: rectangular block adjacent to the inside cyl boss on
// the -Y side. Provides material for the hand-screw nut nook with floor +
// ceiling capture. Overlaps the cylindrical boss so they merge into one
// solid mass.
nut_holder_wall_thickness = 1.5;
nut_holder_x      = inside_boss_length;                                 // mm - X depth into cavity from -X cavity face
nut_holder_y_to   = -6;                                                     // mm - +Y extent (block runs from -Y inner wall to here)
nut_holder_z      = (nut_holder_wall_thickness * 2) + hand_screw_nut_af;    // mm - vertical height (centered on upper_bolt_z)

// Hand-screw nut nook (rectangular slot inside the nut holder block).
// Opens on +X so the nut is loaded through the open outer face during
// assembly. Floor and ceiling within the block capture the nut vertically;
// the slot's -Y wall backs up the nut when the screw is tightened.
nut_nook_x_clear  = 0.5;    // mm - radial clearance past hex AV
nut_nook_y_clear  = 0.2;    // mm - axial clearance past nut thickness
nut_nook_z_clear  = 0.1;    // mm - vertical clearance past hex AF
nut_nook_y_center = -5.5;   // mm - Y of nut center along hand-screw path

// Hand-screw blind hole: enters from -Y, ends just past the bolt axis.
// Does NOT punch through the +Y wall.
hand_screw_blind_overshoot = 0.5;   // mm past bolt axis (into inside boss material)

// External top boss is hollowed into a stubby tube so the PCB bracket's
// round peg can insert into it. Wall thickness is the radial material left
// between the inlet (ID) and the boss OD.
top_boss_wall = 2.1;   // mm - radial wall of the boss tube

// Slope of the chamfers under the top boss and the inside boss / nut holder,
// which let both print without support. Measured from vertical: larger gives
// a smaller chamfer but a harder overhang to print. 55 matches the slope
// under the side nut holder, which prints without support. Use 50 or 45 if
// the underside droops.
chamfer_overhang_angle = 55;   // deg from vertical

// Rounded edges (matches the look of the original arm in the photo):
// - edge_corner_radius rounds the two -X (PCB-facing) vertical edges, the
//   ones running the full body height.
// - top_corner_radius adds a chamfer at the very top of the upper body.
// edge_corner_radius must stay smaller than wall_thickness * sqrt(2)/(1+sqrt(2))
// (~1.76 mm at wall_thickness = 3 mm) or the rounded corner cuts past the
// inner cavity wall.
edge_corner_radius = 1.5;   // mm
top_corner_radius  = 2;     // mm

// Top-edge style:
//   false = beveled (single flat chamfer slab — original look)
//   true  = rounded (quarter-circle profile, smooth dome)
// Default: beveled.
use_rounded_top = true;

// Arm label: two-line text engraved into the top of the rail base, inside the
// body cavity. Readable when looking straight down (-Z view). Set either line
// to "" to render only the other (or both "" to disable entirely).
render_arm_label     = true;   // master switch — false skips the engrave entirely
arm_label_line_1     = "WFK";
arm_label_line_2     = "";
arm_label_size       = 5.5;      // mm - character height
arm_label_line_spacing = arm_label_size * 1.3;  // mm - center-to-center between lines
arm_label_depth      = 0.6;    // mm - engrave depth into the rail base top
arm_label_x_center   = 4;   // mm - X center of text block on rail base top
arm_label_y_center   = 0;      // mm - Y center of text block on rail base top
arm_label_angle      = 90;     // deg - in-plane rotation (0 = along +X, 90 = along +Y)
arm_label_mirror     = false;  // flip text horizontally if it reads backwards
//arm_label_font       = "Goudy Stout:style=Bold";  // OpenSCAD font spec ("Family:style=Style")
//arm_label_font       = "Mistral:style=Bold";  // OpenSCAD font spec ("Family:style=Style")
//arm_label_font       = "Winter Wishes:style=Bold";  // OpenSCAD font spec ("Family:style=Style")
//arm_label_font       = "Forte:style=Bold";  // OpenSCAD font spec ("Family:style=Style")
arm_label_font       = "Comic Sans MS:style=Bold";  // OpenSCAD font spec ("Family:style=Style")

// Per-line text alignment. halign: "left" | "center" | "right".
// valign: "top" | "center" | "baseline" | "bottom". Each line is positioned
// independently relative to its own line center; useful for stacking lines of
// different lengths neatly (e.g., both "left" so they share a left edge).
arm_label_line_1_halign = "center";
arm_label_line_1_valign = "center";
arm_label_line_2_halign = "center";
arm_label_line_2_valign = "center";

// Rail base: rectangular box at the bottom of the body with a through-hole
// along the X axis. The fixed rail slides through the hole; the entire arm
// translates along the rail in X. The rail runs parallel to the retainer
// bolt axis. Wall thickness around the rail matches `wall_thickness`.
rail_y         = 30;     // mm - rail cross-section width  (Y axis)
rail_z         = 15;     // mm - rail cross-section height (Z axis)
rail_clearance = 0.2;    // mm - per-side slip-fit clearance around the rail
rail_base_x    = 40;     // mm - X length of the rail base (grip along the rail)
rail_base_corner_r = 2;  // mm - radius on the 4 outer corners (viewed along X)

// Screw plate mount: flat flange tabs on the bottom of the rail base sticking
// out in +Y and -Y, for screwing the holder down to a platform. Plate bottoms
// are flush with the rail base bottom so the whole mount sits flat. Only the
// 2 outer corners (at the far Y end of each plate) are rounded; screw holes
// will be added later.
screw_plate_x        = 29;   // mm - X width (centered on the rail base)
screw_plate_extend_y = 10;   // mm - Y extent past the rail base outer face
screw_plate_z        = 3;    // mm - plate thickness (Z)
screw_plate_corner_r = 2;    // mm - radius on the 2 outer corners

// One of the two screw plates is half-width to clear room for another part.
// Pick which Y side gets the half-width plate, and which X edge stays at its
// full-width position; the other X edge moves to the rail base X center
// (so the half plate ends up half the original X width).
screw_plate_half_y_dir  = +1;  // -1: -Y plate is half-width; +1: +Y plate is half-width
screw_plate_half_x_keep = +1;  // -1: keep -X edge; +1: keep +X edge

// Mounting screw through-holes in the screw plates. One hole is centered on
// the half-width plate; the other is on the full-width plate, centered on
// the half opposite to the half-width plate (so the two holes sit on a
// diagonal across the rail base).
screw_plate_screw_d = 4;       // mm - mounting screw diameter

// Side nut holder: a block on the outer Y face of the rail base (on the same
// Y side as the half-width screw plate), centered above the half-width
// plate's missing half. Captures a hand-screw nut for the rail-locking screw.
// The screw enters from the outer Y face, passes through the nut and the
// rail base wall, and presses against the rail to lock the arm in place
// along the rail. Reuses the same nut and screw size as the upper hand-screw.
side_nut_holder_x_size = screw_plate_x / 2;   // mm - X width (matches the empty area span)
side_nut_holder_corner_r = 1.5;               // mm - radius rounding all block edges/corners
// Wall around the side nut nook: floor, ceiling, and the outer screw-face
// wall get this thickness. The inner wall against the rail base stays at
// nut_holder_wall_thickness (it is backed by the rail base wall), and the
// -X back wall is set by side_nut_holder_x_size.
side_nut_holder_wall_thickness = 2.5;         // mm

// Plastic pin between the rail-locking hand-screw and the rail. The screw
// pushes the pin head; the pin shaft passes through the rail base outer
// wall and presses on the rail. Assembly: drop the pin in through the
// outer hole of the side nut holder so its head sits in a pocket cut into
// the rail base wall, then load the captive nut, then thread in the screw.
// All clearances are added directly to their named dimension (e.g.,
// pocket diameter = pin_head_d + pin_head_d_clearance).
pin_shaft_d              = 3;     // mm - pin shaft diameter
pin_shaft_d_clearance    = 0.2;   // mm - shaft hole diameter clearance
pin_head_d               = 4.5;   // mm - pin head diameter
pin_head_d_clearance     = 0.4;   // mm - head pocket diameter clearance
pin_head_thick           = 2.0;   // mm - pin head thickness (along screw axis)
pin_head_thick_clearance = 0.3;   // mm - head pocket axial clearance

// Outer hole on the side nut holder's outer Y face. Sized so the pin head
// (3.6 mm) drops through during assembly; the same bore carries the screw
// threads (4 mm) when the screw is later installed.
side_screw_outer_hole_d           = 4.5;     // mm - nominal outer-hole diameter
side_screw_outer_hole_d_clearance = 0.2;   // mm - outer-hole diameter clearance

//==============================================================================
// 3. TOLERANCES
//==============================================================================

bolt_clearance    = 0.35;  // mm - oversize on bolt through-holes
nut_pocket_depth  = 3;     // mm - hex pocket depth
eps               = 0.01;  // mm - epsilon to avoid coincident faces

//==============================================================================
// 4. RENDER QUALITY
//==============================================================================

// Use adaptive curve resolution instead of fixed segments.
// Matches typical FDM print resolution (~0.4mm nozzle), avoids excessive polygon count.
// Keeps previews fast and STL sizes small while maintaining smooth enough curves.
$fn = 0;   // Disable fixed segment count so $fa/$fs control detail

// Limit angular resolution: ~2° per segment.
// Provides good roundness for small holes/bosses without over-detailing.
$fa = 2;

// Limit linear segment length to ~0.4mm (≈ nozzle size).
// Prevents generating detail finer than the printer can reproduce.
$fs = 0.4;

//==============================================================================
// 5. DERIVED DIMENSIONS
//==============================================================================

// Outer body cross-section at any Z, by linear interpolation between the
// bottom (Z = 0) and the top (Z = body_height).
function body_outer_x_at(z) =
    body_x_bottom + (body_x_top - body_x_bottom) * z / body_height;
function body_outer_y_at(z) =
    body_y_bottom + (body_y_top - body_y_bottom) * z / body_height;

// Cavity = outer minus a wall on each side.
function cavity_x_at(z) = body_outer_x_at(z) - 2 * wall_thickness;
function cavity_y_at(z) = body_outer_y_at(z) - 2 * wall_thickness;

// Cavity dimensions at the bottom (used by the cavity tapered-box cut)
cavity_y_at_bottom = cavity_y_at(0);

// Upper bolt hole Z, measured down from the top of the body
upper_bolt_z = body_height - top_bolt_offset_from_top;

// Cavity stops wall_thickness below the top to leave a solid roof.
// cap_inner_x/y are the cavity inner dimensions at that capped height.
cavity_top_z = body_height - wall_thickness;
cap_inner_x  = cavity_x_at(cavity_top_z);
cap_inner_y  = cavity_y_at(cavity_top_z);

// Cavity inner dimensions at upper_bolt_z (Y gets +1 of headroom for the
// inside boss / nut holder cluster — room to breathe on the +Y side).
cavity_x_at_ub = cavity_x_at(upper_bolt_z);
cavity_y_at_ub = cavity_y_at(upper_bolt_z) + 1;

// Top boss attachment X. Position uses the body's -X face at the TOP of the
// boss's vertical extent (Z = upper_bolt_z + boss_radius), where the upper
// body is narrowest. This guarantees the boss reaches the wall at the top of
// its circle (no gap there); at lower Z the body extends further -X so the
// boss embeds into the wall — a clean union, not a gap.
top_boss_top_z   = upper_bolt_z + retainer_boss_od / 2;
top_boss_x_face  = -body_outer_x_at(top_boss_top_z) / 2;

// Rail base derived dimensions.
// Inner cavity = rail cross-section + slip-fit clearance per side.
// Outer       = cavity + wall_thickness per side.
rail_cavity_y     = rail_y + 2 * rail_clearance;
rail_cavity_z     = rail_z + 2 * rail_clearance;
rail_base_outer_y = rail_cavity_y + 2 * wall_thickness;
rail_base_outer_z = rail_cavity_z + 2 * wall_thickness;

// Top of the rail base meets the bottom of the body at Z = 0.
rail_base_top_z    = 0;
rail_base_bot_z    = rail_base_top_z - rail_base_outer_z;
rail_base_center_z = (rail_base_top_z + rail_base_bot_z) / 2;

// Side nut holder derived dimensions. The block sits on the outer Y face of
// the rail base (on the half-width plate's Y side), centered in X on the
// missing-half empty area, and centered in Z on the rail (so the screw axis
// runs through the rail). The block is the nut nook plus
// nut_holder_wall_thickness on the inner Y side (against the rail base) and
// side_nut_holder_wall_thickness on the outer Y side and both Z sides.
side_nut_nook_y_size     = hand_screw_nut_thick + 2 * nut_nook_y_clear;
side_nut_nook_z_size     = hand_screw_nut_af    + 2 * nut_nook_z_clear;
side_nut_holder_y_size   = nut_holder_wall_thickness + side_nut_nook_y_size
                           + side_nut_holder_wall_thickness;
side_nut_holder_z_size   = side_nut_nook_z_size + 2 * side_nut_holder_wall_thickness;
side_nut_holder_x_center = -wall_x_trim / 2
                           - screw_plate_half_x_keep * screw_plate_x / 4;
side_nut_holder_y_inner  = screw_plate_half_y_dir * rail_base_outer_y / 2;
side_nut_holder_y_center = side_nut_holder_y_inner
                           + screw_plate_half_y_dir * side_nut_holder_y_size / 2;
side_nut_holder_y_outer  = side_nut_holder_y_inner
                           + screw_plate_half_y_dir * side_nut_holder_y_size;
side_nut_holder_z_center = rail_base_center_z;
// Nut nook Y center: one nut_holder_wall_thickness out from the rail base face.
side_nut_nook_y_center   = side_nut_holder_y_inner
                           + screw_plate_half_y_dir
                             * (nut_holder_wall_thickness + side_nut_nook_y_size / 2);

// Side nut holder pin-bore stages along the screw Y axis:
//   1) Outer hole: full-bore through both block walls and the nut nook —
//      lets the pin head drop in during assembly and clears the screw.
//   2) Pocket: cut into the rail base outer wall, captures the pin head;
//      the wall material left between the pocket back and the cavity acts
//      as a shoulder that catches the pin head's flange.
//   3) Shaft hole: continues from the pocket back through the rest of the
//      rail base wall and into the cavity so the pin shaft can press the
//      rail.
side_pin_pocket_d      = pin_head_d  + pin_head_d_clearance;
// Outer hole must be at least as wide as the pocket so the pin head can pass
// through it during assembly; take the max of the configured outer-hole
// diameter and the pocket diameter.
side_pin_outer_hole_d  = max(side_screw_outer_hole_d + side_screw_outer_hole_d_clearance,
                             side_pin_pocket_d);
side_pin_pocket_y      = pin_head_thick + pin_head_thick_clearance;
side_pin_shaft_hole_d  = pin_shaft_d + pin_shaft_d_clearance;
side_pin_pocket_back_y = side_nut_holder_y_inner
                         - screw_plate_half_y_dir * side_pin_pocket_y;

//==============================================================================
// 6. HELPER MODULES
//==============================================================================

// Centered tapered box: hull of two thin centered slabs at z_bot and z_top.
module tapered_box(x_bot, y_bot, x_top, y_top, z_bot, z_top) {
    hull() {
        translate([0, 0, z_bot])
            cube([x_bot, y_bot, eps], center = true);
        translate([0, 0, z_top])
            cube([x_top, y_top, eps], center = true);
    }
}

// Slab of thickness eps with rounded -X corners and sharp +X corners.
// Used as a layer in hull() to build a tapered body whose -X (PCB-facing)
// vertical edges are rounded. The +X side is left sharp because that face
// is open in the C-channel anyway.
module rounded_slab_2d(x, y, r) {
    union() {
        // Main rectangle from -x/2+r to +x/2 in X, full y in Y
        translate([-x/2 + r, -y/2, 0])
            cube([x - r, y, eps]);
        // -X strip between the two rounded corners
        translate([-x/2, -y/2 + r, 0])
            cube([r, y - 2 * r, eps]);
        // Two rounded corners
        translate([-x/2 + r, -y/2 + r, 0])
            cylinder(r = r, h = eps);
        translate([-x/2 + r, +y/2 - r, 0])
            cylinder(r = r, h = eps);
    }
}

// Tapered body with rounded -X vertical edges and an optional top-edge
// treatment. r_corner: vertical-edge radius. r_top: top-edge radius
// (0 = sharp top). The top is either beveled (single flat chamfer) or
// rounded (quarter-circle profile sampled with N slabs hulled together),
// chosen by the global `use_rounded_top` flag.
module rounded_tapered_body(x_bot, y_bot, x_top, y_top, z_bot, z_top,
                            r_corner, r_top = 0) {
    if (r_top > 0) {
        z_round_start = z_top - r_top;
        z_frac        = (z_round_start - z_bot) / (z_top - z_bot);
        x_at_round    = x_bot + (x_top - x_bot) * z_frac;
        y_at_round    = y_bot + (y_top - y_bot) * z_frac;
        union() {
            // Main body up to where the top treatment starts
            hull() {
                translate([0, 0, z_bot])
                    rounded_slab_2d(x_bot, y_bot, r_corner);
                translate([0, 0, z_round_start])
                    rounded_slab_2d(x_at_round, y_at_round, r_corner);
            }
            if (use_rounded_top) {
                // Rounded top cap: quarter-circle profile sampled with N
                // slabs hulled together.
                n_top_samples = 12;
                hull() {
                    for (i = [0 : n_top_samples]) {
                        angle    = (i / n_top_samples) * 90;
                        inset    = r_top * (1 - cos(angle));
                        dz       = r_top * sin(angle);
                        z_sample = z_round_start + dz;
                        x_sample = max(x_at_round - 2 * inset, 2 * r_corner + eps);
                        y_sample = max(y_at_round - 2 * inset, 2 * r_corner + eps);
                        translate([0, 0, z_sample])
                            rounded_slab_2d(x_sample, y_sample, r_corner);
                    }
                }
            } else {
                // Beveled top cap: single flat chamfer slab from the
                // full cross-section at z_round_start to a smaller
                // cross-section at z_top.
                hull() {
                    translate([0, 0, z_round_start])
                        rounded_slab_2d(x_at_round, y_at_round, r_corner);
                    translate([0, 0, z_top])
                        rounded_slab_2d(
                            max(x_at_round - 2 * r_top, 2 * eps),
                            max(y_at_round - 2 * r_top, 2 * eps),
                            max(r_corner - r_top, eps));
                }
            }
        }
    } else {
        hull() {
            translate([0, 0, z_bot])
                rounded_slab_2d(x_bot, y_bot, r_corner);
            translate([0, 0, z_top])
                rounded_slab_2d(x_top, y_top, r_corner);
        }
    }
}

// Hex pocket along +Z, sized across-flats. cylinder($fn=6) is across-vertices,
// so scale by 1/cos(30) to get the desired across-flats dimension.
module hex_pocket(af, depth) {
    cylinder(d = af / cos(30), h = depth, $fn = 6);
}

//==============================================================================
// 7. COMPONENT MODULES
//==============================================================================

// Body: the single tapered C-channel from the rail base (Z = 0) up to the
// top cap (Z = body_height). Outer is open on +X (three walls: -X, +Y, -Y);
// a solid top cap of wall_thickness seals the top. The cavity is open at
// the bottom so it merges into the rail base interior.
module body() {
    difference() {
        // Outer trimmed by wall_x_trim on the +X side (the open side).
        // Width is reduced and the body shifted -X by half the trim, keeping
        // the -X wall position unchanged. -X vertical edges are rounded;
        // top edges chamfered.
        translate([-wall_x_trim / 2, 0, 0])
            rounded_tapered_body(body_x_bottom - wall_x_trim, body_y_bottom,
                                 body_x_top - wall_x_trim, body_y_top,
                                 0, body_height,
                                 edge_corner_radius, top_corner_radius);
        // Cavity, shifted +X by wall_thickness so it punches the +X wall
        // entirely while leaving the -X wall intact at full thickness.
        // Open at the bottom (merges into the rail base interior); sealed
        // at the top by wall_thickness.
        translate([wall_thickness, 0, 0])
            tapered_box(body_x_bottom, cavity_y_at_bottom,
                        cap_inner_x + 2 * wall_thickness, cap_inner_y,
                        0 - eps, cavity_top_z);
    }
}

// Inside cylindrical boss: round wall around the upper bolt hole on the
// cavity side of the -X wall. Sits coaxial with the bolt hole; will be cut
// open by upper_bolt_hole() to form a sleeve.
module inside_cyl_boss() {
    cavity_x_face = -cavity_x_at_ub / 2;
    translate([cavity_x_face, 0, upper_bolt_z])
        rotate([0, 90, 0])
            cylinder(d = inside_boss_od, h = inside_boss_length);
}

// Nut holder: rectangular block on the -Y side of the inside cyl boss, hosts
// the captive hand-screw nut. Overlaps the cylindrical boss so the two merge.
module nut_holder() {
    cavity_x_face = -cavity_x_at_ub / 2;
    cavity_y_face = -cavity_y_at_ub / 2;
    by_size  = nut_holder_y_to - cavity_y_face;
    bx_center = cavity_x_face + nut_holder_x / 2;
    by_center = ((cavity_y_face + nut_holder_y_to) / 2);
    translate([bx_center, by_center, upper_bolt_z])
        cube([nut_holder_x, by_size, nut_holder_z], center = true);
}

// Boss on the inner side face (-X side) at the upper bolt height.
// Matches the original arm boss so the PCB bracket can remount here.
// Positioned at top_boss_x_face — the body's -X face at the TOP of the boss
// circle — so the boss reaches the body all the way around its perimeter
// despite the upper-body taper.
module top_boss() {
    translate([top_boss_x_face, 0, upper_bolt_z])
        rotate([0, -90, 0])
            cylinder(d = retainer_boss_od, h = retainer_boss_protrude);
}

// Top boss with self-supporting taper. Hull pulls the boss's underside down
// to a point inside the body -X wall, so it prints without support and uses
// little filament.
module top_boss_supported() {
    // Lowest point that keeps every face of the taper within
    // chamfer_overhang_angle. The faces fan out from the point like a cone.
    // A cone of that half-angle clears the boss's front rim when it touches a
    // sphere, centered on the boss at the wall, that passes through the rim.
    // (Boss protrusion / tan(angle) is only enough straight below the boss;
    // the flanks beside it would come out about 2 deg too flat.)
    rim_distance = sqrt(pow(retainer_boss_od / 2, 2) + pow(retainer_boss_protrude, 2));
    z_anchor     = upper_bolt_z - rim_distance / sin(chamfer_overhang_angle);
    hull() {
        top_boss();
        // The body widens toward the bottom, so this point is inside the wall.
        translate([top_boss_x_face, 0, z_anchor])
            cube(eps, center = true);
    }
}

// Inside cluster (cyl boss + nut holder) with self-supporting taper. Hull
// blends both pieces into a single body and pulls the underside down to a
// point inside the cavity -X wall, below the bolt hole, so the cluster
// prints without support and uses little filament. Replaces the bare
// cyl_boss + nut_holder hull in long_arm().
module inside_cluster_supported() {
    // Depth of the point inside the -X wall, for a clean union.
    overlap = wall_thickness / 2;

    cluster_bottom_z = upper_bolt_z - max(inside_boss_od / 2, nut_holder_z / 2);
    cluster_tip_x    = -cavity_x_at_ub / 2 + max(inside_boss_length, nut_holder_x);

    // Drop that puts the steepest line of the underside, from the cluster's
    // +X tip to the point in the -X wall, at chamfer_overhang_angle.
    // That wall leans away by x_taper_rate / 2 per mm of drop, so:
    //   run at zero drop + z_drop * x_taper_rate / 2 = z_drop * tan(angle)
    x_taper_rate     = (body_x_bottom - body_x_top) / body_height;
    run_at_zero_drop = cluster_tip_x + cavity_x_at(cluster_bottom_z) / 2 + overlap;
    z_drop   = run_at_zero_drop / (tan(chamfer_overhang_angle) - x_taper_rate / 2);
    z_anchor = cluster_bottom_z - z_drop;

    // The point follows the cavity -X face at its own Z. Reusing the face
    // from upper_bolt_z would leave the tip hanging in the cavity.
    anchor_x = -cavity_x_at(z_anchor) / 2 - overlap;

    hull() {
        inside_cyl_boss();
        nut_holder();
        translate([anchor_x, 0, z_anchor])
            cube(eps, center = true);
    }
}

// Top boss inlet: hollows the external boss into a tube (stubby pipe) so
// the PCB bracket's round peg can insert into it. Cuts a cylindrical pocket
// through the full boss protrusion, stopping at top_boss_x_face (the boss's
// inner attachment plane). The wall material behind the inlet stays intact
// and continues to carry the bolt hole.
module top_boss_inlet() {
    inlet_id = retainer_boss_od - 2 * top_boss_wall;
    translate([top_boss_x_face - retainer_boss_protrude - eps, 0, upper_bolt_z])
        rotate([0, 90, 0])
            cylinder(d = inlet_id, h = retainer_boss_protrude + eps);
}

// Rail base: rectangular box at the bottom of the arm. A rectangular rail
// (rail_y x rail_z cross-section) slides through it along the X axis, so
// the entire arm translates along the rail. Top of the base meets the
// bottom of the body at Z = 0. Centered on Y = 0 (rail/bolt
// axis); centered in X on the body's outer center (-wall_x_trim/2).
module rail_base() {
    bx = rail_base_x;
    by = rail_base_outer_y;
    bz = rail_base_outer_z;

    cx = bx + 2 * eps;       // through-hole punches all the way through X
    cy = rail_cavity_y;
    cz = rail_cavity_z;

    r = min(rail_base_corner_r, by / 2 - eps, bz / 2 - eps);

    translate([-wall_x_trim / 2, 0, rail_base_center_z]) {
        difference() {
            // Outer body: hull of 4 X-aligned cylinders at the corners,
            // rounding the 4 edges visible looking along the X axis.
            hull() {
                for (dy = [-1, 1], dz = [-1, 1])
                    translate([0, dy * (by / 2 - r), dz * (bz / 2 - r)])
                        rotate([0, 90, 0])
                            cylinder(r = r, h = bx, center = true);
            }
            cube([cx, cy, cz], center = true);
        }
    }
}

// Screw plates: flat flange tabs on the bottom of the rail base sticking out
// in +Y and -Y. Bottoms flush with rail_base_bot_z so the assembly sits flat
// on a platform. Each plate's inner Y end overlaps the rail base by
// wall_thickness so the union covers the rail base bottom-corner rounding;
// the outer Y end has 2 rounded corners.
module screw_plates() {
    overlap = wall_thickness;
    plate_y_total = screw_plate_extend_y + overlap;
    r = screw_plate_corner_r;

    for (y_dir = [-1, +1]) {
        is_half = (y_dir == screw_plate_half_y_dir);
        plate_w = is_half ? screw_plate_x / 2 : screw_plate_x;
        // Half plate shifts so the kept X edge stays at its full-width
        // position; the cut X end ends at the rail base X center.
        x_shift = is_half ? screw_plate_half_x_keep * screw_plate_x / 4 : 0;

        translate([-wall_x_trim / 2 + x_shift,
                   y_dir * (rail_base_outer_y / 2 - overlap),
                   rail_base_bot_z])
            linear_extrude(height = screw_plate_z)
                hull() {
                    // Inner sharp edge at local y = 0 (sits inside the rail base)
                    translate([-plate_w / 2, -eps / 2])
                        square([plate_w, eps]);
                    // Outer rounded corners at local y = y_dir * (plate_y_total - r)
                    translate([-plate_w / 2 + r, y_dir * (plate_y_total - r)])
                        circle(r = r);
                    translate([+plate_w / 2 - r, y_dir * (plate_y_total - r)])
                        circle(r = r);
                }
    }
}

// Side nut holder block: rectangular block on the outer Y face of the rail
// base (on the half-width plate's Y side), centered above the missing-half
// of the screw plate. Sized as the nut nook plus side_nut_holder_wall_thickness
// on each Y and Z side; centered on the rail in Z so the screw axis runs
// through the rail. The underside is
// hulled down to the rail base bottom edge at the bed, producing a sloped
// self-supporting print face — no support material needed under the block.
module side_nut_holder() {
    r  = side_nut_holder_corner_r;
    hx = side_nut_holder_x_size / 2 - r;
    hy = side_nut_holder_y_size / 2 - r;
    hz = side_nut_holder_z_size / 2 - r;

    // Truncated box: full X/Z extent; Y truncated by r on the outer-Y end.
    // Keeps the inner-Y face (against rail base), all 4 inner-Y corners,
    // and all 4 Y-axis edges sharp. Outer-Y face perimeter rounded by the
    // 4 corner spheres below.
    box_y_size   = side_nut_holder_y_size - r;
    box_y_center = side_nut_holder_y_inner
                   + screw_plate_half_y_dir * box_y_size / 2;

    // Anchor strip on the bed plane, reaching in from the rail base outer Y
    // face past the rail base bottom-corner rounding. The inner edge sits
    // midway between the corner's tangent line (rail_base_corner_r) and the
    // screw plate's inner edge (wall_thickness); landing on either one
    // trips CGAL's union.
    ay_span = (rail_base_corner_r + wall_thickness) / 2;
    ay = side_nut_holder_y_inner - screw_plate_half_y_dir * ay_span / 2;
    az = rail_base_bot_z + eps / 2;

    hull() {
        // Sharp truncated box: sharp inner-Y face + sharp Y-axis edges.
        translate([side_nut_holder_x_center, box_y_center, side_nut_holder_z_center])
            cube([side_nut_holder_x_size, box_y_size, side_nut_holder_z_size],
                 center = true);
        // 4 corner spheres on the outer-Y end — round only the outer-Y
        // face perimeter (4 outer corners + 4 outer-face edges).
        for (sx = [-1, +1], sz = [-1, +1])
            translate([side_nut_holder_x_center + sx * hx,
                       side_nut_holder_y_center + screw_plate_half_y_dir * hy,
                       side_nut_holder_z_center + sz * hz])
                sphere(r = r);
        // Sharp anchor strip on the bed at the rail base outer face. Hull
        // pulls the block's outer-bottom edge down to here along a flat
        // self-supporting slope (~38° from horizontal) and fills the rail
        // base bottom-corner rounding under the block. Strip is sharp (no
        // sphere) so the slope's bottom edge stays a hard line on the bed.
        translate([side_nut_holder_x_center, ay, az])
            cube([side_nut_holder_x_size, ay_span, eps], center = true);
    }
}

//==============================================================================
// 8. SUBTRACTIONS (holes + nut pockets)
//==============================================================================

// Upper bolt hole: through the top boss, the upper body, AND the inside
// cylindrical boss on the cavity side. The inside boss's +X tip can reach
// further out than the body's +X face once the upper body has tapered narrow
// (large body_height), so the far end is taken as the max of the two.
module upper_bolt_hole() {
    x_outer_half = body_outer_x_at(upper_bolt_z) / 2;
    inside_boss_tip_x = -cavity_x_at_ub / 2 + inside_boss_length;
    start_x = -x_outer_half - retainer_boss_protrude - eps;
    end_x   = max(x_outer_half, inside_boss_tip_x) + eps;
    L = end_x - start_x;
    translate([start_x, 0, upper_bolt_z])
        rotate([0, 90, 0])
            cylinder(d = retainer_bolt_hole_d + bolt_clearance, h = L);
}

// Hand-screw blind hole along Y at upper_bolt_z. Enters from -Y outer face,
// passes through -Y wall, captive nut, cavity material, and into the inside
// cylindrical boss. Stops just past the bolt axis so the screw tip presses
// on the retainer bolt. Does NOT punch through to +Y — blind on +Y side.
//
// Start uses the body's widest -Y face position (the bottom, Z = 0) so the
// hole punches cleanly despite the body taper.
module hand_screw_subtractions() {
    start_y = -body_y_bottom / 2 - eps;
    end_y   = hand_screw_blind_overshoot;
    translate([0, start_y, upper_bolt_z])
        rotate([-90, 0, 0])
            cylinder(d = hand_screw_thread_d + bolt_clearance,
                     h = end_y - start_y);
}

// Nut nook: rectangular slot inside the inside boss, holding the hand-screw
// hex nut. Open on +X (extends well past the +X face of the body so the nut
// is loaded from outside through the open cavity). Floor and ceiling within
// the boss block capture the nut vertically; the slot's -Y end backs up the
// nut axially when the screw is tightened.
module nut_nook_subtraction() {
    nut_av = hand_screw_nut_af / cos(30);
    nx = nut_av                + 2 * nut_nook_x_clear;   // X: hex AV + clearance
    ny = hand_screw_nut_thick  + 2 * nut_nook_y_clear;   // Y: nut thickness + clearance
    nz = hand_screw_nut_af     + 2 * nut_nook_z_clear;   // Z: hex AF + clearance

    // Slot extends from -nx/2 (deepest into block) to well past the +X face
    // of the body so it is fully open on +X.
    slot_x_min = -nx / 2;
    slot_x_far = body_x_bottom / 2 + 20;
    slot_x_size  = slot_x_far - slot_x_min;
    slot_x_center = (slot_x_min + slot_x_far) / 2;

    // Nut-stop wedge: triangular fill at the slot's back-top corner. Its
    // hypotenuse slopes at 60° from horizontal (matches the hex face
    // orientation), so when the nut slides in -X its upper-left hex face
    // mates flush with the slope and the leftmost hex vertex lands at
    // X = -s. That puts the nut center (and threaded hole) on the screw
    // axis at X = 0. The slope also gives the slot a self-supporting
    // ceiling at the back so the print needs no support there.
    s             = hand_screw_nut_af / sqrt(3);   // hex side length (AF = s*sqrt(3))
    slope_start_x = -s;                             // nut leftmost vertex stop
    slope_x_run   = nz / (2 * sqrt(3));             // 60° slope reaches slot top

    difference() {
        // Original rectangular slot.
        translate([slot_x_center, nut_nook_y_center, upper_bolt_z])
            cube([slot_x_size, ny, nz], center = true);
        // Wedge inside the slot: pentagon profile filling the back of the
        // slot from the floor (z = upper_bolt_z - nz/2) all the way to the
        // top. Lower half is a vertical wall at slope_start_x (acts as the
        // slot's back wall behind the nut floor); upper half slopes at 60°
        // to mate with the hex face. Subtracted from the slot, so the body
        // retains this pentagon as solid material — no void behind the
        // slope when printed.
        translate([0, nut_nook_y_center, 0])
            rotate([90, 0, 0])
                linear_extrude(height = ny + 2 * eps, center = true)
                    polygon([
                        [slot_x_min,                  upper_bolt_z - nz / 2],
                        [slope_start_x,               upper_bolt_z - nz / 2],
                        [slope_start_x,               upper_bolt_z],
                        [slope_start_x + slope_x_run, upper_bolt_z + nz / 2],
                        [slot_x_min,                  upper_bolt_z + nz / 2],
                    ]);
    }
}

// Screw plate mounting holes: one through the half-width plate (centered on
// it) and one through the full-width plate at its OPPOSITE half (i.e. mirrored
// across both rail base axes), so the two screws sit on a diagonal.
module screw_plate_holes() {
    hole_d  = screw_plate_screw_d + bolt_clearance;
    x_base  = -wall_x_trim / 2;
    x_off   = screw_plate_x / 4;                              // half-of-half center
    y_off   = rail_base_outer_y / 2 + screw_plate_extend_y / 2; // center of the exposed flange
    z_start = rail_base_bot_z - eps;
    h       = screw_plate_z + 2 * eps;

    // Hole in the half-width plate
    translate([x_base + screw_plate_half_x_keep * x_off,
               screw_plate_half_y_dir * y_off,
               z_start])
        cylinder(d = hole_d, h = h);

    // Hole in the full-width plate, on the half opposite to the half-width plate
    translate([x_base - screw_plate_half_x_keep * x_off,
               -screw_plate_half_y_dir * y_off,
               z_start])
        cylinder(d = hole_d, h = h);
}

// Side nut nook: rectangular slot inside the side nut holder block, holding
// the rail-locking hand-screw nut. Open on +X (extends well past the +X face
// of the block so the nut is loaded from outside in -X direction). Floor and
// ceiling within the block capture the nut vertically; the slot's outer-Y
// end backs up the nut axially when the screw is tightened.
module side_nut_nook_subtraction() {
    nut_av = hand_screw_nut_af / cos(30);
    nx = nut_av                + 2 * nut_nook_x_clear;   // X: hex AV + clearance
    ny = side_nut_nook_y_size;                           // Y: nut thickness + clearance
    nz = side_nut_nook_z_size;                           // Z: hex AF + clearance

    // Slot extends from -nx/2 (deepest into block) to well past the +X face
    // of the block (open for nut loading from +X).
    slot_x_min    = side_nut_holder_x_center - nx / 2;
    slot_x_far    = side_nut_holder_x_center + side_nut_holder_x_size / 2 + 20;
    slot_x_size   = slot_x_far - slot_x_min;
    slot_x_center = (slot_x_min + slot_x_far) / 2;

    // Nut-stop wedge: same 60° hex-face slope as the upper nut nook so the
    // nut self-aligns with the screw axis and the slot's back ceiling
    // prints without support. Slope start placed so the nut leftmost
    // vertex lands at side_nut_holder_x_center - s, putting the nut center
    // on the screw axis at side_nut_holder_x_center.
    s             = hand_screw_nut_af / sqrt(3);
    slope_start_x = side_nut_holder_x_center - s;
    slope_x_run   = nz / (2 * sqrt(3));

    difference() {
        translate([slot_x_center, side_nut_nook_y_center, side_nut_holder_z_center])
            cube([slot_x_size, ny, nz], center = true);
        // Pentagon wedge: vertical back wall (lower half) + 60° slope
        // (upper half), solid all the way down to the slot floor so there
        // is no void behind the slope when printed.
        translate([0, side_nut_nook_y_center, 0])
            rotate([90, 0, 0])
                linear_extrude(height = ny + 2 * eps, center = true)
                    polygon([
                        [slot_x_min,                  side_nut_holder_z_center - nz / 2],
                        [slope_start_x,               side_nut_holder_z_center - nz / 2],
                        [slope_start_x,               side_nut_holder_z_center],
                        [slope_start_x + slope_x_run, side_nut_holder_z_center + nz / 2],
                        [slot_x_min,                  side_nut_holder_z_center + nz / 2],
                    ]);
    }
}

// Rail-locking pin bore: 3-stage hole along Y from the outer Y face of the
// side nut holder into the rail cavity. The screw threads engage with the
// captive nut and presses on the plastic pin head; the pin head sits in a
// pocket cut into the rail base outer wall; the pin shaft passes through
// the rest of the wall into the cavity to press on the rail.
module side_screw_subtraction() {
    // Stage 1 — Outer hole: full-bore through both block walls and the nut
    // nook. Sized so the pin head drops through during assembly; the same
    // bore clears the screw threads when the screw is later installed.
    L_outer = side_nut_holder_y_size + 2 * eps;
    translate([side_nut_holder_x_center,
               side_nut_holder_y_outer + screw_plate_half_y_dir * eps,
               side_nut_holder_z_center])
        rotate([screw_plate_half_y_dir * 90, 0, 0])
            cylinder(d = side_pin_outer_hole_d, h = L_outer);

    // Stage 2 — Pin head pocket: cut into the rail base outer wall starting
    // at the rail base outer Y face. Captures the pin head; the remaining
    // wall material between the pocket back and the cavity acts as a
    // shoulder that catches the pin head's flange.
    L_pocket = side_pin_pocket_y + 2 * eps;
    translate([side_nut_holder_x_center,
               side_nut_holder_y_inner + screw_plate_half_y_dir * eps,
               side_nut_holder_z_center])
        rotate([screw_plate_half_y_dir * 90, 0, 0])
            cylinder(d = side_pin_pocket_d, h = L_pocket);

    // Stage 3 — Pin shaft hole: continues from the pocket back through the
    // rest of the rail base wall and into the cavity, so the pin shaft tip
    // can press on the rail.
    L_shaft = abs(side_pin_pocket_back_y) + 2 * eps;
    translate([side_nut_holder_x_center,
               side_pin_pocket_back_y + screw_plate_half_y_dir * eps,
               side_nut_holder_z_center])
        rotate([screw_plate_half_y_dir * 90, 0, 0])
            cylinder(d = side_pin_shaft_hole_d, h = L_shaft);
}

// Arm label engrave: text indented into the top of the rail base, inside the
// body cavity. Floor is at z = rail_base_top_z (= 0); subtraction
// extrudes downward by arm_label_depth, with eps overshoot above the floor
// (overshoot lives inside the cavity void, so no body material is removed).
// Readable from above (-Z view).
module arm_label_subtraction() {
    if (render_arm_label && (len(arm_label_line_1) > 0 || len(arm_label_line_2) > 0)) {
        translate([arm_label_x_center, arm_label_y_center,
                   rail_base_top_z - arm_label_depth])
            linear_extrude(height = arm_label_depth + eps)
                rotate([0, 0, arm_label_angle])
                    mirror([arm_label_mirror ? 1 : 0, 0, 0]) {
                        if (len(arm_label_line_1) > 0)
                            translate([0, arm_label_line_spacing / 2, 0])
                                text(arm_label_line_1,
                                     size   = arm_label_size,
                                     font   = arm_label_font,
                                     halign = arm_label_line_1_halign,
                                     valign = arm_label_line_1_valign);
                        if (len(arm_label_line_2) > 0)
                            translate([0, -arm_label_line_spacing / 2, 0])
                                text(arm_label_line_2,
                                     size   = arm_label_size,
                                     font   = arm_label_font,
                                     halign = arm_label_line_2_halign,
                                     valign = arm_label_line_2_valign);
                    }
    }
}

//==============================================================================
// 9. TOP-LEVEL LONG ARM PIECE
//==============================================================================

module long_arm() {
    // Lift so the bottom of the rail base sits at Z = 0.
    translate([0, 0, rail_base_outer_z])
    difference() {
        union() {
            body();
            top_boss_supported();
            // Inside cluster (cyl boss + nut holder) with self-supporting
            // taper. Hull blends the boss into the rectangular block and
            // tapers both down to a point on the cavity wall so they print
            // without support. Interior nut nook and bolt hole are still
            // subtracted below, so the nut pocket is preserved.
            inside_cluster_supported();
            rail_base();
            screw_plates();
            side_nut_holder();
        }
        upper_bolt_hole();
        top_boss_inlet();
        hand_screw_subtractions();
        nut_nook_subtraction();
        screw_plate_holes();
        side_nut_nook_subtraction();
        side_screw_subtraction();
        arm_label_subtraction();
    }
}

//==============================================================================
// 10. ASSEMBLY
//==============================================================================
// Renders both pieces side by side. For printing, render long_arm() alone
// and duplicate / mirror in the slicer, or comment out one branch.
//==============================================================================

assembly_gap = 60;  // mm - visual separation in preview

module assembly() {
    translate([assembly_gap / 2, 0, 0])
        long_arm();

    if (render_mirrored_piece)
        translate([-assembly_gap / 2, 0, 0])
            mirror([1, 0, 0])
                long_arm();
}

assembly();
