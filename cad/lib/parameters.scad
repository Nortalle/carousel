// Shared parameters of Carousel, in millimetres and degrees.
// Each input cites its source; "estimate" marks a value to confirm.
// Derived values are computed here, never typed elsewhere.
// Traces to: docs/00-framing/README.md (target cabinet), D-08, D-10,
// ADR-0020, ADR-0023, ADR-0024, ADR-0025, ADR-0026, ADR-0027, ADR-0028,
// ADR-0029, ADR-0030, ADR-0031, D-13, D-15, D-16, K-01, K-02, K-03, K-05,
// K-19, R-25, R-28, R-30, R-31; chain dimensions S-74, worm efficiency S-72,
// worm set S-82; part stock S-23, S-83, S-84, S-85.

// --- Cabinet (reference cabinet of the framing) ---
carcass_depth = 560;        // Nobilia standard base cabinet (S-03)
carcass_height = 720;       // Nobilia standard base cabinet (S-03)
board_thickness = 18;       // IKEA METOD 18 mm particleboard (S-01); bottom and top rails
back_allowance = 20;        // estimate: back panel and its clearance
plinth_height = 120;        // estimate within 100-150 mm (AS-07)
worktop_thickness = 40;     // estimate, drawn only
worktop_overhang = 20;      // estimate, worktop edge in front of the front face
plinth_setback = 60;        // estimate, drawn only

// --- Front (D-14, ADR-0024) ---
front_thickness = 18;       // estimate within the framing range 16-19 mm
front_clearance = 3;        // maintainer 2026-12-26 (R-25): reduced from 20 mm to the assembly tolerance
front_clearance_min = 3;    // estimate: assembly tolerance, no hardware behind the front
front_top_gap = 3;          // estimate: flap top to worktop underside
flap_joint = 3;             // estimate: joint between the flap and the fixed front

// --- Safety and reach ---
gap = 25;                   // K-05 closing gap, D-10 everywhere
reach_limit = 255;          // K-19 (ADA 308.3.1 obstruction depth, S-60)
k16_low = 380;              // K-16 operable range, low end (ADA 308, S-60)
k16_high = 1200;            // K-16 operable range, high end (Merkblatt 016, S-61)
hand_allowance = 20;        // estimate: room for fingers above an item lifted over the front wall

// --- Mechanism (D-08, ADR-0020) ---
places_per_column = 4;      // D-08
tray_count = 6;             // D-08
tray_wall = 9;              // T-19 tray wall and floor
front_wall_height = 15;     // ADR-0029 (was 40, maintainer 2026-12-26, D-15): low front wall, from the tray bottom, so that items of the full height lift over it at the front top place (SC-07; estimate to test)
carrier_allowance = 0;      // ADR-0029: the drive sits in the side strips; T-19 kept 30 mm per place for carriers

