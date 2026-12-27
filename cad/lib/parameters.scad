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
mat_thickness = 1;           // ADR-0032: food-contact silicone mat on each tray floor (H-12, S-87)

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
attachment_face = 8.9;       // S-78: the K2 attachment's face off its link's line (h4); kept for the pin-bracket slice
pin_level_band = 1;          // a pin within this of the support error limit counts as at the lug's level
// Transfer supports (ADR-0028), fixed, carrying a tray during a transfer
// once its lugs leave their pins, all in the guarded side strips: at the
// bottom, a runner rail under a runner along the tray bottom edge (nothing
// passes under the bottom place); at the top, a rail under the back lug and
// a lip over a tab along the full-height top of the side wall (nothing
// passes above the top place). The runner (bottom edge) and the tab (top
// edge) belong to a side frame per tray side, a plate held on the lugs in
// one width layer outboard of the guard sheet, with the runner rail and
// the lip (ADR-0031), so only the lugs pass the guard slots. Sliding faces
// (ADR-0033): the back lug on the bare steel top lug rail, its top face
// greased with an NSF H1 grease (H-11); the runner on a UHMW-PE runner rail.
rail_bar = 6;                // ADR-0033: top lug rail (P-03), bright steel square bar 6 mm (H-02, S-84)
rail_thickness = rail_bar;   // lug rail height under the lug
rail_width = rail_bar;       // lug rail width layer (plan view)
rail_support_min = 2.5;      // estimate: least length of a lug's flat underside borne by a pin, its rail or both (review N5); more than the fork play, which may shift the lug along the depth (was 5 mm, counting the lead-in chamfers)
rail_end_chamfer = 0.5;      // estimate: the top lug rail's ends deburred, not bearing
side_frame_thickness = 6.5;  // ADR-0031: side frame (P-05), birch plywood 6.5 mm (S-23)
frame_bracket_thickness = 3; // ADR-0031: frame bracket (P-02), steel angle L 20 x 20 x 3 (H-03)
runner_width = side_frame_thickness + frame_bracket_thickness;  // runner layer (side frame with its brackets, runner rail, lip), plan view
runner_thickness = 6;        // estimate: runner along the tray bottom edge and tab along the side wall top
runner_rail_drop = 2.0;      // estimate: runner rail top below the tray's resting height, more than the pin error, the frame's fit play, the lugs' sag at rest, the tray's roll at rest and the strip's growth, so pins carry at rest (was 1.2, ADR-0034; re-tuned from the hang test)
hold_down_gap = 1.26;        // estimate: play between the tab and the lip, more than the pin error, the frame's fit play and the tab's rise from the tray's roll at rest (was 1.05, ADR-0034; re-tuned from the hang test)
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
top_support_sag = 0.22;      // estimate: sag of the back lug's support path (rail, standoffs, lug) under the rail load (was 0.15; ADR-0034 gives the flat-bar standoff its 0.11 mm)
tab_give = 0.15;             // estimate: give of the tab, the lip and its hangers under the lip load
lug_reach = 80;              // estimate: lug from the tray side wall to the pins, gap included (side-strip-plan-2d.scad derives it for A2 and checks it)
tray_support_min = 50;       // estimate: least length of runner on its rail, or of tab under its lip
tilt_allowance = 5.65;       // estimate: height kept per place for the forward tilt of a top transfer (front drop with the support give and the tray's roll, ADR-0034; was 4.1; re-tuned from the hang test)
lug_lead_in = 4;             // estimate: chamfer on the lugs' leading undersides, to ride onto a pin a little low
// Sliding (estimates, for the handle force K-03): design load per tray
// (Q-04), tray mass, friction of the sliding faces (ADR-0033, R-30): greased
// steel on steel where the back lug slides on the top lug rail; plywood on
// dry UHMW-PE where the runner slides on the runner rail and the tab under
// the lip.
tray_load = 10;              // kg
tray_mass = 3.4;             // kg, estimate: the parts add up to 3.34 (tray-3d.scad): plywood box 0.97 (P-07 to P-10), four lugs 1.28 (P-01), steel top frame 0.52 (P-11 to P-13), side frames 0.21, brackets 0.10, screws 0.18, mat 0.08
slide_friction = 0.15;       // estimate: greased steel on steel, boundary lubrication (lug on the top lug rail)
uhmw_friction = 0.18;        // estimate: plywood on dry UHMW-PE (runner on the runner rail, tab under the lip); the transfers reach the K-03 margin near 0.19 (ADR-0033)
load_cog_front = 50;         // estimate: nearest the load's centre of gravity comes to the tray front (a row of jars against the front wall); the worst case for the top transfer
gravity = 9.81;              // m/s2

// --- Drive, functions F3 and F4 (ADR-0021, ADR-0022, ADR-0030) ---
// A selector lever with a dog clutch chooses the motion (ADR-0021). The
// columns run through a single-start worm on each side (ADR-0022,
// ADR-0039), the transfer loops through their own ratio. The handle drives
// the top shaft of its side through the handle chain; the cross chain links
// the two top shafts, and a dog clutch on each top shaft selects the worm
// or the transfer line (ADR-0039, ADR-0043).
handle_force_max = 20;       // K-03, N
force_margin = 0.85;         // ADR-0030: each motion is sized to at most 85 % of K-03 at the estimated values
crank_radius = 160;          // ADR-0045 (was 150 mm, ADR-0041; 135 mm, ADR-0039; 125 mm, ADR-0030; 80 mm, estimate): handle radius, the longest catalogue crank with a retractable grip (S-102)
handle_speed = 1;            // estimate: handle turns per second at the K-03 force
link_chain_efficiency = 0.97;  // estimate: one 05B link chain stage (handle chain, cross chain; ADR-0039)
spur_mesh_efficiency = 0.98;   // estimate: one spur gear mesh, greased (transfer line, ADR-0043)
shaft_bearing_efficiency = 0.995;  // estimate: the two bearings of one more shaft in a path (transfer line, ADR-0043)
bevel_mesh_efficiency = 0.96;  // estimate: one straight bevel gear mesh, greased (transfer line, ADR-0043)
crossed_mesh_efficiency = 0.85;  // estimate: a 90 deg crossed helical pair, 45 deg both, steel, greased: (1 - mu) / (1 + mu) for mu 0.05 to 0.1 gives 0.82 to 0.90 (transfer line, ADR-0043)
handle_shaft_efficiency = 0.95;  // estimate: the handle shaft's bearings and the selector's dog clutch
handle_efficiency = handle_shaft_efficiency * link_chain_efficiency * link_chain_efficiency;  // estimates: handle-shaft bearings and the selector's dog clutch (0.95), the handle chain, then the cross chain to the far side's worm, which may carry nearly all the load (ADR-0039)
worm_ratio = 16;             // ADR-0041 (was 15, ADR-0030): HPC Europe PWG2.0-16-1 wheel, 16 teeth, single start (S-82)
worm_module = 2;             // S-82
worm_diameter = 25;          // S-82: reference diameter of the PW2.0-1 worm (centre distance 28.5 mm with the 16-tooth wheel, 32 mm)
worm_wheel_ratings = [[15, 11.30], [16, 12.69], [20, 19.29]];  // S-82: PWG2.0-<teeth>-1 wheel torque, N m, at 100 r/min, guide values (the 20-tooth from the reviewer of ADR-0041)
worm_wheel_rating = let (m = [for (w = worm_wheel_ratings) if (w[0] == worm_ratio) w[1]]) len(m) == 1 ? m[0] : 0;  // 0 (fails the rating check) for a wheel not listed
worm_guide_lead = 4.1;       // S-72: a single-start worm at a 4 deg 6 min lead...
worm_guide_efficiency = 0.45; // S-72: ...has a guide efficiency of 0.45 running; the running friction angle follows
worm_friction_start = 0.18;  // estimate: effective flank friction at start under load, steel on bronze, lubricated
chain_friction = 0.03;       // estimate: chain and sprocket-bearing losses of the column loops, as a fraction of the weight they carry
transfer_ratio = 2;          // ADR-0033 (was 1.5, ADR-0030): handle turns per transfer sprocket turn (for example a 10-tooth sprocket driving a 20-tooth one)
transfer_efficiency = handle_shaft_efficiency * pow(link_chain_efficiency, 3) * pow(spur_mesh_efficiency, 4) * pow(bevel_mesh_efficiency, 2) * crossed_mesh_efficiency * pow(shaft_bearing_efficiency, 7);  // ADR-0043 (was 0.590 with longer inner trains, 0.722 for the first draft of the line, 0.76 for the sketch of drive-layout.md, 0.85 before): side B's path to its bottom loop, the worst (transfer-line-2d.scad checks it): the handle shaft's bearings and dog clutch; the handle and cross chains and the loop's own run round its sprockets (3 chain stages); the back spur pair and the 3 meshes of the bottom inner train (4 spur meshes); two miter pairs; the crossed helical pair; 7 more shafts on ball bearings (the stub, the drop, bottom and bottom drive shafts, two inner idlers, the end axle); estimates
lever_action_time = 1.2;     // estimate: one move of the selector lever, s
k01_target = 70;             // K-01 (ADR-0030; was about 60 s, D-13), s
lug_height = 65;            // option A reference only (plan view): one lug per side
lug_thickness = 8;           // ADR-0031: lug height, the thickness of the angle H-01 (S-83)
part_clearance = 5;         // estimate: running clearance between drive parts
guard_thickness = 2;        // estimate: sheet guard

