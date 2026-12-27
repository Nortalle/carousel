// One whole tray, seen in 3D (ADR-0031, ADR-0032, ADR-0034, ADR-0036): the
// box (P-07 to P-10) with its wood screws, the top frame (P-11 to P-13),
// the four lugs (P-01) with their frame brackets (P-02) and side frames
// (P-05), and the mat (H-12) on the floor. It shows how the parts go
// together and adds up the tray's mass against the estimate the force
// checks use; the parts check themselves.
//
// Coordinates: x along the depth from the tray's front, y across the width
// from the left side wall's outer face, z up from the tray's bottom.
//
// Traces to: P-01, P-02, P-05, P-07 to P-13, H-12; SC-10, SC-11, SC-12,
// SC-40; ADR-0031, ADR-0032, ADR-0034, ADR-0036; K-02, K-04, K-06.
//
// Breaking runs (each must stop with ERROR):
//   -D 'tray_mass=2.5'   (the parts weigh more than the tray's mass estimate)
//
// Render: scripts/render-parts.sh (build/parts/tray-3d.png).

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>
use <tray-side-3d.scad>
use <../parts/tray-box.scad>
use <../parts/top-frame.scad>
use <../parts/lug.scad>
use <../parts/side-frame.scad>
use <../parts/frame-bracket.scad>

// --- Mass of the parts against tray_mass (parameters.scad) ---
// Each part's mass as its own model computes it; the mat from its size;
// the screws counted as the bill of materials counts them, each weighed as
// a steel rod (screw_mass_head).
inner = [tray_depth - 2 * tray_wall, tray_outer_width - 2 * tray_wall];
function screw_mass(d, l) = PI / 4 * d * d * (l + screw_mass_head * d) * steel_density / 1e9;
mat_mass = (inner[0] - 2) * (inner[1] - 2) * mat_thickness * silicone_density / 1e9;
screws = [[4 * 2, screw_large, lug_screw_length], [4 * 2, screw_small, frame_screw_length], [8, screw_small, top_frame_plate_screw_length()],
          [tray_box_screws() + top_frame_wood_screws(), wood_screw, box_screw_length]];   // lugs' M8, brackets' M4, corners' M4, wood screws
screws_mass = sum([for (k = screws) k[0] * screw_mass(k[1], k[2])]);
masses = [tray_box_mass(), top_frame_mass(), 4 * lug_mass(), 2 * side_frame_mass(), 4 * frame_bracket_mass(), mat_mass, screws_mass];
function sum(v, k = 0) = k >= len(v) ? 0 : v[k] + sum(v, k + 1);
parts_mass = sum(masses);

assert(parts_mass <= tray_mass, str("the tray's parts weigh ", parts_mass, " kg, over the ", tray_mass, " kg the force checks use"));
echo("CHECK", "tray's parts against the tray mass of the force checks: box, frame, lugs, side frames, brackets, mat, screws (parameters.scad)",
     masses, parts_mass, "<=", tray_mass, "kg ok");

// --- Drawing ---
tray_box();
top_frame();
// Both sides: tray-side-3d draws y from the wall's inner face outwards.
translate([0, tray_wall, 0]) mirror([0, 1, 0]) tray_side(wall = false, guard = false, pins = false);
translate([0, tray_outer_width - tray_wall, 0]) tray_side(wall = false, guard = false, pins = false);
// The mat on the floor, 1 mm short of the walls all round.
color(colour_mat) translate([tray_wall + 1, tray_wall + 1, tray_wall]) cube([inner[0] - 2, inner[1] - 2, mat_thickness]);

// Legend.
legend = [["tray box (P-07 to P-10)", colour_tray_box], ["top frame (P-11 to P-13)", colour_frame], ["lug (P-01)", colour_lug],
          ["side frame (P-05)", colour_runner], ["frame bracket (P-02)", colour_bracket], ["mat (H-12)", colour_mat], ["screws", colour_screw]];
for (k = [0 : len(legend) - 1]) translate([tray_depth + 60, tray_outer_width + 220, tray_height + 40 - k * 14]) rotate([90, 0, -90]) {
  color(legend[k][1]) square([9, 9]);
  color("#333333") translate([13, 0]) text(legend[k][0], size = 8);
}