// --- Column loops, function F1-A2 (ADR-0026, two offset loops per side; ADR-0027, 08B chain) ---
chain_pitch = 12.7;         // ISO 606 08B-1 (S-74)
links_per_pitch = 13;       // ADR-0027: one place = 13 links, the whole number nearest the height budget
pins_per_loop = 7;          // 7 x 13 = 91 links: a 13-tooth sprocket at each end
chain_half_width = 6;       // 08B-1 inner plate height 11.81 mm (S-74), halved and rounded
pin_radius = 4;             // estimate: support pin
// ADR-0027: a pin bracket sits on one K2 attachment (one on every outer
// link); as 13 links per place is odd, every other pin overhangs its
// attachment by one pitch, rigid with that link. Direction of the
// overhang along the chain: +1 the attachment is ahead of the pin, -1
// behind it (estimate, the model reports the support error of each).
pin_overhang_dir = 1;
pin_support_error_max = 2.5; // estimate: height error a pin may give a lug
// Bracket requirement (ADR-0027): the pin centre lies on the line of its
// link's joints. The K2 attachment face is 8.9 mm off that line (S-78); a
// pin left there is about 3 to 5 mm off its height at a sprocket tangent.
pin_offset = 0;              // pin centre off its link's line, to the left of the chain's travel
pin_level_band = 1;          // a pin within this of the support error limit counts as at the lug's level
// Transfer supports (ADR-0028), fixed, carrying a tray during a transfer
// once its lugs leave their pins, all in the guarded side strips: at the
// bottom, a runner rail under a runner along the tray bottom edge (nothing
// passes under the bottom place); at the top, a rail under the back lug and
// a lip over a tab along the full-height top of the side wall (nothing
// passes above the top place). Runners, tabs, the runner rail and the lip
// share one width layer outboard of the guard sheet: runner and tab hang
// from the lugs by stems in that layer (a side frame per tray side), so
// only the lugs pass the guard slots.
rail_bar = 6;                // ADR-0031: top lug rail (P-03), bright steel square bar 6 mm (H-02, S-84)
slide_tape = 0.3;            // ADR-0031: UHMW-PE film tape on the rails and the lip (H-04, S-85)
rail_thickness = rail_bar + slide_tape;  // lug rail height under the lug
rail_width = rail_bar;       // lug rail width layer (plan view)
rail_support_min = 5;        // estimate: least length of a lug borne by a pin or its rail
side_frame_thickness = 6.5;  // ADR-0031: side frame (P-05), birch plywood 6.5 mm (S-23)
frame_bracket_thickness = 3; // ADR-0031: frame bracket (P-02), steel angle L 20 x 20 x 3 (H-03)
runner_width = side_frame_thickness + frame_bracket_thickness;  // runner layer (side frame with its brackets, runner rail, lip), plan view
runner_thickness = 6;        // estimate: runner along the tray bottom edge and tab along the side wall top
runner_rail_height = 10;     // estimate: runner rail under the bottom place, within the bottom gap
runner_rail_drop = 1;        // estimate: runner rail top below the tray's resting height, more than the pin error, so pins carry at rest
hold_down_gap = 1;           // estimate: play between the tab and the lip
hold_down_height = 8;        // estimate: lip, within the top gap
hold_down_margin_min = 0.25; // estimate: play left over the worst pin height error, so a rising tab cannot jam
frame_edge_min = 6;          // ADR-0031: least plywood around a side frame window
post_width = 10;             // estimate: least length along the depth of a standoff holding the top lug rail
post_flat_min = 3;           // estimate: least thickness of a flat-bar standoff under the top lug rail
post_height = 10;            // estimate: height of the post under the top lug rail's back end (the free strip runs the column height)
// Stiffness requirements (ADR-0028), for part design and the mock-up: the
// largest give allowed under the worst top transfer loads (rail_force_max
// and lip_force_max below, ADR-0030). Each 0.1 mm at the
// back lug adds about 0.39 mm to the front drop of the tilted tray, each
// 0.1 mm at the tab or the lip about 0.29 mm.
top_support_sag = 0.15;      // estimate: sag of the back lug's support path (rail, standoffs, lug) under the rail load
tab_give = 0.15;             // estimate: give of the tab, the lip and its hangers under the lip load
lug_reach = 80;              // estimate: lug from the tray side wall to the pins, gap included (side-strip-plan-2d.scad derives it for A2 and checks it)
tray_support_min = 50;       // estimate: least length of runner on its rail, or of tab under its lip
tilt_allowance = 4;          // estimate: height kept per place for the forward tilt of a top transfer (front drop with the support give below)
lug_lead_in = 4;             // estimate: chamfer on the lugs' leading undersides, to ride onto a pin a little low
// Sliding (estimates, for the handle force K-03): design load per tray
// (Q-04), tray mass, friction of UHMW-PE strips on the rails and the lip.
tray_load = 10;              // kg
tray_mass = 2;               // kg
slide_friction = 0.15;
load_cog_front = 50;         // estimate: nearest the load's centre of gravity comes to the tray front (a row of jars against the front wall); the worst case for the top transfer
gravity = 9.81;              // m/s2