// --- Parts and materials (ADR-0031) ---
steel_yield = 235;           // S235 (EN 10025-2, EN 10277), least yield strength, N/mm2; the grade named for H-01, H-02 and H-03
steel_modulus = 210000;      // EN 1993-1-1, 3.2.6, N/mm2
plywood_bearing = 5;         // estimate: allowed bearing stress on a birch plywood face or edge, N/mm2
plywood_bending_allowed = 12;  // estimate: allowed bending stress in 9 mm birch plywood across its face grain, a quarter of a characteristic strength of about 50 N/mm2 (k_mod 0.6, gamma_M 1.2, and half again for the weaker direction), N/mm2
floor_sag_max = 2;           // estimate: largest sag of a tray floor under the design load with creep, so the mat lies flat and jars stand, mm
load_factor = 1.5;           // estimate: shocks when a lug lands on its pin or a tray is loaded roughly
yield_safety = 1.5;          // estimate: margin on the yield strength after the load factor
// The back lug's support sag of ADR-0028 (top_support_sag), shared out:
sag_share_lug = 0.03;        // estimate: the lug, its root in the tray wall included (was 0.05; the rail and frame loads together give 0.023 mm, review N2)
sag_share_rail = 0.08;       // estimate: the top lug rail between its standoffs
sag_share_standoffs = top_support_sag - sag_share_lug - sag_share_rail;  // the standoffs from the shaft plate get the rest (next slice)
tab_give_share_frame = 0.08; // estimate: the frame's fit play and both lugs' give, as a lever; the lip and its hangers get the rest of tab_give
laser_bed = [610, 305];      // framing, reference fablab table (S-20): laser working area
saw_kerf = 2;                // estimate: hand or band saw kerf when cutting stock to length
plywood_density = 680;       // birch plywood, kg/m3 (S-23)
plywood_modulus_across = 900;  // estimate: birch plywood pressed across its plies, a tenth of the in-plane modulus, N/mm2
// Screws (K-08: at most 3 sizes in the unit): M4 and M8 countersunk
// machine screws (ISO 10642, hex key) and 3.5 mm wood screws (screwdriver)
// into the carcass and the trays' plywood edges (ADR-0036; was 4 mm). Later
// slices keep to these three.
screw_small = 4;             // M4, ISO 10642
screw_large = 8;             // M8, ISO 10642
screw_large_head = 17.92;    // ISO 10642, M8: largest head diameter dk (S-94)
screw_small_head = 8.96;     // ISO 10642, M4: largest head diameter dk (S-94)
screw_countersink_over = 0.3;  // estimate: a 90 degree countersink cut this much over the head's largest diameter, so the head sits a little below the face
countersink_web_min = 2;     // estimate: least material left between two countersinks, or between a countersink and an edge across the grain of plywood
wood_screw = 3.5;            // ADR-0036 (was 4): countersunk wood screw, carcass fixings and the tray box; 3.5 mm leaves 2.75 mm of a 9 mm plywood edge each side
screw_small_hole = 4.5;      // ISO 273 medium series, clearance hole for M4
screw_large_hole = 9;        // ISO 273 medium series, clearance hole for M8
tap_drill_small = 3.3;       // ISO 2306, tap drill for M4
tap_drill_large = 6.8;       // ISO 2306, tap drill for M8
thread_engagement_min = 0.8; // estimate: least thread engaged in steel, in screw diameters
// Lug (P-01): a slice of unequal steel angle (H-01, S-83), lug_length
// long. Its long leg is the lug: it passes through a slot in the tray side
// wall and reaches the pins; its short leg hangs down inside the tray,
// against the wall, held by two countersunk screws from outside the wall,
// tapped into the leg (H-05). Hanging down keeps it under the sloping edge
// of the side wall at the front lug.
lug_angle_long = 100;        // H-01: L 100 x 50 x 8
lug_angle_short = 50;
lug_angle_thickness = lug_thickness;  // H-01
lug_screw = screw_large;     // H-05: M8 countersunk screws (ISO 10642), the head bearing in the tray wall
lug_screw_length = 16;       // H-05: through the tray wall into the short leg, the tip not past the leg
lug_screw_near = 12;         // estimate: near screw centre below the lug's underside, its countersink clear of the slot
lug_screw_far = 28;          // estimate: far screw centre below the lug's underside
lug_screw_stagger = 7.5;     // estimate: each screw this far from the lug's middle along its length, the near one forwards, the far one backwards, so that their countersinks in the tray wall keep a web between them
lug_screw_offsets = [[-lug_screw_stagger, lug_screw_near], [lug_screw_stagger, lug_screw_far]];   // along the lug from its middle, and below its underside
lug_bearing_band = 10;       // estimate: band at the lower end of the short leg bearing on the wall
lug_slot_play = 0.5;         // estimate: play around the lug in the tray wall slot, each side
lug_slot_chamfer = 5;        // estimate: 45 degree chamfer on the slot's lower inner edge, clearing the angle's root fillet
lug_root_fillet = 8;         // EN 10056-1, L 100 x 50 x 8: root radius (to confirm against S-83)
lug_toe_fillet = 4;          // EN 10056-1, L 100 x 50 x 8: toe radius
wall_above_slot_min = 6;     // estimate: least plywood left above a lug slot, so the wall does not break out
groove_fit_play = 0.1;       // estimate: the groove's width over the frame's real thickness, each side (R-12, SC-27)
// Side frame (P-05) and frame bracket (P-02): each lug passes through a
// window of the side frame. The window's top edge sits in a groove sawn
// and filed across the lug's top face, which locates the frame across the
// width; the bracket's short leg, pushed in under the lug, fills the
// window below it, and its other leg is screwed to the frame's outer face
// (two M4 countersunk screws from the guard side, tapped into the leg, H-06).
lug_groove_depth = 2;        // ADR-0031: groove across the lug's top face
frame_window_play = 1;       // ADR-0031: the window passes the lug with this play while the frame slides on
frame_window_side = 1;       // estimate: play of the window along the lug length, each end, for hand-sawn lugs and slot play (R-12)
frame_fit_play = 0.05;       // estimate: vertical play left in the window once the bracket's leg is filed to a push fit
frame_bracket_leg = 20;      // H-03: L 20 x 20 x 3
frame_bracket_length = 30;   // ADR-0031: along the depth, within the lug length
frame_screw = screw_small;   // H-06: M4 x 10 countersunk screws (ISO 10642)
frame_screw_spacing = 16;    // estimate: the two screws along the bracket
frame_screw_length = 10;     // H-06
frame_screw_sink = 0.5;      // estimate: the head sits this far under the frame's face
frame_bracket_root_fillet = 3.5;  // EN 10056-1, L 20 x 20 x 3: root radius
frame_window_chamfer = 4;    // estimate: filed on the window's lower outer edge, at least the bracket's root radius, so the fillet touches nothing
frame_screw_drop = frame_bracket_thickness + (frame_bracket_leg - frame_bracket_thickness) / 2 + 1;  // frame screws below the lug's underside: the middle of the leg's free part, 1 mm lower to clear the root fillet
lug_slot_relief = 0.6;       // estimate: depth of a pocket routed on the wall's inner face under each slot, where the angle's root fillet stands proud of the short leg
wall_strip_width = 100;      // estimate: width of tray wall that bends with a lug's root couple, for the roll estimates (top-transfer-stiffness.md)
// Runner rail (P-04): a strip of 8 mm UHMW-PE sheet on edge (ADR-0033),
// its top edge the sliding face, standing in a stopped groove routed in a
// runner rail base (P-06), a strip of 12 mm birch plywood lying on the
// carcass bottom and screwed to it through the groove's floor (H-08), the
// kitchen cabinet itself left uncut. The strip takes no screw: it is free
// to grow along its groove and lifts out to be replaced (K-07).
runner_rail_board = 8;       // ADR-0033: UHMW-PE sheet 8 mm (S-88)
uhmw_bearing = 4;            // estimate: allowed bearing stress on UHMW-PE under a load held for a transfer, N/mm2 (S-88)
runner_base_thickness = 12;  // P-06: birch plywood of AS-04 (S-23)
runner_base_wall_min = 2.5;  // estimate: least plywood beside the groove
runner_overhang_max = 1;     // estimate: the side frame's runner edge may overhang the strip by this, on the guard side
runner_base_screws = 3;      // H-08 in the groove's floor, under the strip
wood_screw_length = 20;      // H-08: 3.5 x 20, through the base's floor into the carcass bottom (ADR-0036)
box_screw_length = 30;       // H-15: 3.5 x 30, the tray box's joints and the top frame's bars into the walls' top edges (ADR-0036), for a bite of 6 diameters
runner_rail_groove = 5;      // estimate: depth of the groove in the base
runner_groove_play = 0.1;    // estimate: the groove routed to the sheet's measured thickness plus this, each side (R-12)
runner_groove_end_play = 2;  // estimate: room at each end of the stopped groove for the strip's growth
uhmw_expansion = 0.0002;     // estimate: linear expansion of UHMW-PE, 1/K (S-88)
temperature_swing = 10;      // estimate: kitchen temperature away from the assembly temperature, K
top_rail_screw_inset = 10;   // estimate: the top lug rail's screws, from below, from the ends of its standoffs
plywood_modulus = 9000;      // estimate: birch plywood, in-plane, N/mm2
plywood_shear_modulus = 520; // estimate: birch plywood, in-plane (panel) shear, N/mm2; EN 12369-2 as quoted by S-95; the grillage also runs at 620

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
shaft_plate = 6;            // ADR-0042 (was an estimate): EN AW-5083 sheet on the carcass side, carrying the column line
// ADR-0039: the link chain that drives a coupler runs beside it, on its
// carcass side (the lugs sweep the pins' layer on the tray side), in a
// shallow track routed into the shaft plate.
link_chain_pitch = 8;       // ISO 606 05B-1 (S-97): the drive's link chains
link_chain_width = 8.6;     // S-97: 05B-1, width over the riveted pins; the link chains are closed by riveting, a connecting link being wider
link_chain_half_height = 3.6;  // S-97: 05B-1 inner plate height 7.1 mm, halved and rounded up
link_chain_breaking = 4400;  // ISO 606 05B-1 minimum tensile strength, N (S-97)
link_chain_safety = 4;      // estimate: static safety factor wanted on a hand-driven link chain
coupler_width = 7.2;        // estimate: 08B sprocket tooth width, a coupler (ADR-0039)
chain_pin_length = 17.0;    // S-74 (as in drive_widths): 08B-1 width over the pins; the connecting links' clips face the carcass side (ADR-0039), so the rollers run this half-width from the layer's tray edge
hub_gap = 1;                // estimate: spacer between two sprockets or gears fixed on one hub, and between a link chain and the floor of its track (ADR-0039)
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
item_height = tray_height - tray_wall - carrier_allowance - mat_thickness;  // items stand on the mat (ADR-0032)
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
       b = tray_depth - v * uhmw_friction * (tray_height - hp))
  (tray_weight * a - mg) / (b - a);
