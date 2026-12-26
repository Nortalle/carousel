// Side frame, P-05: one plate of 6.5 mm birch plywood per tray side (12 in
// all), in the runner layer outboard of the guard (ADR-0028, ADR-0031). It
// is the tray's side frame of ADR-0028 in one piece: its bottom edge is the
// runner, which lands on the runner rail at the bottom transfer; its top
// edge behind the sloping front is the tab, which rises under the lip at
// the top transfer; its front edge follows the tray's sloping side wall.
// Each lug passes through a window; the window's top edge sits in the lug's
// groove and a frame bracket (P-02) fills it under the lug. Cut on the
// laser (or the CNC router, with dog-bone corners in the windows).
//
// Coordinates: x along the depth from the tray's front, y up from the tray
// bottom, as the side view's tray (plate drawn in the x-y plane).
//
// Traces to: P-05; SC-01, SC-05, SC-09; ADR-0023, ADR-0028, ADR-0031; K-11,
// K-15; R-01, R-12.
//
// Estimates used (see cad/lib/parameters.scad): window plays, fit play,
// load factor, plywood bearing, the stiffness shares, the loads.
//
// Breaking runs (each must stop with ERROR):
//   -D 'frame_fit_play=0.2'       (the frame gives too much under the lip load)
//   -D 'plywood_bearing=1'        (the window edge bears too hard on the groove)
//   -D 'laser_bed=[200,100]'      (the plate does not fit the laser bed)
//
// Render (devcontainer image), the plate as cut, with its lugs:
//   openscad --hardwarnings -o build/parts/side-frame.png --imgsize=1400,900 \
//     --colorscheme=Tomorrow --projection=o --camera=109,67,0,0,0,0,420 cad/parts/side-frame.scad
// DXF for cutting:
//   openscad --hardwarnings -D 'flat=true' -o build/parts/side-frame.dxf cad/parts/side-frame.scad

include <../lib/kinematics.scad>   // includes parameters.scad

flat = false;                      // true: only the cut outline, for the DXF

// --- Outline and windows: tray_frame_outline, frame_bosses and
// frame_windows of kinematics.scad, which the side view also draws ---
windows = frame_windows;
boss_rise = max([for (b = frame_bosses) b[0][1] + b[1][1] - side_wall_height(b[0][0])]);
// Screw holes for the brackets (P-02), as frame-bracket.scad places them.
screw_drop = frame_bracket_thickness + (frame_bracket_leg - frame_bracket_thickness) / 2 + 1;
holes = [for (lg = lugs) for (dv = [-8, 8]) [lg[0] + dv, lg[1] - screw_drop]];

// --- Loads ---
// Top transfer: the lip holds the tab down with lip_force_max / 2 per side;
// the frame, rigid in its plane, hands it to the two lugs as a lever, the
// worst when the contact is at the tab's back end (all of it and more on
// the back lug, the front lug pulled up).
lug_span = lugs[1][0] - lugs[0][0];
tab_back_share = (tray_depth - lugs[0][0]) / lug_span;
tab_front_pull = (tray_depth - lugs[1][0]) / lug_span;
lip_side = lip_force_max / 2;
window_load = load_factor * lip_side * tab_back_share;
window_bearing = window_load / (side_frame_thickness * lug_length);
// Give of the tab: the back lug bends at the groove under the frame's load
// (the rail load on the same lug, further out, is the support sag's case);
// root rotation as in lug.scad.
u_groove = tray_wall + a2_start("runner") + side_frame_thickness / 2;
lug_inertia = lug_length * pow(lug_thickness, 3) / 12;
lever = lug_angle_short - lug_thickness - lug_bearing_band / 2 - lug_screw_near;
tab_force = lip_side * tab_back_share;
give_bend = tab_force * pow(u_groove, 3) / (3 * steel_modulus * lug_inertia);
give_root = tab_force * u_groove / lever / (lug_length * lug_bearing_band) / (plywood_modulus / 10) * tray_wall / lever * u_groove;
tab_give_frame = give_bend + give_root + frame_fit_play;
// Plate mass (birch plywood about 680 kg/m3, S-23).
plate_area = (tray_depth * tray_height - (side_full_x * (tray_height - front_wall_height)) / 2 + boss_rise * 2 * frame_edge_min
              - len(lugs) * (lug_length * (lug_thickness + frame_window_play))) / 1e6;
