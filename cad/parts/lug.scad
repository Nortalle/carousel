// Lug, P-01: a slice of unequal steel angle L 100 x 50 x 8 (H-01), one at
// each of the four lug places of a tray (ADR-0026, ADR-0031). Its long leg
// is the lug: it passes through a slot in the tray side wall, across the
// gap, the guard slot and the side frame's window, and rests on a pin or,
// for the back lug at the top transfer, on the top lug rail. Its short leg
// hangs down inside the tray against the wall, held by two countersunk M6
// screws put in from outside the wall and tapped into the leg (H-05): no
// nut in the gap, no screw tip inside the tray. All 24 lugs are the same
// part. A groove across its top face takes the top edge of the side
// frame's window (P-05, ADR-0031). Made by sawing the angle to the lug
// length, sawing the long leg to its reach, sawing and filing the groove,
// drilling and tapping.
// The model draws the part and checks its strength and stiffness against
// the loads of parameters.scad, with the load factor and yield margin of
// ADR-0031.
//
// Coordinates: u across the width, from the inner face of the tray side
// wall outwards; v along the depth (the lug length); w up, from the lug's
// underside.
//
// Traces to: P-01; SC-01, SC-05, SC-09; F1, F2 of
// docs/02-design/mechanism.md; ADR-0026, ADR-0028, ADR-0030, ADR-0031;
// K-04; R-01.
//
// Estimates used (see cad/lib/parameters.scad): load factor, yield margin,
// plywood bearing, sag share, screw places, bearing band, slot play, the loads and
// their inputs.
//
// Breaking runs (each must stop with ERROR):
//   -D 'load_factor=8'       (bending stress over the allowed)
//   -D 'sag_share_lug=0.02'  (sag at the rail over the lug's share)
//   -D 'plywood_bearing=1'   (the short leg bears too hard on the tray wall)
//   -D 'lug_angle_long=90'   (the lug does not reach across the pins)
//   -D 'lug_angle_short=60'  (the short leg reaches the tray floor)
//   -D 'lug_groove_depth=6.5' (the groove leaves too little of the lug)
//
// Render (devcontainer image):
//   openscad --hardwarnings -o build/parts/lug.png --imgsize=1200,900 \
//     --colorscheme=Tomorrow --camera=60,20,20,55,0,35,330 cad/parts/lug.scad

include <../lib/parameters.scad>

// --- Geometry ---
wall_out = tray_wall;                                  // outer face of the tray side wall
lug_end = wall_out + a2_end("pins");                   // the lug stops at the far side of the pins
lug_long_cut = lug_end + lug_angle_thickness;          // long leg, measured from the short leg's outer face
u_rail = wall_out + a2_centre("rail");                 // back lug on the top lug rail
u_pin = wall_out + a2_centre("pins");                  // lug on its pin
u_fork = wall_out + a2_centre("transfer");             // fork pushing the lug
groove_u0 = wall_out + a2_start("runner");             // the side frame lies on the guard side of the runner layer
groove_width = side_frame_thickness + 2 * 0.1;         // the frame's real thickness plus a fitting play (R-12)
u_groove = groove_u0 + groove_width / 2;

// --- Section of the long leg (the lug), at the inner wall face ---
section_width = lug_length;                            // along the depth
section_height = lug_angle_thickness;
inertia = section_width * pow(section_height, 3) / 12;
modulus_up = section_width * pow(section_height, 2) / 6;       // for vertical loads
modulus_side = section_height * pow(section_width, 2) / 6;    // for the fork's horizontal push
allowed_stress = steel_yield / yield_safety;