function top_rail_force(load_x, v) = top_lip_force(load_x, v) + tray_weight;
// The worst case puts the load at the front and moves the tray backwards
// (the reverse cycle); both directions are reported.
rail_force_max = max(top_rail_force(load_cog_front, 1), top_rail_force(load_cog_front, -1));
lip_force_max = max(top_lip_force(load_cog_front, 1), top_lip_force(load_cog_front, -1));
// Both transfers run at once (ADR-0020): sliding force on the forks.
bottom_slide_force = uhmw_friction * tray_weight;
top_slide_force = slide_friction * rail_force_max + uhmw_friction * lip_force_max;
// A tray resting on its pins (or stepping): each side carries half the
// tray, shared between the front and the back lug by the centre of
// gravity; the worst puts the load against the front or the back wall.
function tray_cog_x(load_x) = (tray_load * load_x + tray_mass * tray_depth / 2) / (tray_load + tray_mass);
function lug_share(load_x, k) = let (c = tray_cog_x(load_x), f = (lugs[1][0] - c) / (lugs[1][0] - lugs[0][0])) k == 0 ? f : 1 - f;
lug_rest_load = tray_weight / 2 * max(lug_share(load_cog_front, 0), lug_share(tray_depth - load_cog_front, 1));
// One tray side at the worst top transfer, as one load case (review N2):
// the back lug's rail pushes it up; the lip pushes the tab down at the
// tray's back end, and the side frame hands that to the lugs as a lever
// about the back groove, down on the back lug, up on the front one (whose
// pin has left it). Forces per side, N.
lug_span = lugs[1][0] - lugs[0][0];
lug_u_rail = tray_wall + a2_centre("rail");          // across the width, from the tray wall's inner face
lug_u_pin = tray_wall + a2_centre("pins");
lug_u_groove = tray_wall + a2_start("runner") + side_frame_thickness / 2 + groove_fit_play;
transfer_rail_side = rail_force_max / 2;
transfer_lip_side = (rail_force_max - tray_weight) / 2;
transfer_tab_lever = tray_depth - lugs[1][0];        // tab's back end behind the back groove
groove_down_back = transfer_lip_side * (lug_span + transfer_tab_lever) / lug_span;
groove_up_front = transfer_lip_side * transfer_tab_lever / lug_span;
// A lug as a steel cantilever from the tray wall's inner face (EI of its
// section), its short leg held by the near screw and the bearing band:
// under a root moment m the corner turns by m (a + l / 3) / EI_leg, a the
// near screw's depth below the corner, l the lever from it to the band
// (review N1). Loads are [force up, distance from the wall's inner face].
lug_band = lug_bearing_band - lug_toe_fillet;                       // band left by the toe radius
lug_band_centre = lug_angle_short - lug_angle_thickness - lug_toe_fillet - lug_band / 2;
lug_leg_lever = lug_band_centre - lug_screw_near;
lug_ei = steel_modulus * lug_length * pow(lug_angle_thickness, 3) / 12;  // the long leg; the short leg has the same section
function lug_root_moment(loads) = sum_widths([for (l = loads) l[0] * l[1]]);
function lug_bend(loads, u) = sum_widths([for (l = loads) let (a = l[1]) l[0] * (a <= u ? a * a * (3 * u - a) : u * u * (3 * a - u)) / 6]) / lug_ei;
function lug_turn(loads) = lug_root_moment(loads) * (lug_screw_near + lug_leg_lever / 3) / lug_ei;
function lug_root_give(loads) = abs(lug_root_moment(loads)) / lug_leg_lever / (lug_length * lug_band) / plywood_modulus_across * tray_wall / lug_leg_lever;
// Deflection at u, up positive, of the steel alone, and the root's give in the plywood (as a turn).
function lug_steel_deflection(loads, u) = lug_bend(loads, u) + lug_turn(loads) * u;
lug_rest_sag = let (l = [[lug_rest_load, lug_u_pin]]) lug_steel_deflection(l, lug_u_pin) + lug_root_give(l) * lug_u_pin;  // a lug on its pin, tray at rest
// Tray roll (ADR-0034, docs/02-design/top-transfer-stiffness.md). The tray
// is a box of 9 mm plywood screwed without glue. A lug's root moment turns
// the lug about the tray's depth axis: the side wall bends out of its plane
// and the floor bends across the tray, the contents' own sag adding to it.
// A plane frame of the tray's section gives the bare box about 0.35e6
// N mm/rad; the grillage of the whole box (ADR-0037, study section 9), which
// adds the back wall and the screwed joints' slip, gives about 0.67e6 to
// 0.75e6 bare and 1.46e6 to 1.61e6 with the steel top frame (S5, ADR-0034),
// whose side bars run only over the walls' full-height part, and whose
// corners must be rigid (ADR-0037). One design
// stiffness per lug root stands for the tray with its top frame; the plays
// are set for it, then re-tuned from the hang test of the study. Under the rest loads, held for months, plywood creeps
// and the turn grows by plywood_creep.
tray_roll_stiffness = 0.7e6;  // estimate: N mm per rad at a lug root, the tray with its top frame (ADR-0034); the grillage gives 1.46e6 to 1.61e6 with the frame, 0.67e6 to 0.75e6 bare (top-transfer-stiffness.md section 9)
plywood_creep = 0.8;          // EN 1995-1-1, table 3.2: kdef of plywood in service class 1 (S-90)
top_frame_bar = [20, 4];     // estimate: the trays' top frame, steel flat bar 20 x 4 laid on the side and back walls' top edges, the walls cut lower by its thickness (S5, ADR-0034)
roll_lever = lug_u_pin - lug_u_groove;  // the side frame's groove, inboard of the pin
// Estimates for the bare box, N mm per rad: the side wall as a strip
// standing on the floor from the lug's height, the floor bending across the
// tray under both lugs of a side, and the turn of the floor's edge under the
// design load spread across it (rad), which adds to the lugs' (review S2).
roll_inner_width = inner_width - 2 * (strip_framing + gap) - 2 * tray_wall;
roll_floor_ei = plywood_modulus * tray_depth * pow(tray_wall, 3) / 12;
roll_wall_estimates = [for (lg = lugs) plywood_modulus * wall_strip_width * pow(tray_wall, 3) / 12 / (lg[1] - tray_wall)];
roll_floor_estimate = 2 * roll_floor_ei / roll_inner_width;
roll_contents_turn = tray_load * gravity * pow(roll_inner_width, 2) / (24 * roll_floor_ei);
// At rest, held: the turn of each lug [front, back], rad, the load against a wall at load_x.
function roll_rest_turns(load_x, held = true) = [for (k = [0, 1]) tray_weight / 2 * lug_share(load_x, k) * lug_u_pin / tray_roll_stiffness * (held ? 1 + plywood_creep : 1)];
// The side frame on its grooves comes down by roll_lever times each lug's
// turn; at depth x from the tray front (a negative value rises):
function roll_frame_drop(t, x) = let (d0 = roll_lever * t[0], d1 = roll_lever * t[1]) d0 + (d1 - d0) * (x - lugs[0][0]) / lug_span;
// At the top transfer: the creep left by the rest (load at the front) and
// the transfer's own root moments (up, rad). The back lug turns about its
// rail contact, so its groove comes down; the side frame, held at the lip
// at its back end, hands that to the front groove as a lever; each root
// sits lower than its groove or rail contact by the turn times the distance.
roll_transfer_moments = [groove_up_front * lug_u_groove, lug_root_moment([[transfer_rail_side, lug_u_rail], [-groove_down_back, lug_u_groove]])];
roll_transfer_turns = let (r = roll_rest_turns(load_cog_front, false)) [for (k = [0, 1]) (roll_transfer_moments[k] + plywood_creep * r[k] * tray_roll_stiffness) / tray_roll_stiffness];
roll_back_groove = (lug_u_rail - lug_u_groove) * roll_transfer_turns[1];
roll_front_groove = roll_back_groove * (lug_span + transfer_tab_lever) / transfer_tab_lever;
roll_root_drops = [roll_front_groove + lug_u_groove * roll_transfer_turns[0], lug_u_rail * roll_transfer_turns[1]];
roll_front_drop = roll_root_drops[0] + (roll_root_drops[0] - roll_root_drops[1]) * lugs[0][0] / lug_span;  // the tray front comes down
roll_front_lug_rise = roll_lever * roll_transfer_turns[0] - roll_front_groove;  // the front lug's end rises
// The least of that rise, early in the tray's life before any creep: the
// lead-in check counts it, since the plays are set for the stiffness the
// hang test measures (ADR-0034).
roll_front_lug_rise_early = (roll_lever * roll_transfer_moments[0] - (lug_u_rail - lug_u_groove) * roll_transfer_moments[1] * (lug_span + transfer_tab_lever) / transfer_tab_lever) / tray_roll_stiffness;
// The load alone (the hang test zeroes its gauges with the empty tray hanging), at rest, rad.
function roll_load_turns(load_x) = [for (k = [0, 1]) let (f = (lugs[1][0] - load_x) / lug_span) tray_load * gravity / 2 * (k == 0 ? f : 1 - f) * lug_u_pin / tray_roll_stiffness];
// --- Tray box (P-07 to P-10) and top frame (P-11 to P-13), ADR-0036, ADR-0037 ---
// The box: a floor between four walls of 9 mm birch plywood (T-19), cut on
// the CNC router, butt-jointed and held without glue (K-09) by wood screws
// (H-08) through a wall's face into the next part's edge. The side walls run
// the whole depth; the front and back walls and the floor sit between them,
// the floor's underside flush with the walls'. The top frame (ADR-0034):
// steel flat bar (H-13) on the side and back walls' top edges, the walls
// cut lower by its thickness. At each back corner a plate (P-13) of flat
// bar 40 x 4 (H-14) lies under both bars, in a notch of the walls' tops,
// and takes the corner's moment through preloaded M4 screws (H-09) tapped
// into it. The grillage of the stiffness study (scripts/tray-roll-grillage.py,
// top-transfer-stiffness.md section 9) gives the loads below.
tray_outer_width = inner_width - 2 * (strip_framing + gap);
router_bit = 6.35;            // framing, reference fablab table (S-20): the inventory's 1/4 in end mill; inside corners of a slot get dog-bones
router_sheet = [2400, 1200];  // framing: nesting area kept within the reference router (S-20), on a 2440 x 1220 sheet (S-23)
router_nest_use = 0.6;        // estimate: share of a sheet that nesting fills with parts
router_dog_overcut = router_bit / 2 * (1 - 1 / sqrt(2));   // a dog-bone in an inside corner reaches past both edges by this
box_screw_pitch_max = 65;     // estimate: the box screws' largest pitch along a joint; the grillage spreads them at this pitch
wood_screw_slip = [1000, 2300];  // estimate: slip modulus of one 3.5 mm screw from a plywood face into a plywood edge, low and high, N/mm; EN 1995-1-1, table 7.1, gives rho_m^1.5 d^0.8 / 30 = 1610 for timber (S-91)
wood_screw_head = 7;          // DIN 7997, 3.5 mm: head diameter
wood_screw_pilot = 2;         // estimate: pilot hole for a 3.5 mm screw in a birch plywood edge
wood_screw_hole = 4;          // estimate: clearance hole in the face part, countersunk
wood_screw_bite_min = 6;      // EN 1995-1-1, 8.3.1.2 and 8.7.1: least threaded penetration of a screw under 6 mm, in diameters (S-91); the code gives no rule for plywood edges
wood_screw_lateral = 250;     // estimate: allowed load across a 3.5 mm screw from a 9 mm plywood face into an edge, N
wood_screw_axial = 250;       // estimate: allowed withdrawal of a 3.5 mm screw 21 mm into a birch plywood edge, N; EN 1995-1-1, 8.7.2, gives about 2.6 kN into the face of solid timber of 630 kg/m3 (S-91); a third of it for a plywood edge, with k_mod 0.6 and gamma_M 1.2, gives about 430 N
box_joint_axial = 45;         // estimate: the largest pull along one box screw, at rest with the load against the front (grillage, screws slipping at 1000 to 2300 N/mm: 31 to 44 N), N
box_joint_lateral = 37;       // estimate: the largest load across one box screw, the same cases (grillage: 22 to 37 N), N
frame_wall_screw_load = 31;   // estimate: the largest load on one screw holding a frame bar to a wall's top edge (grillage: 30 to 31 N), N
top_frame_wall_screws = 2;    // per side bar, into the side wall's top edge between the bar's front end and the corner plate
top_frame_back_screws = 3;    // the back bar, into the back wall's top edge between the corner plates
top_frame_back_screw_pitch = 75;  // estimate: the back bar's screws, from the tray's middle
top_frame_plate_bar = [40, 4];  // H-14: steel flat bar 40 x 4 for the corner plates (P-13)
top_frame_plate = [40, 60];   // estimate: corner plate (P-13), along the depth and across the width, cut from H-14
top_frame_plate_play = 1;     // estimate: the walls' notches longer than the plate, for the bar's width tolerance and a hand-sawn length
top_frame_plate_screw_spacing = 28;  // estimate: the two screws of each bar on the plate
top_frame_corner_moment = 4100;  // estimate: in-plane moment at each back corner, at rest with the load against the front, the worst case of the grillage (4095 N mm), N mm
top_frame_corner_force = 45;  // estimate: force across the side bar at the corner, the same case (grillage: 42 to 43 N), N
clamp_torque_m4 = 2000;       // estimate: an M4 screw tightened firmly by hand with the 2.5 mm hex key's long arm (about 30 N at 70 mm), N mm
clamp_thread_friction = 0.14; // estimate: VDI 2230, lightly oiled steel thread (S-93)
clamp_head_friction = 0.14;   // estimate: VDI 2230, the countersunk head in its seat (S-93)
// VDI 2230: the preload from the torque, F = T / (0.16 P + 0.58 d2 mu_G + mu_K r_K / sin 45), the
// countersunk head's friction at the mean radius of its cone, raised by 1 / sin 45 (S-93).
clamp_preload_m4 = clamp_torque_m4 / (0.16 * 0.7 + 0.58 * 3.545 * clamp_thread_friction + clamp_head_friction * (screw_small_head + screw_small_hole) / 4 / sin(45));
clamp_friction = 0.2;         // EN 1090-2, table 18, class D: surfaces as rolled, degreased (S-92)
silicone_density = 1200;      // estimate: the mat's silicone, kg/m3
screw_mass_head = 1;          // estimate: a screw weighs as a steel rod of its diameter, its length plus this many diameters long (the head)
steel_density = 7850;         // kg/m3
// --- Drive layout (studies docs/02-design/drive-layout.md and column-line.md; ADR-0039, ADR-0040) ---
// No shaft can cross the cabinet's width: the closing gaps of D-10 fill the
// bands above, below and in front of the trays, and the back gap leaves
// too little depth for a sprocket. So each side has its own worm, its
// shaft along the depth in the top band of the strip, and a chain behind
// the back trays, on sprockets on the worm shafts, links the two sides
// (ADR-0039). Couplers, 08B plate wheels set between facing strands of two
// loops that move opposite ways, tie the four column loops of a side, with
// a backing guide behind each strand at the mesh; a link chain brings the
// wheel's torque to the middle coupler C3, so the two columns' weights
// meet in the couplers, ahead of the self-locking worm (ADR-0040).
link_sprocket_teeth = 9;       // ISO 606 05B, the smallest the project allows (9 teeth, as for the loops): the link chain's sprocket on the wheel's shaft
coupler_link_teeth = 25;       // ADR-0040: the link chain's 05B sprocket on C3, so the wheel turns about once a step (36 / 13 x 9 = 24.9 teeth) and its torque stays within its rating
coupler_teeth = [13, 36, 13];  // ADR-0040: 08B plate wheels for couplers C1 (front column), C3 (between the columns) and C2 (back column), in depth order, chosen to match the strand gaps; C3's 36 teeth (a usual size, S-98) leave a gap its guides close, 37 would push the strands out
coupler_y = [649.95, 472.15, 649.95];  // ADR-0040: coupler centres on the straight strands, each set at the height nearest 650 or 470 (estimates) where it meets the rollers of both strands (drive-layout-2d prints them)
driven_coupler = 1;            // ADR-0040: the link chain drives C3, which meshes one loop of each column
loop_meshes = [[3, 1], [1, 3]];  // ADR-0040: chain meshes from the driven coupler to each loop, [front column, back column] x [lug 0 loop, lug 1 loop]: from C3, the far loop (lug 0 front, lug 1 back) through C1 or C2, the near one directly; [[1, 1], [3, 5]] with C1 driven
coupler_push_max = 1;          // estimate: how far a coupler may push each strand out of its line
coupler_press_max = 1.2;       // estimate: how far a coupler's backing guides may press each strand in, onto its teeth, where the strand gap is wider than its pitch diameter: set by the guide's place, not the teeth, so allowed a little more than a push
coupler_phase_max = 0.2;       // estimate: height misfit between the two strands' rollers that a coupler may take up in its tooth gaps
mesh_half = chain_pitch;       // estimate: straight strand needed above and below a coupler's centre
sprocket_tip = 0.3 * chain_pitch;  // estimate: an 08B tooth tip beyond the pitch circle
chain_inner_width = 7.75;      // ISO 606 08B-1 least width between the inner plates, b1 (estimate until read on S-74); the attachments stand outside it
roller_radius = 8.51 / 2;      // ISO 606 08B-1 roller diameter 8.51 mm (estimate until read on S-74)
backing_width = 6;             // ADR-0040: backing guide, a strip between the inner plates on which the rollers roll: bright mild steel flat bar drilled in the fablab, a bought hardened wear strip if the mock-up shows wear (estimate)
backing_depth = 30;            // ADR-0042 (was 10, estimate): the guide's lip, a 30 x 6 mm flat bar, from the rollers into the loop, past the plates' edges to its pad
backing_length = 3 * chain_pitch;  // estimate: guide length along the strand, centred on the mesh
mesh_separation = 0.5;         // estimate: a tooth pushing a straight strand pushes it away by this fraction of the drive force (ISO 606 seating angles give a pressure angle of about 10 to 20 deg for 13 teeth at the tangent, up to about 34 deg as the tooth turns away)
backing_friction = 0.07;       // estimate: effective friction of rollers rolling on the guide (bushing friction 0.1 lubricated, times the bushing to roller radius ratio, about 0.7); 0.15 if the rollers slide
coupler_mesh_efficiency = 0.98;  // estimate: one coupler mesh (one strand), as a sprocket
coupler_link_gap = 2.1;        // estimate: spacer between a coupler and its link sprocket, which puts the link chain clear of the worm over the wheel
drive_side_clearance = 1;      // estimate: least gap in the side view between two drive parts that overlap across the width
standoff_tab_min = 20;         // estimate: least width of each root tab of the top lug rail's flat-bar standoff, either side of the link chain (ADR-0040)
worm_tip_diameter = worm_diameter + 2 * worm_module;   // S-82: PW2.0-1
wheel_tip_diameter = worm_ratio * worm_module + 2 * worm_module;  // S-82: PWG2.0-16-1, pitch 32 mm
worm_centre_distance = (worm_diameter + worm_ratio * worm_module) / 2;
worm_wheel_width = 10;         // estimate: wheel face width (to take from the set chosen)
worm_length = 40;              // estimate: worm length along its shaft
drive_shaft_radius = 5;        // estimate: 10 mm shafts in the drive (worm shafts)
cross_chain_x = 549;           // estimate: plane of the chain across the width, behind the back trays

