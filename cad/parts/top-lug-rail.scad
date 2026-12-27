// Top lug rail, P-03: a bright steel square bar 6 x 6 mm (H-02), bare and
// greased with the food-grade grease H-11 (ADR-0033), one per side
// (2 in all). At the top transfer the back lug leaves its pin and slides
// along it (ADR-0028); kinematics.scad places it (rails) and its two
// standoffs (rail_posts): a post under its back end and a flat bar under
// its front part, both from the shaft plate. M4 screws come up through the
// standoffs into blind tapped holes in the bar, so nothing stands on its
// sliding face. The model checks its strength and sag over the free span
// between the standoffs under the back lug's worst load (ADR-0030), the
// lug at mid-span.
//
// Coordinates: x along the depth, y up, as the side view (the bar drawn in
// the x-y plane, extruded across the width).
//
// Traces to: P-03; SC-01, SC-05, SC-21, SC-28; ADR-0028, ADR-0030,
// ADR-0031, ADR-0033, ADR-0034 (standoffs' share of the support sag);
// K-07, K-08; R-01, R-31.
//
// Estimates used (see cad/lib/parameters.scad): load factor, yield margin,
// sag share, the loads and their inputs.
//
// Breaking runs (each must stop with ERROR):
//   -D 'rail_bar=5'           (bending stress over the allowed, and sag)
//   -D 'sag_share_rail=0.05'  (sag over the rail's share)
//   -D 'load_factor=2'        (bending stress over the allowed)
//   -D 'top_rail_screw_inset=110' (a screw comes to its standoff's edge)
//   -D 'top_support_sag=0.18' (the flat-bar standoff sags over its share, ADR-0034)
//
// Render: scripts/render-parts.sh (build/parts/top-lug-rail.png).
//
// The standoffs are parts of the next slice; the flat bar as sized in the
// side view must keep within what the lug and the rail leave of the
// support sag (sag_share_standoffs, ADR-0034), checked here as a cantilever
// from the shaft plate; the post under the back end carries its load
// straight down and is left to that slice.

include <../lib/kinematics.scad>   // includes parameters.scad
include <../lib/colours.scad>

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
// Screws from below: two through the flat bar, one through the post.
screw_holes = [flat_bar[0][0] + top_rail_screw_inset, flat_bar[0][0] + flat_bar[1][0] - top_rail_screw_inset, post[0][0] + post[1][0] / 2];
tap_depth = rail_bar - 2;            // blind thread; the tap drill goes 0.5 mm deeper and leaves 1.5 mm of bar under the sliding face (review F27)
drill_depth = tap_depth + 0.5;
flat_bar_screw = flat_bar[1][1] + tap_depth;   // H-09 length through the flat bar into the thread
in_standoffs = min(concat([for (x = [screw_holes[0], screw_holes[1]]) min(x - flat_bar[0][0], flat_bar[0][0] + flat_bar[1][0] - x)],
                          [min(screw_holes[2] - post[0][0], post[0][0] + post[1][0] - screw_holes[2])]));
// The flat bar as a steel cantilever across the width, from the shaft
// plate to the rail, under the rail load (an estimate for the next slice).
standoff_span = a2_start("fixed") - a2_centre("rail");
flat_bar_sag = rail_load * pow(standoff_span, 3) / (3 * steel_modulus * flat_bar[1][0] * pow(flat_bar[1][1], 3) / 12);

run_checks = true;
if (run_checks) {
  assert(in_standoffs >= screw_small && tap_depth >= thread_engagement_min * screw_small && rail_bar - drill_depth >= 1.5 - 0.01,
         str("a rail screw comes ", in_standoffs, " mm from its standoff's edge, or the bar takes too little thread (", tap_depth, " mm)"));
  echo("CHECK", "rail screws from below within their standoffs, with enough thread in the bar under its sliding face (ADR-0033, K-08)",
       in_standoffs, ">=", screw_small, tap_depth, ">=", thread_engagement_min * screw_small, rail_bar - drill_depth, ">=", 1.5, "ok");
  assert(rail_stress <= allowed_stress, str("the top lug rail: ", rail_stress, " N/mm2 over ", allowed_stress));
  echo("CHECK", "top lug rail bending over its free span, worst top transfer, with the load factor (ADR-0030)", rail_stress, "<=", allowed_stress, "N/mm2 ok");
  assert(rail_sag <= sag_share_rail, str("the top lug rail sags ", rail_sag, " mm, over its share ", sag_share_rail));
  echo("CHECK", "top lug rail sag over its free span, within its share of the support sag (ADR-0028)", rail_sag, "<=", sag_share_rail, "mm ok");
  echo("INFO", "top lug rail: free span", free_span, "mm between the flat bar and the post; load", rail_load, "N");
  echo("INFO", "cut list: 2 top lug rails, each", rail_length, "mm of square bar", rail_bar, "mm, ends chamfered 1 mm;",
       "3 blind holes tapped", str("M", screw_small, ","), tap_depth, "mm of thread from below (drill", tap_drill_small, "x", drill_depth, "mm), at x =", screw_holes,
       "; the sliding face greased at assembly (H-11); the flat bar's two screws", str("M", screw_small, " x ", flat_bar_screw), "(H-09), the post's screw sized with the post");
  assert(flat_bar_sag <= sag_share_standoffs, str("the flat-bar standoff sags ", flat_bar_sag, " mm under the rail load, over its share ", sag_share_standoffs));
  echo("CHECK", "flat-bar standoff as a cantilever from the shaft plate under the rail load, within the standoffs' share of the support sag (ADR-0028, ADR-0034)",
       [flat_bar[1][0], flat_bar[1][1], standoff_span], flat_bar_sag, "<=", sag_share_standoffs, "mm ok");
  echo("INFO", "standoffs (flat bar", flat_bar[1][1], "mm, post", post[1], "mm): parts of the next slice, with the shaft plate");
}

module top_lug_rail() {
  color(colour_rail) difference() {
    translate(rail[0]) cube([rail_length, rail_bar, rail_bar]);
    for (x = screw_holes) translate([x, rail[0][1] - 1, rail_bar / 2]) rotate([-90, 0, 0]) cylinder(d = tap_drill_small, h = drill_depth + 1, $fn = 16);
  }
}
top_lug_rail();
// Standoffs, for context.
color(colour_context) for (r = rail_posts) translate(r[0]) cube([r[1][0], r[1][1], rail_bar]);
