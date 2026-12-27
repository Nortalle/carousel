// Side frame, P-05: one plate of 6.5 mm birch plywood per tray side (12 in
// all), in the runner layer outboard of the guard (ADR-0028, ADR-0031). It
// is the tray's side frame of ADR-0028 in one piece: its bottom edge is the
// runner, which lands on the runner rail at the bottom transfer; its top
// edge behind the sloping front is the tab, which rises under the lip at
// the top transfer; its front edge follows the tray's sloping side wall.
// Each lug passes through a window; the window's top edge sits in the lug's
// groove and a frame bracket (P-02) fills it under the lug. Cut on the
// laser (K-15: the plywood plates on the laser, the runner rail on the CNC
// router).
//
// Coordinates: x along the depth from the tray's front, y up from the tray
// bottom, as the side view's tray (plate drawn in the x-y plane).
//
// Traces to: P-05; SC-01, SC-05, SC-09, SC-17, SC-27, SC-44; ADR-0023,
// ADR-0028, ADR-0031; K-11, K-15; R-01, R-12, R-31.
//
// Estimates used (see cad/lib/parameters.scad): window plays, fit play,
// load factor, plywood bearing, the stiffness shares, the loads.
//
// Open (docs/02-design/tray-support.md, section 3): the give of the back
// lug's root in the plywood tray wall is reported, not checked.
//
// Breaking runs (each must stop with ERROR):
//   -D 'frame_fit_play=0.2'       (the play at the front window and the lugs give too much under the lip load)
//   -D 'frame_edge_min=40'        (a window's boss leaves the plate)
//   -D 'plywood_bearing=1'        (the window edge bears too hard on the groove)
//   -D 'laser_bed=[200,100]'      (the plate does not fit the laser bed)
//
// Render and DXF: scripts/render-parts.sh (build/parts/side-frame.png,
// build/parts/side-frame.dxf).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>

flat = false;                      // true: only the cut outline, for the DXF

// --- Outline and windows: tray_frame_outline, frame_bosses and
// frame_windows of kinematics.scad, which the side view also draws ---
windows = frame_windows;
boss_rise = max([for (b = frame_bosses) b[0][1] + b[1][1] - side_wall_height(b[0][0])]);
// Screw holes for the brackets (P-02), as frame-bracket.scad places them.
screw_drop = frame_screw_drop;
holes = [for (lg = lugs) for (dv = [-1, 1] * frame_screw_spacing / 2) [lg[0] + dv, lg[1] - screw_drop]];

// --- Loads (parameters.scad: one tray side at the worst top transfer) ---
// The lip holds the tab down at the tray's back end; the frame, rigid in
// its plane, hands it to the lugs as a lever about the back groove: down on
// the back lug (groove_down_back), up on the front one through its
// bracket (groove_up_front), whose pin has left it.
window_load = load_factor * groove_down_back;
window_bearing = window_load / (side_frame_thickness * lug_length);
// Give of the tab (review N1): the frame hangs in the grooves, so under
// the lip the fit play opens at the front window only. Each lug moves at
// its groove (up positive, relative to the tray) by its steel and its
// root's give; the tab, transfer_tab_lever behind the back groove, goes
// down by the frame's turn less the back groove's rise.
loads_back = [[transfer_rail_side, lug_u_rail], [-groove_down_back, lug_u_groove]];
loads_front = [[groove_up_front, lug_u_groove]];
function root_rise(loads) = sign(lug_root_moment(loads)) * lug_root_give(loads) * lug_u_groove;
rise_back = lug_steel_deflection(loads_back, lug_u_groove);
rise_front = lug_steel_deflection(loads_front, lug_u_groove) + frame_fit_play;
root_back = root_rise(loads_back);
root_front = root_rise(loads_front);
function tab_drop(b, f) = (f - b) * transfer_tab_lever / lug_span - b;
tab_give_frame = tab_drop(rise_back + root_back, rise_front + root_front);
// Plate mass (birch plywood about 680 kg/m3, S-23).
plate_area = (tray_depth * tray_height - (side_full_x * (tray_height - front_wall_height)) / 2 + boss_rise * 2 * frame_edge_min
              - len(lugs) * (lug_length * (lug_thickness + frame_window_play))) / 1e6;
plate_mass = plate_area * side_frame_thickness / 1000 * plywood_density;
function side_frame_mass() = plate_mass;   // one side frame, for tray-3d.scad

run_checks = true;
if (run_checks) {
  for (w = windows) assert(w[0][1] - screw_drop - frame_screw >= runner_thickness && w[0][1] + w[1][1] + frame_edge_min <= tray_height - runner_thickness,
                           "a window or its bracket screws come too close to the runner or the tab");
  for (b = frame_bosses) assert(b[0][0] >= 0 && b[0][0] + b[1][0] <= tray_depth, "a window comes too close to the frame's front or back edge");
  echo("CHECK", "side frame windows and their bracket screws clear of the runner and the tab, bosses within the plate (ADR-0028, ADR-0031)",
       [for (w = windows) [w[0][1] - screw_drop - frame_screw, tray_height - runner_thickness - w[0][1] - w[1][1]]], "ok");
  echo("INFO", "around the front lug's window the plate rises up to", boss_rise, "mm above the sloping side wall (outboard of the guard, within the tray's height)");
  assert(window_bearing <= plywood_bearing, str("the window edge bears ", window_bearing, " N/mm2 on the groove"));
  echo("CHECK", "window edge on the lug's groove under the lip load, with the load factor", window_bearing, "<=", plywood_bearing, "N/mm2 ok");
  assert(tab_give_frame <= tab_give_share_frame, str("the tab gives ", tab_give_frame, " mm through the frame's play and both lugs, over ", tab_give_share_frame));
  echo("CHECK", "tab give: the play at the front window, both lugs' steel and roots, the frame's lever, the rail and lip loads together (ADR-0028, review N1)",
       [rise_back, root_back, rise_front, root_front], tab_give_frame, "<=", tab_give_share_frame, "mm ok");
  echo("INFO", "front lug pulled up by", groove_up_front, "N, back lug pressed down by", groove_down_back, "N under the lip load (front bracket in compression)");
  echo("INFO", "cut list: 12 side frames of", side_frame_thickness, "mm birch plywood,", tray_depth, "x", tray_height, "mm, area", plate_area,
       "m2, mass", plate_mass, "kg each; fits the laser bed", laser_bed, "; each window's lower outer edge filed to a", frame_window_chamfer, "mm chamfer (P-02)");
  assert(tray_depth <= laser_bed[0] && tray_height <= laser_bed[1], "the side frame does not fit the laser bed (K-11)");
}

module side_frame_2d() {
  difference() {
    intersection() { union() { polygon(tray_frame_outline); for (b = frame_bosses) translate(b[0]) square(b[1]); } square([tray_depth, tray_height]); }
    for (w = windows) translate(w[0]) square(w[1]);
    for (h = holes) translate(h) circle(d = screw_small_hole, $fn = 24);
  }
}
module side_frame() { color(colour_runner) linear_extrude(side_frame_thickness) side_frame_2d(); }

if (flat) side_frame_2d();
else {
  side_frame();
  color(colour_lug) for (lg = lugs) translate([lg[0] - lug_length / 2, lg[1], -2]) cube([lug_length, lug_thickness, side_frame_thickness + 4]);
  color(colour_bracket) for (lg = lugs) translate([lg[0] - frame_bracket_length / 2, lg[1] - frame_bracket_thickness, side_frame_thickness])
    cube([frame_bracket_length, frame_bracket_thickness, frame_bracket_thickness]);
}
