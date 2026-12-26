// Top lug rail, P-03: a bright steel square bar 6 x 6 mm (H-02) under UHMW-PE
// film tape (H-04), one per side (2 in all). At the top transfer the back
// lug leaves its pin and slides along it (ADR-0028); kinematics.scad places
// it (rails) and its two standoffs (rail_posts): a post under its back end
// and a flat bar under its front part, both from the shaft plate. The model
// checks its strength and sag over the free span between them under the
// back lug's worst load (ADR-0030), the lug at mid-span.
//
// Coordinates: x along the depth, y up, as the side view (the bar drawn in
// the x-y plane, extruded across the width).
//
// Traces to: P-03; SC-01, SC-05; ADR-0028, ADR-0030, ADR-0031; R-01, R-28.
//
// Estimates used (see cad/lib/parameters.scad): load factor, yield margin,
// sag share, the loads and their inputs.
//
// Breaking runs (each must stop with ERROR):
//   -D 'rail_bar=5'           (bending stress over the allowed, and sag)
//   -D 'sag_share_rail=0.05'  (sag over the rail's share)
//   -D 'load_factor=2'        (bending stress over the allowed)
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/parts/top-lug-rail.png --imgsize=1400,500 \
//     --colorscheme=Tomorrow --projection=o --camera=333,725,0,0,0,0,330 cad/parts/top-lug-rail.scad

include <../lib/kinematics.scad>   // includes parameters.scad

rail = rails[0][1];
rail_x = [rail[0][0], rail[0][0] + rail[1][0]];
post = rail_posts[0];
flat_bar = rail_posts[1];
free_span = post[0][0] - (flat_bar[0][0] + flat_bar[1][0]);
// Back lug's load on one rail, the tray moving backwards with its load at
// the front (rail_force_max over two lugs); the lug's contact is short
// against the span, so a point load at mid-span on a simply supported
// span (the bar is not clamped on its standoffs).
rail_load = rail_force_max / 2;
inertia = pow(rail_bar, 4) / 12;
modulus = pow(rail_bar, 3) / 6;
rail_stress = load_factor * rail_load * free_span / 4 / modulus;
rail_sag = rail_load * pow(free_span, 3) / (48 * steel_modulus * inertia);
allowed_stress = steel_yield / yield_safety;
rail_length = rail[1][0];
screw_holes = [rail_x[0] + 10, flat_bar[0][0] + flat_bar[1][0] - 10, post[0][0] + post[1][0] / 2];

run_checks = true;
if (run_checks) {
  assert(abs(rail[1][1] - (rail_bar + slide_tape)) < 0.01, "the rail's height in kinematics.scad is not the bar and its tape");
  assert(post[0][0] + post[1][0] <= rail_x[1] + 0.01 && flat_bar[0][0] >= rail_x[0] - 0.01, "a standoff leaves the rail's ends");
  echo("CHECK", "rail of bar and tape; standoffs under its ends (ADR-0028, ADR-0031)", [rail_bar, slide_tape], rail_x, "ok");
  assert(rail_stress <= allowed_stress, str("the top lug rail: ", rail_stress, " N/mm2 over ", allowed_stress));
  echo("CHECK", "top lug rail bending over its free span, worst top transfer, with the load factor (ADR-0030)", rail_stress, "<=", allowed_stress, "N/mm2 ok");
  assert(rail_sag <= sag_share_rail, str("the top lug rail sags ", rail_sag, " mm, over its share ", sag_share_rail));
  echo("CHECK", "top lug rail sag over its free span, within its share of the support sag (ADR-0028)", rail_sag, "<=", sag_share_rail, "mm ok");
  echo("INFO", "top lug rail: free span", free_span, "mm between the flat bar and the post; load", rail_load, "N");
  echo("INFO", "cut list: 2 top lug rails, each", rail_length, "mm of square bar", rail_bar, "mm, ends chamfered 1 mm;",
       "3 holes countersunk M3 from the top at x =", screw_holes, "(heads under the tape); tape", rail_length, "mm");
  echo("INFO", "standoffs (flat bar", flat_bar[1][1], "mm, post", post[1], "mm): parts of the next slice, with the shaft plate");
}

colour_rail = "#7f8c8d";
colour_tape = [0.95, 0.95, 0.95];
module top_lug_rail() {
  color(colour_rail) difference() {
    translate(rail[0]) cube([rail_length, rail_bar, rail_bar]);
    for (x = screw_holes) translate([x, rail[0][1] - 1, rail_bar / 2]) rotate([-90, 0, 0]) cylinder(d = 3.4, h = rail_bar + 2, $fn = 16);
  }
  color(colour_tape) translate(rail[0] + [0, rail_bar]) cube([rail_length, slide_tape, rail_bar]);
}
top_lug_rail();
// Standoffs, for context.
color([0.5, 0.5, 0.5, 0.4]) for (r = rail_posts) translate(r[0]) cube([r[1][0], r[1][1], rail_bar]);
