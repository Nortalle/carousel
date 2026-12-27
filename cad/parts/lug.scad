// Lug, P-01: a slice of unequal steel angle L 100 x 50 x 8 (H-01), one at
// each of the four lug places of a tray (ADR-0026, ADR-0031). Its long leg
// is the lug: it passes through a slot in the tray side wall, across the
// gap, the guard slot and the side frame's window, and rests on a pin or,
// for the back lug at the top transfer, on the top lug rail. Its short leg
// hangs down inside the tray against the wall, held by two countersunk M8
// screws put in from outside the wall and tapped into the leg (H-05): no
// nut in the gap, no screw tip inside the tray. All 24 lugs are the same
// part, fixed for good (the tray stays in the unit, ADR-0032). A groove
// across its top face takes the top edge of the side frame's window (P-05,
// ADR-0031); the leading undersides of the long leg carry the 45 degree
// lead-in chamfer of ADR-0028 where the lug meets its pins and rail. Made
// by sawing the angle to the lug length, sawing the long leg to its reach,
// sawing and filing the groove, filing the chamfers, drilling and tapping.
// The model draws the part and checks its strength and stiffness against
// the loads of parameters.scad, with the load factor and yield margin of
// ADR-0031.
//
// Coordinates: u across the width, from the inner face of the tray side
// wall outwards; v along the depth (the lug length); w up, from the lug's
// underside.
//
// Traces to: P-01; SC-01, SC-05, SC-09, SC-12, SC-13, SC-27, SC-40; F1, F2
// of docs/02-design/mechanism.md; ADR-0026, ADR-0028, ADR-0030, ADR-0031,
// ADR-0032, ADR-0034; K-04, K-08; R-01, R-12, R-36.
//
// Estimates used (see cad/lib/parameters.scad): load factor, yield margin,
// plywood bearing, sag share, screw places, bearing band, slot play and
// chamfer, the screw's use of its proof stress, the loads and their inputs.
//
// The tray's roll (the side wall bending out of its plane and the floor
// across the tray under the lug's root moment) is not in the sag check: it
// is a design stiffness of the whole tray (ADR-0034), carried into the side
// view's plays and tilt, and confirmed by the hang test of
// docs/02-design/top-transfer-stiffness.md. This model reports the
// estimates behind it.
//
// Breaking runs (each must stop with ERROR):
//   -D 'load_factor=8'       (bending stress over the allowed)
//   -D 'sag_share_lug=0.01'  (the lug sags over its share)
//   -D 'plywood_bearing=1'   (the short leg bears too hard on the tray wall)
//   -D 'lug_screw_near=9'    (the near screw's countersink reaches the slot)
//   -D 'lug_screw_stagger=2' (the two screws' countersinks leave no web between them)
//   -D 'lug_screw_stagger=9' (a screw's hole comes too near the leg's end)
//   -D 'plywood_bearing=1.7' (the near screw's head and the screws bear too hard on the wall)
//   -D 'lug_slot_chamfer=3'  (the angle's root fillet stands proud of the relief pocket)
//   -D 'lug_slot_relief=0.3' (the relief pocket is too shallow for the root fillet)
//   -D 'lug_screw_length=20' (the lug screw's tip comes out of the short leg into the tray)
//   -D 'lug_lead_in=12'      (the lead-in chamfers leave too little of the lug)
//   -D 'lug_angle_long=90'   (the lug does not reach across the pins)
//   -D 'lug_angle_short=60'  (the short leg reaches the tray floor)
//   -D 'lug_groove_depth=6.5' (the groove leaves too little of the lug)
//
// Render: scripts/render-parts.sh (build/parts/lug.png).

include <../lib/parameters.scad>

// --- Geometry ---
wall_out = tray_wall;                                  // outer face of the tray side wall
lug_end = wall_out + a2_end("pins");                   // the lug stops at the far side of the pins
lug_long_cut = lug_end + lug_angle_thickness;          // long leg, measured from the short leg's outer face
function lug_mass() = (lug_long_cut + lug_angle_short - lug_angle_thickness) * lug_angle_thickness * lug_length * steel_density / 1e9;   // one lug, for tray-3d.scad
u_rail = lug_u_rail;                                   // back lug on the top lug rail
u_pin = lug_u_pin;                                     // lug on its pin
u_fork = wall_out + a2_centre("transfer");             // fork pushing the lug
groove_u0 = wall_out + a2_start("runner");             // the side frame lies on the guard side of the runner layer
groove_width = side_frame_thickness + 2 * groove_fit_play;  // the frame's real thickness plus a fitting play (R-12, SC-27)
u_groove = lug_u_groove;