// --- Drive, functions F3 and F4 (ADR-0021, ADR-0022, ADR-0030) ---
// The handle sits on the worm shaft; a selector lever with a dog clutch
// chooses the motion (ADR-0021). The columns run through a single-start
// worm whose wheel sits on a column sprocket shaft (ADR-0022), the transfer
// loops through their own chain ratio.
handle_force_max = 20;       // K-03, N
force_margin = 0.85;         // ADR-0030: each motion is sized to at most 85 % of K-03 at the estimated values
crank_radius = 125;          // ADR-0030 (was 80 mm, estimate): handle radius
handle_speed = 1;            // estimate: handle turns per second at the K-03 force
handle_efficiency = 0.95;    // estimate: handle-shaft bearings and the selector's dog clutch, before the worm
worm_ratio = 15;             // ADR-0030: HPC Europe PWG2.0-15-1 wheel, 15 teeth, single start (S-82)
worm_module = 2;             // S-82
worm_diameter = 25;          // S-82: reference diameter of the PW2.0-1 worm (centre distance 27.5 mm, wheel 30 mm)
worm_wheel_rating = 11.30;   // S-82: wheel torque, N m, at 100 r/min, a guide value
worm_guide_lead = 4.1;       // S-72: a single-start worm at a 4 deg 6 min lead...
worm_guide_efficiency = 0.45; // S-72: ...has a guide efficiency of 0.45 running; the running friction angle follows
worm_friction_start = 0.18;  // estimate: effective flank friction at start under load, steel on bronze, lubricated
column_drive_efficiency = 0.97 * 0.99 * 0.97; // estimates: spur pair to the back column, cross shaft bearings, link to the offset loops
chain_friction = 0.03;       // estimate: chain and sprocket-bearing losses of the column loops, as a fraction of the weight they carry
transfer_ratio = 1.5;        // ADR-0030: handle turns per transfer sprocket turn (for example a 10-tooth sprocket driving a 15-tooth one)
transfer_efficiency = 0.85;  // estimate: dog clutch, chain stages and bearings from the handle to the transfer shafts
lever_action_time = 1.2;     // estimate: one move of the selector lever, s
k01_target = 70;             // K-01 (ADR-0030; was about 60 s, D-13), s
lug_height = 65;            // option A reference only (plan view): one lug per side
lug_thickness = 8;           // ADR-0031: lug height, the thickness of the angle H-01 (S-83)
part_clearance = 5;         // estimate: running clearance between drive parts
guard_thickness = 2;        // estimate: sheet guard

// --- Parts and materials (ADR-0031) ---
steel_yield = 235;           // S235JR (EN 10025-2), least yield strength, N/mm2
steel_modulus = 210000;      // N/mm2
plywood_bearing = 5;         // estimate: allowed bearing stress on a birch plywood face or edge, N/mm2
load_factor = 1.5;           // estimate: shocks when a lug lands on its pin or a tray is loaded roughly
yield_safety = 1.5;          // estimate: margin on the yield strength after the load factor
// The back lug's support sag of ADR-0028 (top_support_sag), shared out:
sag_share_lug = 0.05;        // estimate: the lug, its root in the tray wall included
sag_share_rail = 0.08;       // estimate: the top lug rail between its standoffs
sag_share_standoffs = 0.02;  // estimate: the standoffs from the shaft plate
tab_give_share_frame = 0.08; // estimate: the frame's fit play and the back lug's bending; the lip and its hangers get the rest of tab_give
laser_bed = [610, 305];      // reference fablab: Epilog Mini 24 working area
// Lug (P-01): a slice of unequal steel angle (H-01, S-83), lug_length
// long. Its long leg is the lug: it passes through a slot in the tray side
// wall and reaches the pins; its short leg hangs down inside the tray,
// against the wall, held by two countersunk screws from outside the wall,
// tapped into the leg (H-05). Hanging down keeps it under the sloping edge
// of the side wall at the front lug.
lug_angle_long = 100;        // H-01: L 100 x 50 x 8
lug_angle_short = 50;
lug_angle_thickness = lug_thickness;  // H-01
lug_screw = 6;               // H-05: M6 x 16 countersunk screws (ISO 10642)
lug_screw_near = 10;         // estimate: near screw centre below the lug's underside
lug_screw_far = 32;          // estimate: far screw centre below the lug's underside
lug_bearing_band = 10;       // estimate: band at the lower end of the short leg bearing on the wall
lug_slot_play = 0.5;         // estimate: play around the lug in the tray wall slot, each side
// Side frame (P-05) and frame bracket (P-02): each lug passes through a
// window of the side frame. The window's top edge sits in a groove sawn
// and filed across the lug's top face, which locates the frame across the
// width; the bracket's short leg, pushed in under the lug, fills the
// window below it, and its other leg is screwed to the frame's outer face
// (two M4 countersunk screws from the guard side, tapped into the leg, H-06).
lug_groove_depth = 2;        // ADR-0031: groove across the lug's top face
frame_window_play = 1;       // ADR-0031: the window passes the lug with this play while the frame slides on
frame_window_side = 0.25;    // estimate: play of the window along the lug length, each end
frame_fit_play = 0.05;       // estimate: vertical play left in the window once the bracket's leg is filed to a push fit
frame_bracket_leg = 20;      // H-03: L 20 x 20 x 3
frame_bracket_length = 30;   // ADR-0031: along the depth, within the lug length
frame_screw = 4;             // H-06: M4 x 10 countersunk screws (ISO 10642)
// Runner rail (P-04): a strip of 9 mm birch plywood (the tray board) on
// edge, standing on the carcass bottom over its whole length, its top
// edge the rail under UHMW-PE tape; three small angle brackets (H-07) hold
// it to the carcass bottom.
runner_rail_board = 9;       // ADR-0031: birch plywood 9 mm, as the trays (T-19, S-23)
runner_rail_brackets = 3;    // H-07
plywood_modulus = 9000;      // estimate: birch plywood, in-plane, N/mm2
// 08B chain: least breaking load (S-74) and the margin kept for a slow hand drive.
chain_breaking = 17800;      // N
chain_safety = 8;            // estimate