plate_mass = plate_area * side_frame_thickness / 1000 * 680;

run_checks = true;
if (run_checks) {
  // The tray's runner and tab of the kinematic model lie inside the plate.
  assert(tray_runner[0] == [0, 0] && tray_runner[1][0] <= tray_depth && tray_runner[1][1] <= tray_height - lugs[1][1],
         "the kinematic runner leaves the side frame");
  assert(tray_tab[0][0] >= side_full_x - 0.01 && tray_tab[0][1] + tray_tab[1][1] <= tray_height + 0.01, "the kinematic tab leaves the side frame");
  for (w = windows) assert(w[0][1] - screw_drop - frame_screw >= runner_thickness && w[0][1] + w[1][1] + frame_edge_min <= tray_height - runner_thickness,
                           "a window or its bracket screws come too close to the runner or the tab");
  for (b = frame_bosses) assert(b[0][0] >= 0 && b[0][0] + b[1][0] <= tray_depth, "a window comes too close to the frame's front or back edge");
  echo("CHECK", "side frame carries the runner and the tab of the side view; windows and screws clear of runner and tab (ADR-0028, ADR-0031)",
       [for (w = windows) [w[0][1] - screw_drop - frame_screw, tray_height - runner_thickness - w[0][1] - w[1][1]]], "ok");
  echo("INFO", "around the front lug's window the plate rises up to", boss_rise, "mm above the sloping side wall (outboard of the guard, within the tray's height)");
  assert(window_bearing <= plywood_bearing, str("the window edge bears ", window_bearing, " N/mm2 on the groove"));
  echo("CHECK", "window edge on the lug's groove under the lip load, with the load factor", window_bearing, "<=", plywood_bearing, "N/mm2 ok");
  assert(tab_give_frame <= tab_give_share_frame, str("the tab gives ", tab_give_frame, " mm through the frame and its lug, over ", tab_give_share_frame));
  echo("CHECK", "tab give through the frame's fit and the back lug, within its share of tab_give (ADR-0028)", tab_give_frame, "<=", tab_give_share_frame, "mm ok");
  echo("INFO", "front lug pulled up by", tab_front_pull * lip_side, "N under the lip load (bracket in compression)");
  echo("INFO", "lip margin of the side view less the frame's fit play:", "to settle with the lip and its hangers (frame_fit_play", frame_fit_play, "mm)");
  echo("INFO", "cut list: 12 side frames of", side_frame_thickness, "mm birch plywood,", tray_depth, "x", tray_height, "mm, area", plate_area,
       "m2, mass", plate_mass, "kg each; fits the laser bed", laser_bed);
  assert(tray_depth <= laser_bed[0] && tray_height <= laser_bed[1], "the side frame does not fit the laser bed (K-11)");
}

colour_frame = [0.85, 0.72, 0.5];
module side_frame_2d() {
  difference() {
    intersection() { union() { polygon(tray_frame_outline); for (b = frame_bosses) translate(b[0]) square(b[1]); } square([tray_depth, tray_height]); }
    for (w = windows) translate(w[0]) square(w[1]);
    for (h = holes) translate(h) circle(d = frame_screw + 0.5, $fn = 24);
  }
}
module side_frame() { color(colour_frame) linear_extrude(side_frame_thickness) side_frame_2d(); }

if (flat) side_frame_2d();
else {
  side_frame();
  color("#a0522d") for (lg = lugs) translate([lg[0] - lug_length / 2, lg[1], -2]) cube([lug_length, lug_thickness, side_frame_thickness + 4]);
  color("#7f8c8d") for (lg = lugs) translate([lg[0] - frame_bracket_length / 2, lg[1] - frame_bracket_thickness, side_frame_thickness])
    cube([frame_bracket_length, frame_bracket_thickness, frame_bracket_thickness]);
}
