// Runner rail, P-04, and its base, P-06 (ADR-0033), one of each per side.
// The runner rail is a strip of 8 mm UHMW-PE sheet on edge: its top edge is
// the sliding face, where the side frame's runner lands at the bottom
// transfer (ADR-0028). It stands in a groove routed along its base, a
// strip of 12 mm birch plywood lying on the carcass bottom over the rail's
// whole length, so the tray bears straight down into the carcass. Wood
// screws (H-08) through the groove's floor hold the base to the carcass
// bottom; the strip, put in afterwards, hides them and takes no screw. The
// groove is closed at the back and runs out at the front, where one more
// H-08, left standing 3 mm proud of the groove's floor, stops the strip.
// The strip is free to grow along its groove. A repairer takes out the
// stop screw and draws the strip out forwards, under the trays, to replace
// it or turn it over (K-07). The kitchen cabinet is not cut.
// kinematics.scad places the rail's top (runner_rail): runner_rail_drop
// under a resting tray's runner. Both are cut on the CNC router (K-15: the
// runner rail and its base on the router, the side frames on the laser).
//
// Coordinates: x along the depth, y up, as the side view; z across the
// width, from the guard side of the runner layer outwards. The base lies
// under the runner layer and the 2 mm clear band on either side of it,
// where nothing passes that low; it needs no notch, since the bottom shaft
// brackets, fixed like it, stand in the rail layer beside it.
//
// Traces to: P-04, P-06; SC-01, SC-05, SC-17, SC-20, SC-28; ADR-0028,
// ADR-0033; K-07, K-08, K-09, K-11, K-15; R-12, R-31.
//
// Estimates used (see cad/lib/parameters.scad): load factor, UHMW-PE
// bearing and expansion, the kitchen's temperature swing, the groove's
// depth and plays, the least groove wall, the loads.
//
// Breaking runs (each must stop with ERROR):
//   -D 'runner_rail_board=10'       (the groove's walls get too thin)
//   -D 'uhmw_bearing=0.2'           (the runner bears too hard on the rail)
//   -D 'runner_groove_end_play=0.5' (the strip grows longer than its groove)
//   -D 'runner_rail_groove=1.5'     (the groove is too shallow to keep the strip upright)
//   -D 'runner_rail_groove=9'       (the groove leaves too little floor under the screw heads)
//   -D 'wood_screw_length=40'       (the base's screws come through the carcass bottom)
//
// Render and DXF: scripts/render-parts.sh (build/parts/runner-rail.png,
// build/parts/runner-rail.dxf).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>

flat = false;                      // true: only the cut outlines (strip and base side by side), for the DXF
end_view = false;                  // true: only the first 70 mm, to see the groove and a screw

rail_top = runner_rail[0][1] + runner_rail[1][1];
base_top = bottom_y + runner_base_thickness;
free_height = rail_top - base_top;
strip = [[runner_rail[0][0], base_top - runner_rail_groove], [runner_rail[1][0], runner_strip_height]];
stop_proud = 3;                    // the stop screw's head above the groove's floor
stop_x = strip[0][0] - runner_groove_end_play - wood_screw;     // the stop screw, its head touching nothing at rest
base_front = runner_groove_end_play + 2 * wood_screw + 2;      // base ahead of the strip, for the stop screw
groove = [strip[1][0] + runner_groove_end_play + base_front, runner_rail_board + 2 * runner_groove_play, runner_rail_groove];
// The base runs from the guard side's clear band to the rail layer's clear
// band; the strip lies under the side frame as far towards the guard as
// the groove's wall allows, the runner's edge overhanging it a little.
base_z = [-width_clearance, runner_width + width_clearance];
strip_z = [base_z[0] + runner_base_wall_min + runner_groove_play, base_z[0] + runner_base_wall_min + runner_groove_play + runner_rail_board];
groove_z = [strip_z[0] - runner_groove_play, strip_z[1] + runner_groove_play];
walls = [groove_z[0] - base_z[0], base_z[1] - groove_z[1]];
base_end = runner_base_wall_min + runner_groove_end_play;
base = [[strip[0][0] - base_front, bottom_y], [strip[1][0] + base_front + base_end, runner_base_thickness]];
screw_x = [for (k = [0 : runner_base_screws - 1]) strip[0][0] + 20 + k * (strip[1][0] - 40) / (runner_base_screws - 1)];
floor_left = runner_base_thickness - runner_rail_groove;
screw_in_carcass = wood_screw_length - floor_left;
head_depth = wood_screw;           // estimate: a countersunk wood screw's head sinks about its diameter
stand_ratio_max = 6;               // estimate: free height over groove depth that keeps the strip upright under the runner's sideways nudge
runner_load = load_factor * tray_weight / 2;
contact_width = min(side_frame_thickness, strip_z[1]) - strip_z[0];
runner_bearing = runner_load / (contact_width * tray_support_min);
growth_length = uhmw_expansion * strip[1][0] * temperature_swing;