// --- Transfer loops, function F2-A (loop with forks of two dogs, ADR-0025) ---
// Dogs as short as the lug allows: lug height, running clearance, and the
// chain plates above the pitch line; they count twice in the height budget
// (they pass under the loop on its return strand).
dog_height = lug_thickness + part_clearance + chain_half_width;
dog_length = 10;            // estimate: each dog of a fork
dog_engagement_min = 6;     // estimate: height over which a dog bears on the lug
fork_play = 2;              // estimate: clearance between the lug and each dog of a fork
// ADR-0027: each dog sits on its own chain attachment, one on every outer
// link, so the dogs of a fork are a whole number of attachment spacings
// apart; the lug fills the space between them less the play.
fork_dog_spacing = 4 * chain_pitch;
lug_length = fork_dog_spacing - dog_length - 2 * fork_play;
transfer_links_per_stroke = 20; // ADR-0027: forks one stroke apart on an 08B chain, an even number of links
transfer_sprocket_teeth = 10;   // ADR-0027, catalogue sprocket (S-80)
transfer_sprocket_diameter = chain_pitch / sin(180 / transfer_sprocket_teeth);  // pitch diameter

// --- Side strips, plan view (F1 options A and A2, F2-A) ---
carcass_width = 600;        // framing, target cabinet table: inner width 564 = 600 - 2 x 18 mm
strip_framing = 84;         // ADR-0029 (was 20 mm, T-19): side strip per side, tray width about 346 = 564 - 2 x (84 + 25) mm
reference_inner_depth = 520; // framing, target cabinet table: usable inner depth (estimate); the fixed base of K-02, which does not follow usable_depth (ADR-0029)
k02_target = 0.24;          // K-02 (ADR-0029; was 28 %): usable volume against the reference cabinet's inner volume
shaft_plate = 6;            // estimate: plate on the carcass side carrying the shafts
width_clearance = 2;        // estimate: running clearance between two layers across the width
pin_bearing = 8;            // estimate: length of support pin under the lug, across the width
guide_width = 8;            // estimate: vertical guide rail with its follower (option A only)
bracket_width = 6;          // estimate: bracket from the bottom or top rail carrying a transfer shaft
bracket_depth = 16;         // estimate: bracket bar along the depth, side view
shaft_radius = 4;           // estimate: M8 shaft
// Drive widths across the width, sprockets or pulleys included:
// 08B-1: pin length 17.0 mm, 20.9 mm at the connecting link (S-74), the
// chain the sprocket and pitch above are drawn for; T5 or AT5 belt 10 mm
// wide (S-76) with two pulley flanges of 1.5 mm (estimate).
drive_widths = [["08B chain", 17.0 + 3.9], ["T5 or AT5 belt 10 mm", 10 + 2 * 1.5]];
column_drive = 0;           // index into drive_widths for the column loops
transfer_drive = 0;         // index into drive_widths for the transfer loops (maintainer 2026-12-26: 08B chain)
// Option A2: two loops per side, lugs at two depths and two heights. The
// front lug is the lower one and drives the bottom transfer; the back lug
// is the upper one and drives the top transfer.
a2_lug_front_x = 56;        // estimate (ADR-0026): front lug from the tray front
a2_lug_low = 54;            // estimate: lower (front) lug above the tray bottom
a2_lug_rise = 23;           // estimate: upper (back) lug above the lower one (diagonal hold)

// --- Derived ---