// Column step: the worst imbalance, one column with its trays at the
// design load and the other empty (SC-05, R-24); tray weights cancel.
column_imbalance = (places_per_column - 1) * tray_load * gravity;
column_carried = tray_count * tray_weight;   // every tray loaded, for the chain losses
column_rising = (places_per_column - 1) * tray_weight;           // the loaded column, rising
column_falling = (places_per_column - 1) * tray_mass * gravity;  // the other column, its trays empty, falling
// The wheel's torque in the worst column step (ADR-0040): each column hangs
// on its two loops, shared by the trays' centre of gravity (lug_share), the
// worst putting the loads against the wall nearest the far loop; the rising
// column takes its weight through the couplers, the falling one gives its
// weight back through them, every chain mesh losing to its backing guide,
// so the two weights meet ahead of the worm; the link chain's loss on top,
// its sprockets setting the lever. Each loop also takes a quarter of the
// chain losses. Every tray's weight is put on one side (a lopsided load):
// conservative for one wheel, the same for the handle.
assert(driven_coupler == 1 ? loop_meshes == [[3, 1], [1, 3]] : driven_coupler == 0 ? loop_meshes == [[1, 1], [3, 5]] : false,
       "loop_meshes does not follow driven_coupler (C3: [[3, 1], [1, 3]]; C1: [[1, 1], [3, 5]])");