run_checks = true;
if (run_checks) {
  assert(min(walls) >= runner_base_wall_min - 0.01 && strip_z[1] <= runner_width && side_frame_thickness - contact_width <= runner_overhang_max,
         str("the groove's walls (", walls, " mm) or the strip's place across the width do not work"));
  assert(base[0][0] >= 0 && base[0][0] + base[1][0] <= carcass_depth, "the base leaves the carcass depth");
  echo("CHECK", "runner rail under the side frame (the runner's edge overhanging it at most a little), its base within the runner layer and its clear bands, the groove's walls at least the least (ADR-0028, ADR-0033)",
       [contact_width, side_frame_thickness - runner_overhang_max], walls, ">=", runner_base_wall_min, "ok");
  assert(runner_bearing <= uhmw_bearing, str("the runner bears ", runner_bearing, " N/mm2 on the runner rail"));
  echo("CHECK", "runner on the runner rail at the bottom transfer, with the load factor", runner_bearing, "<=", uhmw_bearing, "N/mm2 ok");
  assert(free_height / runner_rail_groove <= stand_ratio_max, str("the groove (", runner_rail_groove, " mm) is too shallow for the strip's ", free_height, " mm"));
  assert(growth_length <= runner_groove_end_play, str("the strip grows ", growth_length, " mm, over its groove's end play"));
  assert(floor_left >= head_depth + 1 && screw_in_carcass >= 2 * wood_screw && screw_in_carcass <= board_thickness - 2,
         str("the base's screws: floor ", floor_left, " mm under the groove, ", screw_in_carcass, " mm into the ", board_thickness, " mm carcass bottom"));
  echo("CHECK", "runner rail held upright by its groove, free to grow along it; base screws sunk in the groove's floor, into the carcass bottom and not through it (K-07, H-08)",
       free_height / runner_rail_groove, "<=", stand_ratio_max, growth_length, "<=", runner_groove_end_play, [floor_left, screw_in_carcass, board_thickness], "ok");
  assert(stop_proud < runner_rail_groove && stop_x - wood_screw >= base[0][0] + 1, "the stop screw stands out of the groove or off the base");
  echo("INFO", "the strip's height grows", runner_growth, "mm over", temperature_swing, "K (side-view runner margin); the stop screw stands", stop_proud, "mm proud at x =", stop_x);
  echo("INFO", "cut list: 2 runner rails of", runner_rail_board, "mm UHMW-PE (H-10),", strip[1][0], "x", strip[1][1],
       "mm, top edges chamfered 1 mm; 2 bases (P-06) of", runner_base_thickness, "mm birch plywood,", base[1][0], "x", base_z[1] - base_z[0],
       "mm, each with a groove", groove[0], "x", groove[2], "mm deep, run out at the front, routed to the sheet's measured thickness plus", 2 * runner_groove_play,
       "mm,", runner_base_screws, "countersunk holes in its floor at x =", screw_x, "for", wood_screw, "x", wood_screw_length, "wood screws (H-08), and a pilot hole for the stop screw");
}

module runner_rail_2d() { translate(strip[0]) square(strip[1]); }
module runner_base_2d() {   // seen from above: x along the depth, z across
  difference() {
    translate([base[0][0], base_z[0]]) square([base[1][0], base_z[1] - base_z[0]]);
    for (x = screw_x) translate([x, (strip_z[0] + strip_z[1]) / 2]) circle(d = wood_screw + 0.5, $fn = 16);
    translate([stop_x, (strip_z[0] + strip_z[1]) / 2]) circle(d = wood_screw * 0.6, $fn = 16);
  }
}

module runner_rail() {
  color(colour_rail) linear_extrude(runner_rail_board) runner_rail_2d();
  color(colour_base) difference() {
    translate([base[0][0], bottom_y, base_z[0]]) cube([base[1][0], runner_base_thickness, base_z[1] - base_z[0]]);
    translate([base[0][0] - 1, base_top - runner_rail_groove, groove_z[0]]) cube([groove[0] + 1, runner_rail_groove + 1, groove[1]]);
    for (x = screw_x) translate([x, bottom_y - 1, (strip_z[0] + strip_z[1]) / 2]) rotate([-90, 0, 0]) cylinder(d = wood_screw + 0.5, h = runner_base_thickness + 2, $fn = 16);
  }
  color(colour_screw) for (x = screw_x) translate([x, base_top - runner_rail_groove, (strip_z[0] + strip_z[1]) / 2]) rotate([90, 0, 0]) {
    cylinder(d1 = 2 * wood_screw, d2 = wood_screw, h = head_depth / 2, $fn = 16);
    cylinder(d = wood_screw, h = wood_screw_length, $fn = 16);
  }
  color(colour_screw) translate([stop_x, base_top - runner_rail_groove + stop_proud, (strip_z[0] + strip_z[1]) / 2]) rotate([90, 0, 0]) {
    cylinder(d1 = 2 * wood_screw, d2 = wood_screw, h = head_depth / 2, $fn = 16);
    cylinder(d = wood_screw, h = wood_screw_length, $fn = 16);
  }
}

if (flat) { runner_rail_2d(); translate([0, -60]) runner_base_2d(); }
else intersection() {
  union() {
    runner_rail();
    // The carcass bottom, cut away.
    color(colour_carcass_cut) translate([base[0][0] - 30, bottom_y - board_thickness, -20]) cube([base[1][0] + 60, board_thickness, runner_width + 40]);
  }
  if (end_view) translate([base[0][0] - 30, 0, -50]) cube([100, 1000, 100]);
  else translate([-1000, -1000, -1000]) cube(3000);
}