// --- Load cases, N and N mm (moments about the inner wall face) ---
// A: a lug on its pin, the load against the front or back wall.
moment_rest = load_factor * lug_rest_load * u_pin;
// B: the back lug on the top lug rail at the top transfer, the load at the
// front and the tray moving backwards (rail_force_max on two lugs), with
// the fork's push on the lug at the same time.
rail_load = rail_force_max / 2;
moment_rail = load_factor * rail_load * u_rail;
moment_push = load_factor * top_slide_force / 2 * u_fork;
stress_rest = moment_rest / modulus_up;
// At the groove the lug is lug_groove_depth thinner; the pin load bends it
// there over the distance to the pin, the rail load over the distance to
// the rail.
modulus_groove = section_width * pow(section_height - lug_groove_depth, 2) / 6;
stress_groove = load_factor * max(lug_rest_load * (u_pin - u_groove), rail_load * (u_rail - u_groove)) / modulus_groove;
stress_rail = moment_rail / modulus_up + moment_push / modulus_side;
// The wall takes the lug's moment as a couple: the lower end of the short
// leg bears on the wall's inner face (band lug_bearing_band), the near
// screw pulls; the shear goes through both screws bearing in the wall.
leg_below = lug_angle_short - lug_angle_thickness;     // short leg below the lug's underside
lever = leg_below - lug_bearing_band / 2 - lug_screw_near;
function bearing_force(f, u) = f * u / lever;
bearing_force_max = load_factor * max(bearing_force(rail_load, u_rail), bearing_force(lug_rest_load, u_pin));
bearing_stress = bearing_force_max / (lug_length * lug_bearing_band);
screw_shear = load_factor * max(rail_load, lug_rest_load) / 2;
screw_bearing_stress = screw_shear / (lug_screw * tray_wall);
// M6 8.8 (stress area 20.1 mm2), kept to 60 % of the 640 N/mm2 proof stress.
screw_capacity = 20.1 * 640 * 0.6;
// Sag at the rail contact (no load factor): the cantilever's bending, plus
// the root turning as the wall gives under the bearing band (plywood across
// its plies, taken as a tenth of the in-plane modulus).
sag_bend = rail_load * pow(u_rail, 3) / (3 * steel_modulus * inertia);
root_give = bearing_force(rail_load, u_rail) / (lug_length * lug_bearing_band) / (plywood_modulus / 10) * tray_wall;
sag_root = root_give / lever * u_rail;
sag_total = sag_bend + sag_root;
leg_floor_gap = min([for (lg = lugs) lg[1] + lug_angle_thickness - lug_angle_short]) - tray_wall;

