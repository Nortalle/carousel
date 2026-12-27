// Top frame, P-11 to P-13: the steel frame on the top edges of a tray's side
// and back walls (ADR-0034), its corners made as ADR-0037 sets them. Two side bars (P-11)
// and a back bar (P-12) of flat bar 20 x 4 (H-13) lie flat on the walls'
// top edges, flush with their outer faces, the walls cut lower by the bar's
// thickness so the tray keeps its height. The side bars run from where the
// side wall reaches its full height (side_full_x) to the back; the back bar
// runs between them. Under each back corner a plate (P-13) cut from flat bar
// 40 x 4 (H-14) lies in a notch of the walls' tops and joins the two bars:
// each bar holds to it with two countersunk M4 screws (H-09) tapped into
// the plate, preloaded, so the corner carries the moment that makes the
// side bars hold the walls' tops. Two 3.5 x 30 mm wood screws (H-15) hold
// each side bar down into its wall's top edge, three the back bar. The
// countersinks are cut a little over the ISO 10642 and DIN 7997 heads, so
// no head stands above the tray's top (K-05).
//
// Coordinates: tray coordinates, as tray-box.scad: x along the depth from
// the tray's front, y across the width from the left side wall's outer
// face, z up from the tray's bottom.
//
// Traces to: P-11, P-12, P-13, H-09, H-13, H-14, H-15; SC-10, SC-11, SC-12,
// SC-21, SC-40; ADR-0034, ADR-0036, ADR-0037; K-02, K-04, K-05, K-08; R-36.
//
// Estimates used (see cad/lib/parameters.scad): the corner's moment and
// force and the bar screws' load from the grillage, the tightening torque
// and the thread and head friction that give the preload, the load factor,
// the countersinks' over-cut.
//
// Breaking runs (each must stop with ERROR):
//   -D 'clamp_torque_m4=1200'              (the corner plate slips under the corner's moment)
//   -D 'top_frame_plate_bar=[40,3]'        (too little thread in the plate)
//   -D 'wood_screw_head=9'                 (a wood screw's countersink breaks out of the bar's outer edge)
//   -D 'wood_screw=4' -D 'wood_screw_head=8'  (the 4 mm screw's countersink leaves too little of the bar's edge)
//   -D 'top_frame_plate_screw_spacing=30'  (the bars' screws leave too little steel at the plate's edges)
//   -D 'top_frame_wall_screws=4'           (a side bar's wall screws come too close together)
//
// Render: scripts/render-parts.sh (build/parts/top-frame.png).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>
use <tray-box.scad>

bar = top_frame_bar;
plate = top_frame_plate;
plate_t = top_frame_plate_bar[1];
side_length = tray_depth - side_full_x;
back_length = tray_outer_width - 2 * bar[0];
plate_screws = top_frame_plate_screws;     // left plate; the right one mirrored
plate_screw_length = bar[1] + plate_t;     // M4 through the bar, its tip flush with the plate's underside
edge_min = 1.2 * screw_small_hole;         // EN 1993-1-8, table 3.3: least end and edge distance, 1.2 d0 (S-96)
// Screws through the side bar into its wall (y at the wall's mid-thickness)
// and through the back bar into the back wall.
wall_screw_y = tray_wall / 2;
back_screw_x = tray_depth - tray_wall / 2;
side_screws = top_frame_side_screw_x;
back_screws = top_frame_back_screw_y;
wood_csk = wood_screw_head + screw_countersink_over;   // the countersinks as cut
m4_csk = screw_small_head + screw_countersink_over;
ligament = wall_screw_y - wood_csk / 2;               // steel between a wood screw's countersink and the bar's outer edge
wall_bite = box_screw_length - bar[1];
// A 90 degree countersink is as deep as half its widening; the head's top
// sits half the over-cut below the bar's top, the cone's tip at least 1 mm
// above the bar's underside.
csk_depths = [(m4_csk - screw_small_hole) / 2, (wood_csk - wood_screw_hole) / 2];
head_below = screw_countersink_over / 2;
// The corner: the side bar's moment and force go into the plate through its
// two screws, then into the back bar through the back bar's two. Each screw
// carries the moment as a couple and half the force, with the load factor,
// and must not slip on the preload's friction. The preload comes from the
// torque by VDI 2230 (parameters.scad), about 1.9 kN at 2 N m.
corner_screw_load = load_factor * (top_frame_corner_moment / top_frame_plate_screw_spacing + top_frame_corner_force / 2);
slip_capacity = clamp_friction * clamp_preload_m4;
// Edge distances of the plate's screws.
plate_edges = [for (s = plate_screws) min(s[0] - top_frame_plate_x, tray_depth - s[0], s[1], plate[1] - s[1])];
// Masses.
frame_mass = (2 * side_length + back_length) * bar[0] * bar[1] * steel_density / 1e9 + 2 * plate[0] * plate[1] * plate_t * steel_density / 1e9;
frame_wood_screws = 2 * len(side_screws) + len(back_screws);
function top_frame_mass() = frame_mass;                 // for tray-3d.scad
function top_frame_wood_screws() = frame_wood_screws;   // H-15 per tray
function top_frame_plate_screw_length() = plate_screw_length;