coupler_mesh = coupler_mesh_efficiency * (1 - backing_friction * mesh_separation);
loop_friction = chain_friction * column_carried / 4;
driven_coupler_radius = chain_pitch / (2 * sin(180 / coupler_teeth[driven_coupler]));
wheel_lever = driven_coupler_radius * link_sprocket_teeth / coupler_link_teeth;   // chain force on the driven coupler to torque on the wheel (the 05B stage's average lever)
wheel_turns_per_step = links_per_pitch / coupler_teeth[driven_coupler] * coupler_link_teeth / link_sprocket_teeth;
empty_share = [for (k = [0, 1]) let (f = (lugs[1][0] - tray_depth / 2) / (lugs[1][0] - lugs[0][0])) k == 0 ? f : 1 - f];
loaded_share = [[for (k = [0, 1]) lug_share(load_cog_front, k)], [for (k = [0, 1]) lug_share(tray_depth - load_cog_front, k)]];  // front column: loads at the front wall; back column: at the back wall
function column_need(c) = sum_widths([for (k = [0, 1]) (column_rising * loaded_share[c][k] + loop_friction) / pow(coupler_mesh, loop_meshes[c][k])]);
function column_give(c) = sum_widths([for (k = [0, 1]) (column_falling * empty_share[k] - loop_friction) * pow(coupler_mesh, loop_meshes[c][k])]);
column_wheel_torque = wheel_lever / link_chain_efficiency * max(column_need(0) - column_give(1), column_need(1) - column_give(0));
column_drive_efficiency = (column_imbalance + chain_friction * column_carried) * wheel_lever / column_wheel_torque;  // the line's equivalent efficiency against the plain imbalance and chain losses (ADR-0030's form), the lug shares included