// --- Lead-in chamfers (ADR-0028): 45 degrees, lug_lead_in high, on both
// leading undersides, from the rail layer to the lug's end (pins and rail);
// the root keeps its whole section. ---
chamfer_u0 = wall_out + a2_start("rail") - 1;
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
// Beyond chamfer_u0 the section loses two lug_lead_in triangles: the rail
// and pin loads bend it there over the distance to their contact.
chamfer_area = section_width * section_height - pow(lug_lead_in, 2);
chamfer_centroid = (section_width * section_height * section_height / 2 - pow(lug_lead_in, 2) * lug_lead_in / 3) / chamfer_area;
chamfer_inertia = section_width * pow(section_height, 3) / 12 + section_width * section_height * pow(section_height / 2 - chamfer_centroid, 2)
  - 2 * (pow(lug_lead_in, 4) / 36 + pow(lug_lead_in, 2) / 2 * pow(chamfer_centroid - lug_lead_in / 3, 2));
modulus_chamfer = chamfer_inertia / max(chamfer_centroid, section_height - chamfer_centroid);
stress_chamfer = load_factor * max(lug_rest_load * (u_pin - chamfer_u0), rail_load * max(0, u_rail - chamfer_u0)) / modulus_chamfer;
// At the groove the lug is lug_groove_depth thinner; the pin load bends it
// there over the distance to the pin, the rail load over the distance to
// the rail.
modulus_groove = section_width * pow(section_height - lug_groove_depth, 2) / 6;
stress_groove = load_factor * max(lug_rest_load * (u_pin - u_groove), rail_load * (u_rail - u_groove)) / modulus_groove;
stress_rail = moment_rail / modulus_up + moment_push / modulus_side;
// The wall takes the lug's moment as a couple: the lower end of the short
// leg bears on the wall's inner face (band lug_bearing_band, less the toe
// radius that rounds its lower edge), the near screw pulls its countersunk
// head into the wall's outer face; the shear goes through both screws
// bearing in the wall.
leg_below = lug_angle_short - lug_angle_thickness;     // short leg below the lug's underside
band = lug_band;                                        // bearing band left by the toe radius (parameters.scad)
lever = lug_leg_lever;
// Root moments of the real cases: a lug on its pin; the back lug at the
// top transfer, the rail and the frame together (parameters.scad); and, as
// an envelope, the back lug on its rail carrying its whole side with no
// lip force (the load at the back).
root_moments = [lug_rest_load * u_pin, abs(lug_root_moment([[transfer_rail_side, u_rail], [-groove_down_back, u_groove]])), tray_weight / 2 * u_rail];
bearing_force_max = load_factor * max(root_moments) / lever;
bearing_stress = bearing_force_max / (lug_length * band);
head_area = PI / 4 * (pow(screw_large_head, 2) - pow(screw_large_hole, 2));
head_stress = bearing_force_max / head_area;
screw_shear = load_factor * max(rail_load, lug_rest_load) / 2;
screw_bearing_stress = screw_shear / (lug_screw * tray_wall);
// The screw goes through the wall into the short leg: enough thread in
// the leg, and its tip not past the leg into the tray.
thread_in_leg = lug_screw_length - tray_wall;
// The angle's root fillet sits at the slot's lower inner edge (review N3).
// The slot's chamfer, with the play, takes the wall away from the corner
// down to d = chamfer + play; it clears the arc's middle if d >= r (2 - sqrt 2).
// Below d, down to r, the arc still stands proud of the short leg's face by
// up to r - sqrt(r^2 - (r - d)^2): a pocket routed on the wall's inner face
// under the slot takes it (lug_slot_relief). Along the lug's underside it
// stands as proud into the slot's play below the lug.
fillet_d = lug_slot_chamfer + lug_slot_play;
fillet_proud = fillet_d >= lug_root_fillet ? 0 : lug_root_fillet - sqrt(pow(lug_root_fillet, 2) - pow(lug_root_fillet - fillet_d, 2));
fillet_diagonal = fillet_d - lug_root_fillet * (2 - sqrt(2));
// The near screw's countersink stays below the slot. The two screws are
// staggered along the lug (ADR-0036): their countersinks in the wall's
// outer face keep a web between them, and each hole keeps its distance to
// the leg's ends (EN 1993-1-8, table 3.3: e2 >= 1.2 d0, S-96).
countersink_d = screw_large_head + screw_countersink_over;
countersink_top = lug_screw_near - countersink_d / 2 - lug_slot_play;
screw_centres = [for (o = lug_screw_offsets) [lug_length / 2 + o[0], o[1]]];
countersink_web = norm(screw_centres[1] - screw_centres[0]) - countersink_d;
hole_end_distance = min([for (c = screw_centres) min(c[0], lug_length - c[0])]);
// Sag at the rail contact (no load factor), in the one load case of the
// top transfer (parameters.scad, review N2): the rail up at u_rail, the
// side frame down at the groove. The steel: the cantilever and the short
// leg turning on its near screw and band (review N1); the plywood: the
// wall's give under the band, across its plies.
loads_back = [[transfer_rail_side, u_rail], [-groove_down_back, u_groove]];
root_moment = lug_root_moment(loads_back);
sag_bend = lug_bend(loads_back, u_rail);
sag_leg = lug_turn(loads_back) * u_rail;
sag_root = lug_root_give(loads_back) * u_rail;
sag_total = sag_bend + sag_leg + sag_root;
// The rail load alone, as the earlier figures took it, for comparison.
moment_rail_alone = transfer_rail_side * u_rail;
leg_floor_gap = min([for (lg = lugs) lg[1] + lug_angle_thickness - lug_angle_short]) - tray_wall;