run_checks = true;
if (run_checks) {
  assert(top_frame_plate_bar[0] == plate[0], "the corner plate is cut from H-14 across its width: its depth must be the bar's width");
  assert(plate[1] > bar[0] + top_frame_plate_screw_spacing && plate[0] >= bar[0] + top_frame_plate_screw_spacing / 2, "the corner plate is too small for the bars' screws");
  assert(min(plate_edges) >= edge_min - 0.01, str("a plate screw is ", min(plate_edges), " mm from the plate's edge, under ", edge_min));
  echo("CHECK", "corner plate screws: two per bar, at least 1.2 d0 from the plate's edges (EN 1993-1-8)", plate_edges, ">=", edge_min, "ok");
  assert(corner_screw_load <= slip_capacity, str("a corner screw takes ", corner_screw_load, " N, over the ", slip_capacity, " N its preload holds by friction"));
  echo("CHECK", "corner plate holds the corner's moment by the screws' preload (", clamp_preload_m4, "N at", clamp_torque_m4 / 1000,
       "N m), with the load factor (grillage, ADR-0037)", corner_screw_load, "<=", slip_capacity, "N ok");
  assert(plate_t >= thread_engagement_min * screw_small, str("the plate leaves ", plate_t, " mm of M4 thread"));
  assert(plate_screw_length == 8, "the corner screws are no longer the M4 x 8 of H-09");
  echo("CHECK", "M4 x 8 corner screws (H-09): thread in the plate, tip flush with its underside", plate_t, ">=", thread_engagement_min * screw_small, "ok");
  assert(ligament >= 0.5, str("a wood screw's countersink leaves ", ligament, " mm of the bar at its outer edge"));
  assert(wall_bite >= wood_screw_bite_min * wood_screw, str("a frame screw bites ", wall_bite, " mm into the wall's top edge"));
  assert(load_factor * frame_wall_screw_load <= min(wood_screw_lateral, wood_screw_axial), "a frame screw carries too much");
  echo("CHECK", "frame bars held down by 3.5 mm wood screws into the walls' top edges: countersink within the bar, bite, load with the load factor (H-15, ADR-0036)",
       ligament, ">=", 0.5, wall_bite, ">=", wood_screw_bite_min * wood_screw, load_factor * frame_wall_screw_load, "<=", min(wood_screw_lateral, wood_screw_axial), "N ok");
  assert(max(csk_depths) <= bar[1] - 1 && head_below > 0, str("a countersink is ", csk_depths, " mm deep in the ", bar[1], " mm bar"));
  echo("CHECK", "heads in the bars' countersinks, below the tray's top (K-05), the cones within the bar", head_below, ">", 0, csk_depths, "<=", bar[1] - 1, "mm ok");
  gaps_side = [for (k = [0 : len(side_screws) - 1]) k == 0 ? side_screws[0] - side_full_x : side_screws[k] - side_screws[k - 1]];
  assert(min(gaps_side) >= 2 * wood_screw_head && top_frame_plate_x - side_screws[len(side_screws) - 1] >= wood_screw_head, "a side bar's wall screws come too close together or to the plate");
  assert(side_full_x >= tray_wall_knee, "the side bar's front end leaves the wall's lowered top");
  echo("CHECK", "side bar from the wall's full height to the back, its wall screws spaced along it, clear of the plate", side_screws, [side_full_x, top_frame_plate_x], "ok");
  echo("INFO", "cut list per tray: 2 side bars", side_length, "mm and a back bar", back_length, "mm of flat bar", bar[0], "x", bar[1], "(H-13), the ends deburred;",
       "2 corner plates", plate[0], "x", plate[1], "mm of flat bar", top_frame_plate_bar[0], "x", plate_t, "(H-14), its thickness measured first, 4 M4 tapped holes each; holes in the bars",
       screw_small_hole, "mm countersunk", m4_csk, "mm for M4 over the plates,", wood_screw_hole, "mm countersunk", wood_csk, "mm for the wood screws");
  echo("INFO", "frame mass", frame_mass, "kg; screws per tray: 8 x H-09 M4 x 8,", frame_wood_screws, "x H-15");
}

