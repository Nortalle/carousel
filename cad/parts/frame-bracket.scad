// Frame bracket, P-02: a slice of equal steel angle L 20 x 20 x 3 (H-03),
// two per tray side (one at each lug, 24 in all). It joins the side frame
// (P-05) to a lug (P-01) inside the runner layer (ADR-0031): the frame's
// window slides over the lug and its top edge drops into the lug's groove;
// the bracket's short leg is then pushed in under the lug, filling the
// window below it, and its other leg, against the frame's outer face, takes
// two M4 countersunk screws put in from the guard side (H-06), tapped into
// the leg. Nothing of it leaves the runner layer, so it adds nothing to the
// side strip. Made by sawing the angle, sawing one leg short, drilling and
// tapping; the window's lower outer edge is filed to a 4 mm chamfer, at
// least the angle's root fillet radius, so that the leg bears on the frame.
//
// Coordinates: u across the width, from the frame's outer face (the
// bracket's side) outwards; v along the depth; w up, from the lug's
// underside.
//
// Traces to: P-02; SC-01, SC-05, SC-09, SC-21, SC-27; ADR-0028, ADR-0031;
// K-08; R-12, R-31.
//
// Estimates used (see cad/lib/parameters.scad): frame window play, fit
// play, load factor, plywood bearing, the loads and their inputs.
//
// Breaking runs (each must stop with ERROR):
//   -D 'frame_bracket_thickness=2'  (the leg does not fill the window under the lug)
//   -D 'frame_bracket_length=40'    (the bracket is longer than the lug)
//   -D 'frame_screw_spacing=26'     (the screws do not fit in the leg)
//   -D 'frame_window_chamfer=3'     (the root fillet stands the bracket off the frame)
//
// Render: scripts/render-parts.sh (build/parts/frame-bracket.png).

include <../lib/parameters.scad>
include <../lib/colours.scad>

leg_in = side_frame_thickness;                         // short leg, inside the window, sawn to the frame's thickness
screw_w = -frame_screw_drop;                           // screw height on the long leg
screw_v = [frame_bracket_length / 2 - frame_screw_spacing / 2, frame_bracket_length / 2 + frame_screw_spacing / 2];
screw_length = frame_screw_length;
screw_sink = frame_screw_sink;
function frame_bracket_mass() = (2 * frame_bracket_leg - frame_bracket_thickness) * frame_bracket_thickness * frame_bracket_length * steel_density / 1e9;   // one bracket, for tray-3d.scad
// The angle's root fillet lies in the concave corner, at the window's
// lower outer edge. A 45 degree chamfer of at least the root radius on that
// edge leaves the fillet touching nothing (review N3); the window's lower
// edge then bears on what the chamfer leaves of the frame's thickness.
fillet_clear = frame_window_chamfer - frame_bracket_root_fillet;
bearing_width = side_frame_thickness - frame_window_chamfer;

// Loads, per lug, with the load factor: at the bottom transfer the runner
// rail lifts the frame and the window's bottom edge bears on the bracket's
// short leg, which bears on the lug. The runner's contact may lie at either
// end of the tray, so one lug may take more than the half tray (the frame,
// rigid in its plane, is a lever about the other lug).
lug_span = lugs[1][0] - lugs[0][0];
runner_share = max(lugs[1][0], tray_depth - lugs[0][0]) / lug_span;
bracket_load = load_factor * tray_weight / 2 * runner_share;
bearing_stress = bracket_load / (bearing_width * frame_bracket_length);

run_checks = true;
if (run_checks) {
  assert(abs(frame_bracket_thickness - (lug_groove_depth + frame_window_play)) <= frame_fit_play,
         str("the bracket's leg (", frame_bracket_thickness, " mm) does not fill the window under the lug (", lug_groove_depth + frame_window_play, " mm)"));
  assert(frame_bracket_length <= lug_length - 2, "the bracket is longer than the lug");
  assert(frame_bracket_leg - frame_bracket_thickness >= 2 * frame_screw + 2 && screw_v[0] >= 1.5 * frame_screw && frame_screw_spacing >= 2.5 * frame_screw,
         "the screws do not fit in the leg");
  assert(fillet_clear >= 0 && bearing_width >= 2, str("the window's chamfer (", frame_window_chamfer, " mm) does not clear the bracket's root fillet, or leaves too little edge"));
  assert(screw_length - screw_sink <= side_frame_thickness + frame_bracket_thickness, "the screw tips leave the runner layer");
  assert(screw_length - screw_sink - side_frame_thickness >= 0.75 * frame_bracket_thickness, "the screws take too little thread in the leg");
  echo("CHECK", "frame bracket fills the window under the lug, fits the lug, takes its screws within the runner layer (ADR-0031)",
       [frame_bracket_thickness, lug_groove_depth + frame_window_play], [frame_bracket_length, lug_length], fillet_clear, "ok");
  assert(bearing_stress <= plywood_bearing, str("the window edge bears ", bearing_stress, " N/mm2 on the bracket"));
  echo("CHECK", "window edge, less its chamfer, on the bracket at the bottom transfer, with the load factor", bearing_width, bearing_stress, "<=", plywood_bearing, "N/mm2 ok");
  echo("INFO", "cut list: 24 frame brackets, each", frame_bracket_length, "mm of angle L", frame_bracket_leg, "x", frame_bracket_leg, "x", frame_bracket_thickness,
       "; one leg sawn to", leg_in, "mm (measure the stock's thickness first and saw the lug's groove to suit, R-12); 2 holes tapped", str("M", frame_screw), "at", -screw_w, "mm below the lug's underside");
}

module frame_bracket() {
  color(colour_bracket) difference() {
    union() {
      translate([-leg_in, 0, -frame_bracket_thickness]) cube([leg_in + frame_bracket_thickness, frame_bracket_length, frame_bracket_thickness]);
      translate([0, 0, -frame_bracket_leg]) cube([frame_bracket_thickness, frame_bracket_length, frame_bracket_leg]);
      // root fillet in the concave corner, under the short leg and inboard of the long one
      difference() {
        translate([-frame_bracket_root_fillet, 0, -frame_bracket_thickness - frame_bracket_root_fillet])
          cube([frame_bracket_root_fillet, frame_bracket_length, frame_bracket_root_fillet]);
        translate([-frame_bracket_root_fillet, -1, -frame_bracket_thickness - frame_bracket_root_fillet]) rotate([-90, 0, 0])
          cylinder(r = frame_bracket_root_fillet, h = frame_bracket_length + 2, $fn = 32);
      }
    }
    for (v = screw_v) translate([-1, v, screw_w]) rotate([0, 90, 0]) cylinder(d = tap_drill_small, h = frame_bracket_thickness + 2, $fn = 24);
  }
}
frame_bracket();