assert(gap >= 25, "K-05: the closing gap must be at least 25 mm");
assert(rail_support_min > fork_play, "a lug borne over less than the fork play could slip off its support");
assert(sag_share_standoffs > 0, "the lug and rail shares take the whole support sag of ADR-0028");
assert(tab_give_share_frame < tab_give, "the frame's share takes the whole tab give of ADR-0028");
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

// --- Shaft plate and the column line's mountings (ADR-0042) ---
// One plate per side against the carcass side, carrying the column
// loops' idlers, the couplers and the backing guides; the worm, the
// wheel's axle, the transfer shafts and the top lug rail's standoffs are
// left to their own slices, on zones the model keeps free.
aluminium_yield = 240;       // EN AW-6082-T6 sheet (ADR-0042): EN 485-2 gives a least 0.2 % proof strength of about 260 N/mm2 up to 6 mm (S-99, not opened); 240 kept until it is read
aluminium_density = 2.70e-6; // EN AW-6082, kg/mm3
plate_margin = 2;            // estimate: the plate's outline inside the usable depth and height, each edge
loop_relief = 1;             // estimate: depth routed under the column loops' paths (so the connecting links' clips, 20.9 mm over them, S-74, clear the plate) and under the block stubs' ends
loop_relief_half = chain_half_width + 1;  // estimate: half-width of that relief across the chain's path, in the side view
pad_pocket = 0.6;            // estimate: a guide's pad stands this deep in a routed pocket that locates it
// Idler and C1/C2 stubs: a low-head cap screw through a sleeve in the
// bearing's bore. Its head stays out of the pins' layer, which the lugs
// sweep within 6 mm of C1's and C2's axes (ADR-0042).
stub_screw = 8;              // DIN 7984 M8 low-head socket cap screw, class 8.8 (H-17 for the blocks, H-24 for the top idlers); K-08 allows no fourth screw size
stub_screw_head = [13, 5];   // DIN 7984 M8: head diameter, height (S-99)
stub_screw_core = 6.466;     // M8: minor diameter d3, ISO 724
stub_screw_yield = 640;      // ISO 898-1 class 8.8, least lower yield strength, N/mm2
stub_screw_lengths = [10, 12, 16, 20, 25, 30];  // DIN 7984 M8: catalogue lengths (S-99)
stub_sleeve = [10, 8.1];     // steel sleeve in the bearing's bore, round the screw: outside and inside diameters (H-29)
stub_bearing = [10, 26, 8];  // 6000-2RS, in every idler and coupler (ADR-0042, was 608 in ADR-0040): bore, outside diameter, width (H-18)
stub_bearing_static = 1960;  // 6000: basic static load rating C0, N (S-99)
stub_abutment = 14;          // estimate: the 6000's inner-ring abutment diameter: a head or a shim bears on the inner ring alone, clear of the seals (S-99)
stub_offset_max = 1;         // estimate: a bearing's centre off its sprocket's tooth plane, taken by the sprocket's bore (drive slice)
shim = [10, 14];             // DIN 988 shim rings 10 x 14 (H-22): between an inner ring and its seat, within the abutment
shim_sizes = [1, 0.5, 0.3, 0.2, 0.1];  // DIN 988: thicknesses taken to make up a stack, mm
// C3's stub: an ISO 7379 shoulder screw held in the plate and in a bridge.
c3_shoulder = 10;            // ISO 7379 shoulder 10 mm, thread M8, class 12.9 (H-21)
c3_head = [16, 7];           // ISO 7379, d1 = 10: head diameter, height (S-99)
c3_thread_length = 13;       // ISO 7379, d1 = 10: the thread's length beyond the shoulder (S-99), sawn to what the plate takes
c3_thread_gap = 1;           // the sawn thread ends this short of the plate's back face
c3_yield = 1100;             // ISO 898-1 class 12.9, least lower yield strength, N/mm2 (S-99)
c3_shoulder_lengths = [10, 12, 16, 20, 25, 30, 40, 50];  // ISO 7379, d1 = 10: catalogue shoulder lengths (S-99)
c3_bearings = 2;             // C3's hub turns on two 6000-2RS side by side: it carries the link chain's pull
c3_core_margin = 2;          // the track leaves a full-thickness core round C3's stub, inside the link chain's plates by this much
// The blocks and their clamp screws.
clamp_thread = 8;            // the blocks' clamp screws and the bridge's screws, M8
clamp_head = [13, 8];        // ISO 4762 M8: head diameter, height
clamp_screw_length = 12;     // ISO 4762 M8 x 12 (H-25): through a block (6 mm) and its washer, into the plate
washer = [8.4, 16, 1.6];     // ISO 7089, 8 mm (H-27), under the clamp screws: bore, outside diameter, thickness
stub_block_width = 30;       // ADR-0042: stub blocks (6 mm aluminium, from the plate's sheet), across the loop, their chain-side end round about the stub
coupler_block_length = 135;  // a coupler block (C1, C2), along the strands
tension_block_length = 145;  // a tension block (a bottom idler), along the loop, into it
block_screws_coupler = [48, 66, 84, 102];   // the four M8 clamp screws' centres from the stub, along the block: their heads clear of the sprocket's teeth at the end of the travel
block_screws_tension = [52, 70, 88, 106];
spacer_disc = 24;            // the top idlers' spacer disc, 6 mm aluminium from the plate's sheet: the stub's shims seat on it
chain_wear_limit = 0.01;     // ADR-0043 (was 3 %, an estimate, column-line.md G4): the elongation at which the column chains are replaced, all eight together (both sides); the transfer line's bottom shaft passes 11 mm under lug 0's back loop, whose bottom idler comes down by half the elongation; set by that room, not by the chain's life (R-45)
tension_travel = 6;          // ADR-0043 (was 20, ADR-0042): a bottom idler's travel down its block's slots, from a new chain to the wear limit; the slots' end is the stop that keeps lug 0's back loop off the transfer line's bottom shaft
phase_travel = 4;            // a coupler block's travel either way, beyond a quarter link (3.2 mm) for re-phasing (column-line.md G4)
chain_pretension = 50;       // estimate: each column loop's static pretension, N
clamp_preload = 2500;        // estimate: an M8 screw's preload into a tapped aluminium hole, tightened to about 6 N m with the hex key
plate_slip = 0.2;            // estimate: aluminium on aluminium, dry, slip factor (one face counted)
thread_strength = 0.6 * aluminium_yield;  // estimate: the plate's thread shear strength, N/mm2
thread_engaged_min = 4;      // estimate: least engagement of an M8 thread in EN AW-6082-T6, 0.5 d, with each joint's load checked
min_edge = 1.5;              // estimate: a hole's centre at least 1.5 diameters from an edge of the aluminium
track_floor_min = 3;         // estimate: least aluminium left under the routed track
track_margin = 2;            // estimate: the track's edge beyond the link chain's plates
// Guides: a lip on a pad (column-line.md G1).
guide_pad = [20, 10];        // the guide's pad, bright steel flat bar 20 x 10 mm (H-19): across the loop, across the width
guide_pad_offset = 8;        // the pad's edge from the strand line, past the plates' edges and their clearance (column-line.md G1)
pad_clearance = 2;           // estimate: the pad's edge clear of the chain's plates, in the side view
guide_screw_length = 20;     // ISO 10642 M4 x 20 (H-23): through the lip and the pad into the plate under the pad's pocket; the countersunk heads centre the lip on the tapped holes
guide_screw_inset = 8;       // the guide's two screws from its ends
// C3's bridge.
bridge_boss = 10;            // C3's bridge: radius of its round ends about C3's stub and the sleeves
bridge_spacer = 19;          // steel spacer sleeve 8.4 x 14 x 19 mm (H-20) under each end of C3's bridge: it brings the bridge near C3, so the bridge takes much of C3's load
bridge_sleeve = 14;          // the sleeve's outside diameter
bridge_screw_length = 30;    // ISO 4762 M8 x 30 (H-26), no washer: through the bridge and its sleeve into the plate
bridge_span = 60;            // estimate: C3's bridge, its two sleeves either side of the stub along the depth
// The plate's fixing to the carcass side, and the zones of later slices.
carcass_screw_length = 20;   // H-08, 3.5 x 20: through the 6 mm plate into the 18 mm carcass side, its tip 4 mm short of the outer face
carcass_bite_min = 4;        // estimate: least bite of a 3.5 mm screw loaded across into a particleboard face, in diameters; the plate stands on the carcass bottom, so the screws take little along their axes
wood_screw_pitch = [100, 105];  // estimate: grid of the carcass screws, which keeps every point of it free of parts, pockets and zones
wood_screw_edge = 12;        // estimate: the grid's first row and column from the plate's edges
wood_screws_min = 20;        // estimate: least carcass screws per plate
reserved_wheel_margin = 30;  // estimate: room kept round the wheel's tip for its axle's bridge (handle slice)
reserved_shaft_margin = 15;  // estimate: room kept round a transfer loop's sprocket for its shaft's bearing (transfer slice)

