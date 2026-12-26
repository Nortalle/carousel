// Runner rail, P-04: a strip of 9 mm birch plywood on edge (the trays'
// board), one per side (2 in all), under UHMW-PE film tape (H-04). It
// stands on the carcass bottom over its whole length, so the tray at the
// bottom transfer bears straight down through it; three small steel angle
// brackets (H-07) screw it to the carcass bottom. kinematics.scad places
// its top (runner_rail): runner_rail_drop under a resting tray's runner.
// Cut on the CNC router or the laser.
//
// Coordinates: x along the depth, y up, as the side view.
//
// Traces to: P-04; SC-01, SC-05; ADR-0028, ADR-0031; K-11; R-12.
//
// Estimates used (see cad/lib/parameters.scad): load factor, plywood
// bearing, the loads.
//
// Breaking runs (each must stop with ERROR):
//   -D 'runner_rail_board=12'  (the board is wider than the runner layer)
//   -D 'plywood_bearing=0.05'  (the runner bears too hard on the rail)
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/parts/runner-rail.png --imgsize=1400,400 \
//     --colorscheme=Tomorrow --projection=o --camera=280,150,0,0,0,0,560 cad/parts/runner-rail.scad
// DXF for cutting:
//   openscad --hardwarnings -D 'flat=true' -o build/parts/runner-rail.dxf cad/parts/runner-rail.scad

include <../lib/kinematics.scad>   // includes parameters.scad

flat = false;
rail_top = runner_rail[0][1] + runner_rail[1][1];
board = [[runner_rail[0][0], bottom_y], [runner_rail[1][0], rail_top - slide_tape - bottom_y]];
bracket_size = [20, 15, 2];       // H-07: angle bracket, leg along the depth, height, thickness
bracket_x = [for (k = [0 : runner_rail_brackets - 1]) board[0][0] + 30 + k * (board[1][0] - 60) / (runner_rail_brackets - 1)];
// Load: half the tray per side, all of it on the runner rail's contact,
// spread over at least tray_support_min of the runner's 6.5 mm edge.
runner_load = load_factor * tray_weight / 2;
runner_bearing = runner_load / (side_frame_thickness * tray_support_min);

run_checks = true;
if (run_checks) {
  assert(runner_rail_board <= runner_width, "the runner rail is wider than the runner layer");
  assert(board[0][0] >= 0 && board[0][0] + board[1][0] <= carcass_depth, "the runner rail leaves the carcass depth");
  assert(board[1][1] >= runner_rail_height, "the runner rail board is lower than the rail of the kinematic model");
  echo("CHECK", "runner rail board within the runner layer and the carcass, standing on its bottom (ADR-0028, ADR-0031)",
       [runner_rail_board, runner_width], board, "ok");
  assert(runner_bearing <= plywood_bearing, str("the runner bears ", runner_bearing, " N/mm2 on the runner rail"));
  echo("CHECK", "runner on the runner rail at the bottom transfer, with the load factor", runner_bearing, "<=", plywood_bearing, "N/mm2 ok");
  // The brackets sit on the rail layer's side of the board, below every lug
  // and fork path (the lowest is a lug at the bottom transfer).
  lowest_lug = place_bottom(0) + min([for (lg = lugs) lg[1]]) - runner_rail_drop - pin_support_error_max;
  assert(bottom_y + bracket_size[1] + part_clearance <= lowest_lug, "the runner rail brackets reach the lugs' paths");
  echo("CHECK", "runner rail brackets below every lug path, with running clearance", bottom_y + bracket_size[1], "<=", lowest_lug - part_clearance, "ok");
  echo("INFO", "cut list: 2 runner rails of", runner_rail_board, "mm birch plywood,", board[1][0], "x", board[1][1],
       "mm, ends chamfered; tape", board[1][0], "mm; brackets at x =", bracket_x);
}

colour_board = [0.85, 0.72, 0.5];
module runner_rail_2d() { translate(board[0]) square(board[1]); }
if (flat) runner_rail_2d();
else {
  color(colour_board) linear_extrude(runner_rail_board) runner_rail_2d();
  color([0.95, 0.95, 0.95]) translate([board[0][0], rail_top - slide_tape, 0]) cube([board[1][0], slide_tape, runner_rail_board]);
  color("#7f8c8d") for (x = bracket_x) translate([x - bracket_size[0] / 2, bottom_y, runner_rail_board]) cube(bracket_size);
  color([0.6, 0.6, 0.6, 0.3]) translate([0, bottom_y - board_thickness, -20]) cube([carcass_depth, board_thickness, 50]);
}