run_checks = true;
if (run_checks) {
  assert(lug_long_cut <= lug_angle_long, str("the lug needs a ", lug_long_cut, " mm long leg, the angle has ", lug_angle_long));
  // The leg and the floor belong to the same tray: a fitting gap, not a running clearance.
  assert(leg_floor_gap >= 1, str("the short leg of a lug comes ", leg_floor_gap, " mm from the tray floor"));
  assert(countersink_top >= 1 && lug_screw_far + 1.5 * lug_screw <= leg_below && lug_screw_far - lug_screw_near >= 2 * lug_screw,
         str("the screws do not fit in the short leg below the slot (countersink ", countersink_top, " mm under it)"));
  assert(countersink_web >= countersink_web_min && hole_end_distance >= 1.2 * screw_large_hole,
         str("the lug screws' countersinks leave ", countersink_web, " mm between them, a hole ", hole_end_distance, " mm from the leg's end"));
  echo("CHECK", "lug screws staggered along the lug: web between their countersinks in the tray wall (ISO 10642 heads), holes' distance to the leg's ends (1.2 d0)",
       countersink_web, ">=", countersink_web_min, hole_end_distance, ">=", 1.2 * screw_large_hole, "ok");
  assert(thread_in_leg >= thread_engagement_min * lug_screw && thread_in_leg <= lug_angle_thickness,
         str("an M", lug_screw, " x ", lug_screw_length, " screw keeps ", thread_in_leg, " mm in the ", lug_angle_thickness, " mm leg"));
  echo("CHECK", "lug cut from the angle: long leg across the pins, short leg clear of the tray floor, screws in the short leg, their thread in it and their tips not past it (H-01, H-05)",
       [lug_long_cut, lug_angle_long], leg_floor_gap, ">=", 1, [thread_in_leg, thread_engagement_min * lug_screw, lug_angle_thickness], "ok");

  assert(stress_rest <= allowed_stress, str("lug on its pin: ", stress_rest, " N/mm2 over ", allowed_stress));
  echo("CHECK", "lug on its pin, load against a wall, with the load factor (K-04)", stress_rest, "<=", allowed_stress, "N/mm2 ok");

  assert(stress_rail <= allowed_stress, str("back lug on the top lug rail: ", stress_rail, " N/mm2 over ", allowed_stress));
  echo("CHECK", "back lug on the top lug rail with the fork's push, worst top transfer, with the load factor (ADR-0028, ADR-0030)",
       stress_rail, "<=", allowed_stress, "N/mm2 ok");

  assert(stress_groove <= allowed_stress, str("the lug at the side frame groove: ", stress_groove, " N/mm2 over ", allowed_stress));
  echo("CHECK", "lug at the side frame groove, with the load factor (ADR-0031)", stress_groove, "<=", allowed_stress, "N/mm2 ok");

  assert(stress_chamfer <= allowed_stress && lug_lead_in <= section_height - 2,
         str("the lug at its lead-in chamfers: ", stress_chamfer, " N/mm2 over ", allowed_stress, ", or the chamfer is too deep"));
  echo("CHECK", "lug at its lead-in chamfers, with the load factor (ADR-0028)", stress_chamfer, "<=", allowed_stress, "N/mm2 ok");

  assert(fillet_diagonal >= 0 && fillet_proud <= lug_slot_relief && fillet_proud < lug_slot_play,
         str("the angle's root fillet stands ", fillet_proud, " mm proud of the short leg past the slot's chamfer: more than the relief (", lug_slot_relief, ") or the slot's play"));
  echo("CHECK", "slot chamfer, relief pocket and play take the angle's root fillet, so the short leg bears flat on the wall (EN 10056-1, review N3)",
       fillet_diagonal, ">=", 0, fillet_proud, "<=", [lug_slot_relief, lug_slot_play], "ok");

  // The steel and the wall's give under the band must keep within the
  // lug's share. The tray's roll is the design stiffness of ADR-0034,
  // reported below and counted in the side view.
  assert(sag_total <= sag_share_lug, str("the lug sags ", sag_total, " mm at the rail, over its share ", sag_share_lug));
  echo("CHECK", "back lug sag at the rail contact, rail and frame loads together: cantilever, short leg turning, wall's give under the band, within its share of the support sag (ADR-0028)",
       [sag_bend, sag_leg, sag_root], sag_total, "<=", sag_share_lug, "mm ok");
  // The bare box at the front lug, at rest: the wall strip, the floor under
  // both lugs of the side, and the contents' own turn of the floor's edge.
  bare_turn = lug_rest_load * u_pin / roll_wall_estimates[0] + tray_weight / 2 * u_pin / roll_floor_estimate + roll_contents_turn;
  echo("INFO", "tray roll (ADR-0034): design stiffness", tray_roll_stiffness, "N mm/rad per lug root, the tray with its top frame; bare-box estimates: side wall as a strip from the floor",
       roll_wall_estimates, "(front, back lug), floor across the tray", roll_floor_estimate, "per side, the contents turning the floor's edge", roll_contents_turn,
       "rad, so the bare box about", lug_rest_load * u_pin / bare_turn, "at the front lug; at the top transfer the back lug's root moment is", root_moment,
       "N mm (the rail load alone would give", moment_rail_alone, "N mm), at rest the front lug's up to", lug_rest_load * u_pin, "N mm");
  assert(bearing_stress <= plywood_bearing && head_stress <= plywood_bearing && screw_bearing_stress <= plywood_bearing,
         str("the lug bears too hard on the tray wall: band ", bearing_stress, ", near screw head ", head_stress, ", screws ", screw_bearing_stress, " N/mm2"));
  echo("CHECK", "short leg band, near screw head and screws bearing on the tray wall, with the load factor (H-05)",
       [bearing_stress, head_stress, screw_bearing_stress], "<=", plywood_bearing, "N/mm2 ok");

  echo("INFO", "lug loads: on its pin", lug_rest_load, "N at", u_pin, "mm; on the rail", rail_load, "N at", u_rail,
       "mm; frame on the back groove", groove_down_back, "N down at", u_groove, "mm; fork push", top_slide_force / 2, "N at", u_fork, "mm; lug", lug_length, "x", lug_angle_thickness, "mm");
  echo("INFO", "cut list: 24 lugs (6 trays x 4), each", lug_length, "mm of angle, long leg sawn to", lug_long_cut,
       "mm; short leg tapped", str("M", lug_screw), "at", screw_centres, "mm (along the lug from its front end, below its underside); groove", groove_width, "x", lug_groove_depth,
       "mm across the top face, from u =", groove_u0, "; lead-in chamfers", lug_lead_in, "mm at 45 degrees on both leading undersides from u =", chamfer_u0,
       "; wall slot", lug_length + 2 * lug_slot_play, "x", lug_angle_thickness + 2 * lug_slot_play, "mm, its lower inner edge chamfered", lug_slot_chamfer,
       "mm, with a pocket", lug_slot_relief, "mm deep on the inner face from the chamfer down to", lug_root_fillet + lug_slot_play, "mm below the slot");
  tray_inside = (inner_width - 2 * (strip_framing + gap) - 2 * tray_wall) * (tray_depth - 2 * tray_wall) * item_height;
  echo("INFO", "inside the tray, the short leg takes", lug_angle_thickness, "x", lug_length, "x", leg_below,
       "mm at each lug (4 per tray):", 4 * lug_angle_thickness * lug_length * leg_below / tray_inside,
       "of the tray's usable volume counted in K-02, not taken off there");
}