// --- Transfer line, selector and handle (ADR-0043 to ADR-0046) ---
// Each side: the top shaft (the worm shaft, along the depth) carries the
// worm, a front spur and a back spur, all idling, and two dog clutches keyed
// to it, moved by one shift rod (ADR-0044). The front spur turns the front
// shaft, below it on the top loop's centre line; a bevel pair turns a drive
// shaft across the width inside the top loop, and a train of gears inside
// the loop turns the loop's back end sprocket (ADR-0043). The back spur
// turns a back stub behind that sprocket's axle; miter pairs and a drop
// shaft down the back region turn a bottom shaft, and a crossed helical
// pair and a train inside the bottom loop turn its back end sprocket. The
// handle, on side A only, drives the top shaft through the handle chain in
// the front region (ADR-0045); a notched disc on the handle shaft takes the
// handle lock (ADR-0046). Geometry: cad/lib/transfer.scad.
plinth_range = [100, 150];   // AS-07: the carcass bottom above the floor
assert(plinth_height >= plinth_range[0] && plinth_height <= plinth_range[1], "the model's plinth lies outside AS-07's range");
crank_grip_diameter = 26;    // S-102: GN 471.3's grip, 23 to 26 mm
handle_margin = 15;          // estimate: the grip's axis above K-16's low end at the lowest plinth, beyond the crank's radius; K-16 is read on the grip's surface
handle_y = k16_low + crank_radius + (plinth_height - plinth_range[0]) + handle_margin;  // the handle's axis above the floor, at the model's plinth (ADR-0045)
handle_z = 66;               // ADR-0045: the handle's axis across the width, from the tray wall: inside the strip, in the front region, which is free in every layer
crank_index_positions = 24;  // ADR-0045: holes of the crank's index disc, keyed to the handle shaft behind the arm, so that the crank, idling on the shaft, parks pointing down without turning it
crank_index_pin = 5;         // S-102: the GN 617 indexing plunger's pin, its smallest size (M10 body, screwed into the crank's arm)
crank_index_web = 2;         // estimate: aluminium left between two index holes
crank_index_radius = 27;     // ADR-0045: the index holes' circle, on the arm beyond the hub (the GN 471.3-160 hub, Ø 35, has no room for the plunger)
crank_index_disc = 66;       // ADR-0045: the index disc's diameter, routed from the shaft plate's 6 mm aluminium (H-16), the lock disc's blank
crank_index_thickness = 6;   // the index disc, along the handle shaft (the sheet's thickness)
crank_arm_width = 20;        // estimate: the crank arm's width, parked pointing down
crank_arm_thickness = 8;     // estimate: the crank arm's thickness, edge on
crank_plane = 25;            // estimate: the index disc's back face in front of the front's outer face, at least the K-05 gap; the arm stands in front of the disc
crank_hub_radius = 17.5;     // S-102: the GN 471.3-160 hub, Ø 35
crank_grip_length = 100;     // estimate: the retractable grip, out of the arm, drawn
flap_edge_z = gap;           // estimate: the flap spans the trays and the K-05 gaps beside them, to this width from the tray wall
lock_notches = 24;           // ADR-0046: radial notches of the handle lock's disc, keyed to the handle shaft; the spring pawl of ADR-0023's latch may rest anywhere within one notch
lock_disc_diameter = 66;     // ADR-0046: the lock disc, routed from the shaft plate's 6 mm aluminium (H-16)
lock_disc_thickness = 6;     // ADR-0046: the lock disc, along the handle shaft (the sheet's thickness)
gear_module = 1;             // ADR-0043: module of the transfer line's gears (S-101)
gear_bending_stress = 138;   // S-104: safe working stress of steel gear teeth in the Lewis formula, 20 000 psi, at 100 ft/min (0.5 m/s) or less, MPa; the line's gears turn at under 0.1 m/s (was 100, an estimate)
lewis_factor = 0.29;         // Lewis form factor of a 15-tooth 20 deg gear, the least of the line's gears (estimate for the crossed teeth on their normal module and the bevels on their virtual teeth, 17 and 67)
side_load_share = 0.75;      // estimate: the share of a tray's transfer force that one side's loop carries at most, the load off the tray's middle
top_spur_teeth = 27;         // ADR-0043: the front and back spur pairs, 1:1, from the top shaft down to the front shaft and the back stub
spur_bore = 14;              // ADR-0043: the 27-tooth spurs (HPC G1-27, bore 8, S-101) reamed on the drill press for a 10 x 14 plain bush where they idle on the top shaft
inner_gear_teeth = 20;       // ADR-0043: the gears of the trains inside the transfer loops, all alike, 1:1
inner_bore = 10;             // ADR-0043: an inner gear's bore (HPC G1-20, bore 8, S-101), reamed to 10 on the drill press where it sits on a drive shaft or an end axle; the idlers keep 8 mm and are pinned to stubs that turn in two ball bearings
inner_meshes = [[2, 3], [3, 3]];  // ADR-0043: meshes of the inner trains, [top, bottom], side A then side B; side B's top train has one idler more, which turns its loop the same way as side A's (transfer-line-2d.scad works out the senses)
bevel_teeth = [15, 30];      // ADR-0043: steel bevel pair, module 1, 1:2 (S-101)
bevel_mounting = [24, 18];   // S-101 (HPC DB1-15 and DB1-30, to confirm on the part bought): mounting distance, from the pitch cone's apex to the back of the hub, pinion and gear
bevel_hub_diameter = [14, 25];  // S-101
bevel_face = 5;              // S-101: face width of the bevel gears, about
bevel_side = -1;             // ADR-0043: the large top bevel on the tray side (-1) of the front shaft, side A (side B, the mirror, has it on its own tray side)
miter_teeth = 16;            // ADR-0043: the drop shaft's miter pairs, steel, module 1, 1:1, bore 5, outside 17.4 mm (S-103)
miter_mounting = 16;         // estimate until the part is bought (S-103): a miter gear's mounting distance
miter_face = 5;              // estimate: face width of the miter gears
crossed_teeth = [10, 20];    // ADR-0043: HPC H1-10 on the bottom shaft and H1-20 on the bottom drive shaft, 45 deg right-hand both, module 1, 1:2 (S-101)
crossed_hand = 1;            // ADR-0043: right-hand gears on both sides (+1); a left-hand pair would be -1
crossed_face = 12;           // S-101: face width of the H1 gears
crossed_boss = [11, 15];     // S-101: boss diameter, H1-10 and H1-20, steel
crossed_boss_length = 8;     // S-101
gear_face = 8;               // S-101: face width of HPC's module 1 steel spur gears, G and PG ranges (was 6, an estimate)
gear_web_min = 3;            // estimate: least metal between a gear's root and its bore, keyway or pin included
sprocket_tooth_width = 0.93 * chain_inner_width;  // ISO 606: tooth width of a simplex sprocket, about 0.93 times the chain's inner width
strand_play = 1;             // estimate: how far a transfer strand may sag into its loop between its sprockets, short and held at its ends
clutch_length = 16;          // estimate: the dog clutch's sliding sleeve, along the shaft, with its travel (S-101)
clutch_hub_length = 8;       // estimate: a jaw hub on the worm or on a spur, with its locking disc (S-101)
clutch_diameter = 24;        // estimate: the sleeve and the locking discs
worm_lock_holes = 24;        // ADR-0044: tooth spaces of the worm's locking disc, a 24-tooth module 1 spur gear (S-101) beside its jaw hub; the shift rod's blade enters one before clutch 1 leaves the worm, the handle turned on by at most one space
bearing_length = 8;          // estimate: one bearing and its bracket along a shaft
stub_bearing_length = 6;     // estimate: a 626 bearing (6 x 19 x 6) and its bracket on the 6 mm back stub
sag_guide_depth = 3;         // ADR-0043: the UHMW-PE guide under a transfer loop's upper strand over its inner train, between the inner plates, below the rollers
