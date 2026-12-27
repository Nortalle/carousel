// One tray side with its lugs, frame brackets and side frame, seen in 3D
// (ADR-0026, ADR-0028, ADR-0031): the tray side wall (P-08), the two lugs (P-01)
// through it, the guard (ADR-0023) with its slots, the side frame (P-05) in
// the runner layer, its two frame brackets (P-02), and the pins under the
// lugs. It shows how the parts go together; the parts check themselves.
//
// Axes: x along the depth from the tray's front, y across the width from
// the inner face of the tray side wall outwards, z up from the tray bottom.
//
// Traces to: P-01, P-02, P-05, P-08; SC-09, SC-10; ADR-0023, ADR-0026,
// ADR-0028, ADR-0029, ADR-0031, ADR-0036; R-01, R-12.
//
// Breaking runs (each must stop with ERROR):
//   -D 'frame_bracket_thickness=4'  (the stack no longer fits the side strip)
//
// Render: scripts/render-parts.sh (build/parts/tray-side-3d.png).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>
use <../parts/lug.scad>
use <../parts/frame-bracket.scad>
use <../parts/side-frame.scad>
use <../parts/tray-box.scad>

y_guard = tray_wall + a2_start("guard");
y_frame = tray_wall + a2_start("runner");
y_pins = tray_wall + a2_start("pins");

// The runner layer is the frame and its brackets (runner_width); with it
// the whole A2 stack must still fit the gap and the framing's side strip.
stack_total = sum_widths([for (l = a2_layers_from_tray) l[1]]);
assert(stack_total <= gap + strip_framing + 0.01, str("the A2 stack (", stack_total, " mm) no longer fits the gap and the side strip"));
echo("CHECK", "A2 stack with the side frame and its brackets fits the gap and the side strip (ADR-0029, ADR-0031)", stack_total,
     "<=", gap + strip_framing, "ok");
echo("INFO", "width positions from the wall's inner face: guard", y_guard, "frame", y_frame, "pins", y_pins, "lug end", tray_wall + a2_end("pins"));

// Part frames (u, v, w) to assembly axes (y, x, z).
module at_lug(x0, z0, y0 = 0) multmatrix([[0, 1, 0, x0], [1, 0, 0, y0], [0, 0, 1, z0], [0, 0, 0, 1]]) children();

// One tray side: y from the side wall's inner face outwards. tray-3d.scad
// draws both sides of a tray with it, without the guard and the pins.
module tray_side(wall = true, guard = true, pins = true) {
  // Tray side wall (P-08), its slots, holes and screws: tray-box.scad draws
  // the left wall with its outer face at y = 0; here the inner face is.
  if (wall) translate([0, tray_wall, 0]) mirror([0, 1, 0]) side_wall_3d(false, screws = false);   // no floor here for the box screws
  // Lugs.
  for (lg = lugs) at_lug(lg[0] - lug_length / 2, lg[1]) lug();
  // Guard, with slots along the lug paths (drawn short around the lugs).
  if (guard) color(colour_guard) difference() {
    translate([-10, y_guard, -5]) cube([tray_depth + 20, guard_thickness, tray_height + 10]);
    for (lg = lugs) translate([lg[0] - lug_length / 2 - part_clearance, y_guard - 1, lg[1] - part_clearance])
      cube([lug_length + 2 * part_clearance, guard_thickness + 2, lug_thickness + 2 * part_clearance]);
  }
  // Side frame and its brackets.
  translate([0, y_frame + side_frame_thickness, 0]) rotate([90, 0, 0]) side_frame();
  for (lg = lugs) at_lug(lg[0] - frame_bracket_length / 2, lg[1], y_frame + side_frame_thickness) frame_bracket();
  // Pins under the lugs.
  if (pins) color(colour_pin) for (lg = lugs) translate([lg[0], y_pins, lg[1] - pin_radius]) rotate([-90, 0, 0]) cylinder(r = pin_radius, h = pin_bearing, $fn = 24);
}
tray_side();

// Legend (review N11).
legend = [["tray side wall (P-08)", colour_tray_box], ["guard", colour_guard], ["lug (P-01)", colour_lug],
          ["side frame (P-05)", colour_runner], ["frame bracket (P-02)", colour_bracket], ["pin", colour_pin]];
for (k = [0 : len(legend) - 1]) translate([tray_depth, -40, tray_height + 40 - k * 12]) rotate([90, 0, 180]) {
  color(legend[k][1]) square([8, 8]);
  color("#333333") translate([12, 0]) text(legend[k][0], size = 7);
}