// --- Drawing ---
include <../lib/colours.scad>
colour_wall = colour_tray_wall;

module lug() {
  color(colour_lug) difference() {
    union() {
      translate([-lug_angle_thickness, 0, 0]) cube([lug_long_cut, lug_length, lug_angle_thickness]);
      translate([-lug_angle_thickness, 0, lug_angle_thickness - lug_angle_short]) cube([lug_angle_thickness, lug_length, lug_angle_short]);
      // root fillet in the concave corner, under the long leg and outboard of the short leg
      difference() {
        translate([0, 0, -lug_root_fillet]) cube([lug_root_fillet, lug_length, lug_root_fillet]);
        translate([lug_root_fillet, -1, -lug_root_fillet]) rotate([-90, 0, 0]) cylinder(r = lug_root_fillet, h = lug_length + 2, $fn = 48);
      }
    }
    // lead-in chamfers on both leading undersides: right triangles with legs lug_lead_in
    for (v = [0, 1]) translate([chamfer_u0, v * lug_length, 0]) rotate([0, 90, 0]) linear_extrude(lug_long_cut)
      polygon(v == 0 ? [[1, -1], [1, lug_lead_in], [-lug_lead_in, -1]] : [[1, 1], [1, -lug_lead_in], [-lug_lead_in, 1]]);
    for (c = screw_centres)
      translate([1, c[0], -c[1]]) rotate([0, -90, 0]) cylinder(d = tap_drill_large, h = lug_angle_thickness + 2, $fn = 24);
    translate([groove_u0 - 0.1, -1, lug_angle_thickness - lug_groove_depth]) cube([groove_width, lug_length + 2, lug_groove_depth + 1]);
  }
}