run_checks = true;
if (run_checks) {
  assert(lug_long_cut <= lug_angle_long, str("the lug needs a ", lug_long_cut, " mm long leg, the angle has ", lug_angle_long));
  // The leg and the floor belong to the same tray: a fitting gap, not a running clearance.
  assert(leg_floor_gap >= 1, str("the short leg of a lug comes ", leg_floor_gap, " mm from the tray floor"));
  assert(lug_screw_near >= lug_screw && lug_screw_far + 1.5 * lug_screw <= leg_below, "the screws do not fit in the short leg");
  echo("CHECK", "lug cut from the angle: long leg across the pins, short leg clear of the tray floor, screws in the short leg (H-01)",
       [lug_long_cut, lug_angle_long], leg_floor_gap, ">=", 1, "ok");

  assert(stress_rest <= allowed_stress, str("lug on its pin: ", stress_rest, " N/mm2 over ", allowed_stress));
  echo("CHECK", "lug on its pin, load against a wall, with the load factor (K-04)", stress_rest, "<=", allowed_stress, "N/mm2 ok");

  assert(stress_rail <= allowed_stress, str("back lug on the top lug rail: ", stress_rail, " N/mm2 over ", allowed_stress));
  echo("CHECK", "back lug on the top lug rail with the fork's push, worst top transfer, with the load factor (ADR-0028, ADR-0030)",
       stress_rail, "<=", allowed_stress, "N/mm2 ok");

  assert(stress_groove <= allowed_stress, str("the lug at the side frame groove: ", stress_groove, " N/mm2 over ", allowed_stress));
  echo("CHECK", "lug at the side frame groove, with the load factor (ADR-0031)", stress_groove, "<=", allowed_stress, "N/mm2 ok");

  assert(sag_total <= sag_share_lug, str("the lug sags ", sag_total, " mm at the rail, over its share ", sag_share_lug));
  echo("CHECK", "lug sag at the rail contact, root rotation included, within its share of the support sag (ADR-0028)",
       sag_total, "<=", sag_share_lug, "mm ok");

  assert(bearing_stress <= plywood_bearing, str("the short leg bears ", bearing_stress, " N/mm2 on the tray wall"));
  assert(screw_bearing_stress <= plywood_bearing, str("the lug screws bear ", screw_bearing_stress, " N/mm2 in the tray wall"));
  assert(bearing_force_max <= screw_capacity, "the near lug screw is overloaded");
  echo("CHECK", "short leg and screws bearing on the tray wall, near screw pull, with the load factor (H-05)",
       [bearing_stress, screw_bearing_stress], "<=", plywood_bearing, "N/mm2;", bearing_force_max, "<=", screw_capacity, "N ok");

  echo("INFO", "lug loads: on its pin", lug_rest_load, "N at", u_pin, "mm; on the rail", rail_load, "N at", u_rail,
       "mm; fork push", top_slide_force / 2, "N at", u_fork, "mm; lug", lug_length, "x", lug_angle_thickness, "mm");
  echo("INFO", "cut list: 24 lugs (6 trays x 4), each", lug_length, "mm of angle, long leg sawn to", lug_long_cut,
       "mm; short leg tapped M6 at", lug_screw_near, "and", lug_screw_far, "mm below the lug's underside; groove", groove_width, "x", lug_groove_depth, "mm across the top face, from u =", groove_u0);
  tray_inside = (inner_width - 2 * (strip_framing + gap) - 2 * tray_wall) * (tray_depth - 2 * tray_wall) * item_height;
  echo("INFO", "inside the tray, the short leg takes", lug_angle_thickness, "x", lug_length, "x", leg_below,
       "mm at each lug (4 per tray):", 4 * lug_angle_thickness * lug_length * leg_below / tray_inside,
       "of the tray's usable volume counted in K-02, not taken off there");
}

// --- Drawing ---
colour_lug = "#a0522d";      // as in side-view-2d.scad
colour_wall = [0.91, 0.53, 0.37, 0.35];
colour_screw = "#555555";

module lug() {
  color(colour_lug) difference() {
    union() {
      translate([-lug_angle_thickness, 0, 0]) cube([lug_long_cut, lug_length, lug_angle_thickness]);
      translate([-lug_angle_thickness, 0, lug_angle_thickness - lug_angle_short]) cube([lug_angle_thickness, lug_length, lug_angle_short]);
    }
    for (h = [lug_screw_near, lug_screw_far])
      translate([1, lug_length / 2, -h]) rotate([0, -90, 0]) cylinder(d = lug_screw, h = lug_angle_thickness + 2, $fn = 24);
    translate([groove_u0 - 0.1, -1, lug_angle_thickness - lug_groove_depth]) cube([groove_width, lug_length + 2, lug_groove_depth + 1]);
  }
}

// The tray wall, cut away, with the lug slot and the two screws, for context.
module wall() {
  color(colour_wall) difference() {
    translate([0, -10, lug_angle_thickness - lug_angle_short - 10]) cube([tray_wall, lug_length + 20, lug_angle_short + 25]);
    translate([-1, -lug_slot_play, -lug_slot_play]) cube([tray_wall + 2, lug_length + 2 * lug_slot_play, lug_angle_thickness + 2 * lug_slot_play]);
  }
  color(colour_screw) for (h = [lug_screw_near, lug_screw_far])
    translate([tray_wall, lug_length / 2, -h]) rotate([0, -90, 0]) {
      cylinder(d1 = 2 * lug_screw, d2 = lug_screw, h = lug_screw / 2, $fn = 24);
      cylinder(d = lug_screw, h = 16, $fn = 24);
    }
}

lug();
wall();
// Load points: pin (A) and rail (B).
for (u = [u_pin, u_rail]) color("#c0392b") translate([u, lug_length / 2, -6]) cylinder(d = 3, h = 5, $fn = 12);