module mirror_if(m) { if (m) mirror([0, 1, 0]) children(); else children(); }
module countersunk(d_head, d_hole, h) {   // hole from z = 0 down, countersunk at the top
  translate([0, 0, -h - 1]) cylinder(d = d_hole, h = h + 2, $fn = 16);
  translate([0, 0, -(d_head - d_hole) / 2]) cylinder(d1 = d_hole, d2 = d_head, h = (d_head - d_hole) / 2 + 0.01, $fn = 16);
}
module side_bar() {   // left side bar in place
  difference() {
    translate([side_full_x, 0, tray_wall_flat]) cube([side_length, bar[0], bar[1]]);
    for (x = side_screws) translate([x, wall_screw_y, tray_height]) countersunk(wood_csk, wood_screw_hole, bar[1]);
    for (s = [plate_screws[0], plate_screws[1]]) translate([s[0], s[1], tray_height]) countersunk(m4_csk, screw_small_hole, bar[1]);
  }
}
module back_bar() {
  difference() {
    translate([tray_depth - bar[0], bar[0], tray_wall_flat]) cube([bar[0], back_length, bar[1]]);
    for (y = back_screws) translate([back_screw_x, y, tray_height]) countersunk(wood_csk, wood_screw_hole, bar[1]);
    for (r = [false, true]) for (s = [plate_screws[2], plate_screws[3]])
      translate([s[0], r ? tray_outer_width - s[1] : s[1], tray_height]) countersunk(m4_csk, screw_small_hole, bar[1]);
  }
}
module corner_plate() {   // left plate in place
  difference() {
    translate([top_frame_plate_x, 0, tray_wall_notch]) cube([plate[0], plate[1], plate_t]);
    for (s = plate_screws) translate([s[0], s[1], tray_wall_notch - 1]) cylinder(d = tap_drill_small, h = plate_t + 2, $fn = 16);
  }
}
module frame_screws() {
  color(colour_screw) for (r = [false, true]) mirror_if(r) translate([0, r ? -tray_outer_width : 0, 0]) {
    for (s = plate_screws) translate([s[0], s[1], tray_height - head_below]) mirror([0, 0, 1]) {
      cylinder(d1 = screw_small_head, d2 = screw_small, h = (screw_small_head - screw_small) / 2, $fn = 16); cylinder(d = screw_small, h = plate_screw_length, $fn = 12); }
    for (x = side_screws) translate([x, wall_screw_y, tray_height - head_below]) mirror([0, 0, 1]) {
      cylinder(d1 = wood_screw_head, d2 = wood_screw, h = (wood_screw_head - wood_screw) / 2, $fn = 16); cylinder(d = wood_screw, h = box_screw_length, $fn = 12); }
  }
  color(colour_screw) for (y = back_screws) translate([back_screw_x, y, tray_height - head_below]) mirror([0, 0, 1]) {
    cylinder(d1 = wood_screw_head, d2 = wood_screw, h = (wood_screw_head - wood_screw) / 2, $fn = 16); cylinder(d = wood_screw, h = box_screw_length, $fn = 12); }
}
module top_frame(lift = 0) {
  color(colour_frame) translate([0, 0, lift]) {
    side_bar();
    translate([0, tray_outer_width, 0]) mirror([0, 1, 0]) side_bar();
    back_bar();
  }
  color(colour_frame) translate([0, 0, lift / 2]) { corner_plate(); translate([0, tray_outer_width, 0]) mirror([0, 1, 0]) corner_plate(); }
  translate([0, 0, lift]) frame_screws();
}

explode = 30;   // the render lifts the bars off the plates
top_frame(explode);
// The walls' tops, cut away, for context (tray-box.scad).
intersection() {
  union() { side_wall_3d(false); side_wall_3d(true); back_wall_3d(); }
  translate([side_full_x - 20, -1, tray_height - 30]) cube([tray_depth, tray_outer_width + 2, 30]);
}