// The tray wall, cut away, with the lug slot and the two screws, for context.
module wall() {
  color(colour_wall) difference() {
    translate([0, -10, lug_angle_thickness - lug_angle_short - 10]) cube([tray_wall, lug_length + 20, lug_angle_short + 25]);
    translate([-1, -lug_slot_play, -lug_slot_play]) cube([tray_wall + 2, lug_length + 2 * lug_slot_play, lug_angle_thickness + 2 * lug_slot_play]);
    // the slot's chamfer on its lower inner edge, and the relief pocket under it
    translate([0, -lug_slot_play - 1, -lug_slot_play]) rotate([-90, 0, 0]) linear_extrude(lug_length + 2 * lug_slot_play + 2)
      polygon([[-1, -1], [lug_slot_chamfer, -1], [-1, lug_slot_chamfer + 1]]);
    translate([-1, -lug_slot_play, -lug_slot_play - lug_root_fillet]) cube([1 + lug_slot_relief, lug_length + 2 * lug_slot_play, lug_root_fillet]);
    for (c = screw_centres) translate([-1, c[0], -c[1]]) rotate([0, 90, 0]) cylinder(d = screw_large_hole, h = tray_wall + 2, $fn = 24);
  }
  color(colour_screw) for (c = screw_centres)
    translate([tray_wall, c[0], -c[1]]) rotate([0, -90, 0]) {
      cylinder(d1 = screw_large_head, d2 = lug_screw, h = (screw_large_head - lug_screw) / 2, $fn = 24);
      cylinder(d = lug_screw, h = lug_screw_length, $fn = 24);
    }
}

lug();
wall();
// Load points: pin (A) and rail (B).
for (u = [u_pin, u_rail]) color("#c0392b") translate([u, lug_length / 2, -6]) cylinder(d = 3, h = 5, $fn = 12);