usable_height = carcass_height - 2 * board_thickness;
usable_depth = carcass_depth - back_allowance - front_clearance;
pitch = links_per_pitch * chain_pitch;
// The trays fill what the chain pitch leaves: closing gaps of K-05 above
// the top tray and below the bottom one, the rest of each pitch between.
tray_height = usable_height - 2 * gap - (places_per_column - 1) * pitch - tilt_allowance;  // ADR-0028: room for the top transfer tilt
tray_depth = 218;           // D-15 (maintainer 2026-12-26): the reach of K-19 is 255 mm
// A fork leaves its lug against the pushing dog, so a tray in the front
// column always sits fork_play behind its loaded strand's reference and a
// tray in the back column fork_play in front of it, in both directions.
// The column spacing is the stroke of a fork, a whole number of links of
// the transfer chain; the gap between the columns takes what is left.
stroke = transfer_links_per_stroke * chain_pitch;
column_gap = stroke - tray_depth - 2 * fork_play;
item_height = tray_height - tray_wall - carrier_allowance;
loop_length = pins_per_loop * pitch;
loop_straight = (places_per_column - 1) * pitch;
sprocket_teeth = (loop_length - 2 * loop_straight) / chain_pitch;   // links wrapped on the two half sprockets
sprocket_diameter = chain_pitch / sin(180 / sprocket_teeth);        // pitch diameter
sprocket_radius = sprocket_diameter / 2;
lug_x = tray_depth / 2;     // option A reference only (plan view)
fork_half = fork_dog_spacing / 2;  // fork centre to each dog centre

// Origins: x from the outer face of the closed front, backwards;
// y from the floor, upwards.
bottom_y = plinth_height + board_thickness;       // usable bottom
top_y = bottom_y + usable_height;                 // usable top
front_inner_x = front_thickness;
usable_front_x = front_inner_x + front_clearance;
usable_back_x = usable_front_x + usable_depth;   // the back gap ends here
front_column_x = usable_front_x + gap - fork_play;  // reference of the front column: trays sit fork_play behind it
back_column_x = front_column_x + stroke;            // reference of the back column: trays sit fork_play in front of it
back_gap = usable_back_x - (back_column_x - fork_play + tray_depth);

function place_bottom(i) = bottom_y + gap + i * pitch;

// Reach of R-25: from the front face to the inner back wall of the tray
// at the front top place.
reach = front_column_x + fork_play + tray_depth - tray_wall;

// Flap: from the tray bottom of the top place to the worktop gap.
flap_bottom_y = place_bottom(places_per_column - 1);
flap_top_y = plinth_height + carcass_height - front_top_gap;
flap_height = flap_top_y - flap_bottom_y;
worktop_bottom_y = plinth_height + carcass_height;

inner_width = carcass_width - 2 * board_thickness;
a2_lug_back_x = tray_depth - a2_lug_front_x;
// The lugs of one tray side, [x from the tray front, height of the lug
// bottom above the tray bottom] (ADR-0026): lug 0 drives the bottom
// transfer, lug 1 the top transfer; each rests on a pin of its own loop.
lugs = [[a2_lug_front_x, a2_lug_low], [a2_lug_back_x, a2_lug_low + a2_lug_rise]];

// The A2 side strip seen from the tray, layer by layer (plan view;
// ADR-0026, ADR-0028, ADR-0031): [name, width, kind], from the outer face
// of the tray side wall to the carcass side. The plan view draws it and the
// part models take their lever arms from it.
a2_layers_from_tray = [
  ["gap K-05", gap, "gap"], ["guards (slotted for lugs)", guard_thickness, "guard"], ["", width_clearance, "clear"],
  ["side frames, runner rail, lip", runner_width, "runner"], ["", width_clearance, "clear"],
  ["shaft brackets and top lug rail", max(bracket_width, rail_width), "rail"], ["", width_clearance, "clear"],
  ["transfer loop and forks", drive_widths[transfer_drive][1], "transfer"], ["", width_clearance, "clear"],
  ["pins under lugs", pin_bearing, "pins"], ["", width_clearance, "clear"],
  ["column loop", drive_widths[column_drive][1], "chain"], ["shaft plate", shaft_plate, "fixed"]];
function a2_index(kind, i = 0) = a2_layers_from_tray[i][2] == kind ? i : a2_index(kind, i + 1);
function a2_start(kind) = let (k = a2_index(kind)) k == 0 ? 0 : sum_widths([for (i = [0 : k - 1]) a2_layers_from_tray[i][1]]);
function sum_widths(v, i = 0) = i >= len(v) ? 0 : v[i] + sum_widths(v, i + 1);
function a2_centre(kind) = a2_start(kind) + a2_layers_from_tray[a2_index(kind)][1] / 2;
function a2_end(kind) = a2_start(kind) + a2_layers_from_tray[a2_index(kind)][1];

// Loads (ADR-0028, ADR-0030): a tray at the design load, the load's centre
// of gravity at x from the tray front, the tray's own at its middle. At the
// top transfer the back lug rests on its rail (at the lug bottom) and the
// tab at the tray back is held down by the lip (at the tray top); the fork
// pushes at mid-lug. Friction at the rail and the lip opposes the motion, v
// = +1 when the tray moves backwards (towards +x), -1 forwards; its moment
// changes the lip force. Moments about the tray's front bottom corner give
// the lip force (linear in it), the rail carries the weight and the lip.
tray_weight = (tray_load + tray_mass) * gravity;
function top_lip_force(load_x, v) =
  let (mg = tray_load * gravity * load_x + tray_mass * gravity * tray_depth / 2,
       hp = lugs[1][1] + lug_thickness / 2,
       a = lugs[1][0] + v * slide_friction * (lugs[1][1] - hp),
       b = tray_depth - v * slide_friction * (tray_height - hp))
  (tray_weight * a - mg) / (b - a);
function top_rail_force(load_x, v) = top_lip_force(load_x, v) + tray_weight;
// The worst case puts the load at the front and moves the tray backwards
// (the reverse cycle); both directions are reported.
rail_force_max = max(top_rail_force(load_cog_front, 1), top_rail_force(load_cog_front, -1));
lip_force_max = max(top_lip_force(load_cog_front, 1), top_lip_force(load_cog_front, -1));
// Both transfers run at once (ADR-0020): sliding force on the forks.
bottom_slide_force = slide_friction * tray_weight;
top_slide_force = slide_friction * (rail_force_max + lip_force_max);
// A tray resting on its pins (or stepping): each side carries half the
// tray, shared between the front and the back lug by the centre of
// gravity; the worst puts the load against the front or the back wall.
function tray_cog_x(load_x) = (tray_load * load_x + tray_mass * tray_depth / 2) / (tray_load + tray_mass);
function lug_share(load_x, k) = let (c = tray_cog_x(load_x), f = (lugs[1][0] - c) / (lugs[1][0] - lugs[0][0])) k == 0 ? f : 1 - f;
lug_rest_load = tray_weight / 2 * max(lug_share(load_cog_front, 0), lug_share(tray_depth - load_cog_front, 1));
// Column step: the worst imbalance, one column with its trays at the
// design load and the other empty (SC-05, R-24); tray weights cancel.
column_imbalance = (places_per_column - 1) * tray_load * gravity;
column_carried = tray_count * tray_weight;   // every tray loaded, for the chain losses

assert(gap >= 25, "K-05: the closing gap must be at least 25 mm");
assert(pitch > gap + tray_wall, "the pitch leaves no room for a tray");
assert(pitch - tray_height >= gap, "K-05: the chain pitch leaves less than the closing gap between trays");
assert(links_per_pitch == round(links_per_pitch) && transfer_links_per_stroke == round(transfer_links_per_stroke),
       "pitch and stroke must be whole numbers of links");
assert((3 * transfer_links_per_stroke) % 2 == 0, "a transfer loop must have an even number of links");
assert(sprocket_teeth >= 9 && transfer_sprocket_teeth >= 9, "sprocket below 9 teeth");
assert(abs(sprocket_teeth - round(sprocket_teeth)) < 1e-6, "the loop does not wrap a whole number of sprocket teeth");
assert(item_height > 0, "no item height left");
assert(tray_depth > 2 * sprocket_diameter, "the tray is too shallow for the loops");
assert(front_clearance >= front_clearance_min, "front clearance below the assembly tolerance");
assert(back_gap >= gap, "K-05: back gap below 25 mm");
assert(column_gap >= gap, "K-05: the stroke leaves less than the closing gap between the columns");
assert(front_wall_height > tray_wall && front_wall_height < tray_height, "front wall height out of range");
assert(min([for (l = lugs) l[1]]) >= sprocket_radius + chain_half_width + pin_radius - gap,
       "a bottom sprocket would leave the usable height");
