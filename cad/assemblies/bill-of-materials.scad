// Bill of materials of the parts modelled so far (ADR-0031, ADR-0032,
// ADR-0033, ADR-0036, ADR-0037, ADR-0042): one ECHO row per made part (P-xx) and per bought item (H-xx),
// with its quantity for one unit computed from the parameters, its stock or
// standard, the process or a supplier, and for bought items at least one
// alternative. scripts/bom.sh turns the rows into build/bom.md. H-04 (film
// tape) and H-07 (DIY-store bracket) were withdrawn by ADR-0033; their IDs
// are not reused. The list grows as each slice of Step 2 adds parts; the
// drive, the chains, the standoffs, the lip and the carcass parts are not
// in it yet.
//
// Row: "BOM", id, name, quantity, unit, stock or standard, process or
// source, alternative. Each row also carries, for the checks only, its
// screw size and the tool that fits it (K-08), its fablab processes (K-15)
// and the hand tools that make it (C-03).
//
// Traces to: P-01 to P-20, H-01 to H-03, H-05, H-06, H-08 to H-29; SC-19,
// SC-20, SC-21, SC-23, SC-31; ADR-0031, ADR-0032, ADR-0033, ADR-0034,
// ADR-0036, ADR-0037; K-08, K-11, K-15; S-23, S-83, S-84, S-87, S-88, S-89.
//
// Breaking runs (each must stop with ERROR):
//   -D 'frame_screw=3'   (a fourth screw size: M3 frame screws beside the M4 rail screws)
//   -D 'run_glue_probe=true'  (a row naming an adhesive)
//
// Run: scripts/bom.sh (build/bom.md).

include <../lib/kinematics.scad>   // includes parameters.scad
use <../parts/tray-box.scad>
use <../parts/top-frame.scad>
use <../parts/shaft-plate.scad>

sides = 2;
lugs_per_unit = tray_count * sides * len(lugs);
frames = tray_count * sides;
function metres(n, piece) = ceil(n * (piece + saw_kerf) / 100) / 10;   // bought length, rounded up to 0.1 m

rail_length = rails[0][1][1][0];
runner_rail_length = runner_rail[1][0];
base_length = runner_rail_length + (runner_groove_end_play + 2 * wood_screw + 2) + (runner_groove_end_play + runner_base_wall_min);   // as runner-rail.scad
base_width = runner_width + 2 * width_clearance;
frame_area = round(frames * tray_depth * tray_height / 1e4) / 100;   // bounding boxes, before nesting
mat_size = [tray_depth - 2 * tray_wall - 2, inner_width - 2 * (strip_framing + gap) - 2 * tray_wall - 2];
flat_bar_screw = rail_posts[1][1][1] + rail_bar - 2;                  // as top-lug-rail.scad
// The tray box and its top frame (tray-box.scad, top-frame.scad, ADR-0036).
box_inner = [tray_depth - 2 * tray_wall, tray_outer_width - 2 * tray_wall];
box_screws = tray_box_screws();                  // as tray-box.scad counts them
frame_wood_screws = top_frame_wood_screws();     // as top-frame.scad counts them
side_bar = round(10 * (tray_depth - side_full_x)) / 10;
back_bar = tray_outer_width - 2 * top_frame_bar[0];
plate_screw = top_frame_plate_screw_length();
// The shaft plates and the column line's mountings (shaft-plate.scad, ADR-0042), per side.
loops_per_side = 2 * len(lugs);
guides_per_side = 2 * len(coupler_teeth);
stubs_per_side = shaft_plate_stub_screws()[0] + shaft_plate_stub_screws()[1];   // the idlers, C1 and C2: low-head screws on sleeves
bearings_per_side = stubs_per_side + c3_bearings;
clamp_screws_per_side = shaft_plate_clamp_screws();               // four per coupler block (C1, C2) and per tension block
iso4762 = ", ISO 4762, 8.8, zinc-plated";
function flat(b) = str(b[0], " x ", b[1]);
function m(d) = str("M", d);
function angle(a, b, t) = str("L ", a, " x ", b, " x ", t);
iso10642 = ", ISO 10642, 8.8, zinc-plated";

// id, name, quantity, unit, stock or standard, process or source,
// alternative; for the checks: screw size (K-08), tool to fit it (K-08),
// fablab processes (K-15), tools to make the part (C-03, Q-05).
rows_listed = [
  ["P-01", "lug", lugs_per_unit, "pc", "from H-01", "metal saw, file, drill press, M8 tap", "", "", "", [], ["metal saw", "file", "drill press", "taps"]],
  ["P-02", "frame bracket", lugs_per_unit, "pc", "from H-03", "metal saw, file, drill press, M4 tap", "", "", "", [], ["metal saw", "file", "drill press", "taps"]],
  ["P-03", "top lug rail", sides, "pc", "from H-02", "metal saw, file, drill press, M4 tap; greased with H-11", "", "", "", [], ["metal saw", "file", "drill press", "taps"]],
  ["P-04", "runner rail", sides, "pc", str("from H-10, ", runner_rail_length, " x ", runner_strip_height, " mm"), "CNC router", "", "", "", ["CNC router"], []],
  ["P-05", "side frame", frames, "pc", str("birch plywood ", side_frame_thickness, " mm, ", frame_area, " m2 of bounding boxes"), "laser; window chamfers filed",
   "", "", "", ["laser"], ["file"]],
  ["P-06", "runner rail base", sides, "pc", str("birch plywood ", runner_base_thickness, " mm, ", base_length, " x ", base_width, " mm"), "CNC router (groove and holes)",
   "", "", "", ["CNC router"], []],
  ["P-07", "tray floor", tray_count, "pc", str("birch plywood ", tray_wall, " mm, ", box_inner[0], " x ", box_inner[1], " mm"),
   "CNC router; at assembly, pilot holes drilled into the floor's, back wall's and front wall's edges through the walls' holes, and into the walls' top edges through the frame bars",
   "", "", str("hand drill, ", wood_screw_pilot, " mm bit"), ["CNC router"], []],
  ["P-08", "tray side wall", tray_count * sides, "pc", str("birch plywood ", tray_wall, " mm, ", tray_depth, " x ", tray_wall_flat, " mm, half of them mirrored"),
   "CNC router, inner face up (relief pockets, marks for the box screws, outline with notch and lug slots with dog-bones, lug screw holes); slot chamfers filed; holes drilled and countersunk from the outer face",
   "", "", "", ["CNC router"], ["file", "drill press", "countersink"]],
  ["P-09", "tray back wall", tray_count, "pc", str("birch plywood ", tray_wall, " mm, ", box_inner[1], " x ", tray_wall_flat, " mm"),
   "CNC router (marks, outline with notches and their dog-bones); holes drilled and countersunk", "", "", "", ["CNC router"], ["drill press", "countersink"]],
  ["P-10", "tray front wall", tray_count, "pc", str("birch plywood ", tray_wall, " mm, ", box_inner[1], " x ", front_wall_height, " mm"),
   "CNC router (outline, marks); holes drilled and countersunk", "", "", "", ["CNC router"], ["drill press", "countersink"]],
  ["P-11", "top frame side bar", tray_count * sides, "pc", str("from H-13, ", side_bar, " mm"), "metal saw, file, drill press, countersink", "", "", "", [],
   ["metal saw", "file", "drill press", "countersink"]],
  ["P-12", "top frame back bar", tray_count, "pc", str("from H-13, ", back_bar, " mm"), "metal saw, file, drill press, countersink", "", "", "", [],
   ["metal saw", "file", "drill press", "countersink"]],
  ["P-13", "top frame corner plate", tray_count * sides, "pc", str("from H-14, ", top_frame_plate[1], " mm"), "metal saw, file, drill press, M4 tap", "", "", "", [],
   ["metal saw", "file", "drill press", "taps"]],
  ["P-14", "shaft plate", sides, "pc", str("EN AW-6082-T6 aluminium ", shaft_plate, " mm (H-16), ", shaft_plate_size()[0], " x ", shaft_plate_size()[1], " mm"),
   "CNC router: outline, track, reliefs and pad pockets (one file per depth), small holes spot-marked; drilled and tapped M8 and M4, the wood-screw holes countersunk, on the drill press", "", "", "", ["CNC router"], ["drill press", "taps"]],
  ["P-15", "coupler block", 2 * sides, "pc", str("from H-16, ", stub_block_width, " x ", coupler_block_length, " mm"), "CNC router (outline, slots, a mark at the stub); stub hole drilled and tapped M8", "", "", "", ["CNC router"], ["drill press", "taps"]],
  ["P-16", "tension block", loops_per_side * sides, "pc", str("from H-16, ", stub_block_width, " x ", tension_block_length, " mm"), "CNC router (outline, slots, a mark at the stub); stub hole drilled and tapped M8", "", "", "", ["CNC router"], ["drill press", "taps"]],
  ["P-17", "spacer disc", loops_per_side * sides, "pc", str("from H-16, diameter ", spacer_disc, " mm"), str("CNC router (outline, a mark at the centre); bore drilled ", screw_large_hole, " mm"), "", "", "", ["CNC router"], ["drill press"]],
  ["P-18", "C3 bridge", sides, "pc", "from H-16", str("CNC router (outline, marks); holes drilled ", screw_large_hole, " and 10.2 mm"), "", "", "", ["CNC router"], ["drill press"]],
  ["P-19", "guide lip", guides_per_side * sides, "pc", str("from H-28, ", backing_length, " mm"), "metal saw, file (the rollers' edge smooth and rounded), drill press, countersink", "", "", "", [], ["metal saw", "file", "drill press"]],
  ["P-20", "guide pad", guides_per_side * sides, "pc", str("from H-19, ", backing_length, " mm"), "metal saw, file, drill press", "", "", "", [], ["metal saw", "file", "drill press"]],
  ["H-01", str("steel angle ", angle(lug_angle_long, lug_angle_short, lug_angle_thickness), ", EN 10056-1, S235JR"), metres(lugs_per_unit, lug_length), "m",
   "hot-rolled, cut to length", "steel stockholder (S-83)", str(angle(lug_angle_long, 65, lug_angle_thickness), ", the short leg sawn to ", lug_angle_short, " mm"), "", "", [], []],
  ["H-02", str("bright steel square bar ", rail_bar, " mm, EN 10277, S235JRC+C"), metres(sides, rail_length), "m", "cold-drawn, cut to length", "steel stockholder (S-84)",
   str("stainless steel 1.4301 square bar ", rail_bar, " mm"), "", "", [], []],
  ["H-03", str("steel angle ", angle(frame_bracket_leg, frame_bracket_leg, frame_bracket_thickness), ", EN 10056-1, S235JR"), metres(lugs_per_unit, frame_bracket_length), "m",
   "hot-rolled, cut to length", "steel stockholder or DIY store", str("galvanized steel angle ", angle(frame_bracket_leg, frame_bracket_leg, frame_bracket_thickness), " from a DIY store"), "", "", [], []],
  ["H-05", str("countersunk socket screw ", m(lug_screw), " x ", lug_screw_length, iso10642), 2 * lugs_per_unit, "pc", "", "fastener supplier",
   "the same in stainless steel A2-70", m(lug_screw), "hex key", [], []],
  ["H-06", str("countersunk socket screw ", m(frame_screw), " x ", frame_screw_length, iso10642), 2 * lugs_per_unit, "pc", "", "fastener supplier",
   "the same in stainless steel A2-70", m(frame_screw), "hex key", [], []],
  ["H-08", str("countersunk wood screw ", wood_screw, " x ", wood_screw_length, ", zinc-plated, DIN 7997 head"), sides * (runner_base_screws + 1 + shaft_plate_wood_screws()), "pc",
   str("the runner rail bases, one stop per side, and ", shaft_plate_wood_screws(), " per shaft plate into the carcass side"), "DIY store",
   str("chipboard screw ", wood_screw, " x ", wood_screw_length, ", any head drive the kit's screwdriver takes"), str("wood ", wood_screw), "screwdriver", [], []],
  ["H-09", str("countersunk socket screw ", m(screw_small), " x ", flat_bar_screw, iso10642), 2 * sides + tray_count * sides * 4, "pc",
   "the top lug rail through its flat-bar standoff (the post's screw comes with the post); 4 per corner plate (P-13)",
   "fastener supplier", "the same in stainless steel A2-70", m(screw_small), "hex key", [], []],
  ["H-10", str("UHMW-PE sheet (PE1000) ", runner_rail_board, " mm"), ceil(sides * runner_rail_length * runner_strip_height / 1e4) / 100, "m2",
   "sheet, cut on the router", "plastics stockholder (S-88)", str("UHMW-PE (PE1000) sheet ", runner_rail_board, " mm from another stockholder of S-88"), "", "", [], []],
  ["H-11", "food-grade grease registered NSF H1 (incidental food contact)", 1, "tube", "the top lug rails' sliding faces", "bearing or food-machinery supplier (S-89)",
   "another NSF H1 grease of the same consistency", "", "", [], []],
  ["H-12", str("food-contact silicone sheet ", mat_thickness, " mm, EU 1935/2004 declaration"), tray_count, "pc", str("cut by hand to ", mat_size[0], " x ", mat_size[1], " mm"),
   "silicone sheet supplier (S-87)", "a food-contact silicone baking mat cut to size", "", "", [], []],
  ["H-13", str("steel flat bar ", flat(top_frame_bar), ", EN 10058, S235JR"), metres(tray_count, 2 * side_bar + back_bar), "m", "hot-rolled, cut to length", "steel stockholder or DIY store",
   str("bright steel flat bar ", flat(top_frame_bar), ", EN 10278"), "", "", [], []],
  ["H-14", str("steel flat bar ", flat(top_frame_plate_bar), ", EN 10058, S235JR"), metres(tray_count * sides, top_frame_plate[1]), "m", "hot-rolled, cut to length", "steel stockholder or DIY store",
   str("bright steel flat bar ", flat(top_frame_plate_bar), ", EN 10278"), "", "", [], []],
  ["H-15", str("countersunk wood screw ", wood_screw, " x ", box_screw_length, ", zinc-plated, DIN 7997 head"), tray_count * (box_screws + frame_wood_screws), "pc",
   str("per tray ", box_screws, " in the box and ", frame_wood_screws, " for the top frame, with ", wood_screw_pilot, " mm pilot holes"), "DIY store",
   str("chipboard screw ", wood_screw, " x ", box_screw_length, ", any head drive the kit's screwdriver takes, its head no wider than ", wood_screw_head, " mm"), str("wood ", wood_screw), "screwdriver", [], []],
  ["H-16", str("aluminium sheet EN AW-6082-T6, ", shaft_plate, " mm, EN 485-2"), ceil(sides * (shaft_plate_area() + shaft_plate_small_area() / router_nest_use) * 100) / 100, "m2",
   str("two panels cut to ", shaft_plate_size()[0], " x ", shaft_plate_size()[1], " mm and an offcut for the small parts"), "aluminium stockholder, cut-to-size panels",
   str("EN AW-5083 or 5754 sheet ", shaft_plate, " mm: weaker, so the seats and threads fail the plate's model at their proof strength until checked again"), "", "", [], []],
  ["H-17", str("low-head socket cap screw ", m(stub_screw), " x ", shaft_plate_stub_screws()[2], ", DIN 7984, 8.8, zinc-plated"), shaft_plate_stub_screws()[0] * sides, "pc", "the stubs of C1, C2 and the bottom idlers, into their blocks",
   "fastener supplier", str("ISO 14580 or any low-head M8 screw whose head is at most ", stub_screw_head[1], " mm high and ", stub_abutment, " mm across"), m(stub_screw), "hex key", [], []],
  ["H-18", str("deep groove ball bearing 6000-2RS (", stub_bearing[0], " x ", stub_bearing[1], " x ", stub_bearing[2], ")"), bearings_per_side * sides, "pc", "pressed into the idlers and couplers",
   "bearing supplier", "6000-2Z (shields), or any maker's 6000 sealed", "", "", [], []],
  ["H-19", str("bright steel flat bar ", flat(guide_pad), ", EN 10278, S235JRC+C"), metres(guides_per_side * sides, backing_length), "m", "cold-drawn, cut to length", "steel stockholder (S-84)",
   str("hot-rolled flat bar ", flat(guide_pad), ", EN 10058, its faces filed flat"), "", "", [], []],
  ["H-20", str("steel spacer sleeve 8.4 x ", bridge_sleeve, " x ", bridge_spacer, " mm"), 2 * sides, "pc", "under C3's bridge", "machine-parts supplier",
   str("cut from steel tube ", bridge_sleeve, " x 2.5 mm (EN 10305), its ends filed square"), "", "", [], []],
  ["H-21", str("shoulder screw ", c3_shoulder, " x ", shaft_plate_c3_screw(), ", thread ", m(stub_screw), ", ISO 7379, 12.9"), sides, "pc", str("C3's stub; the thread sawn to ", min(c3_thread_length, shaft_plate - c3_thread_gap), " mm"), "fastener or machine-parts supplier",
   "the same, any maker", m(stub_screw), "hex key", [], []],
  ["H-22", str("shim ring ", shim[0], " x ", shim[1], ", DIN 988, steel, in thicknesses ", shaft_plate_shim_set()), shaft_plate_shims() * sides, "pc",
   str("set each bearing near the roller plane: per stub ", shaft_plate_shim_set(), " mm"), "fastener or bearing supplier",
   str("thin washers ", shim[0], " x ", shim[1], " cut from steel shim stock"), "", "", [], []],
  ["H-23", str("countersunk socket screw ", m(screw_small), " x ", guide_screw_length, iso10642), 2 * guides_per_side * sides, "pc", "each guide's lip and pad into the plate",
   "fastener supplier", "the same in stainless steel A2-70", m(screw_small), "hex key", [], []],
  ["H-24", str("low-head socket cap screw ", m(stub_screw), " x ", shaft_plate_stub_screws()[3], ", DIN 7984, 8.8, zinc-plated"), shaft_plate_stub_screws()[1] * sides, "pc", "the top idlers' stubs, through their discs into the plate",
   "fastener supplier", str("ISO 14580 or any low-head M8 screw whose head is at most ", stub_screw_head[1], " mm high and ", stub_abutment, " mm across"), m(stub_screw), "hex key", [], []],
  ["H-25", str("socket head cap screw ", m(clamp_thread), " x ", clamp_screw_length, iso4762), clamp_screws_per_side * sides, "pc", "the blocks' clamp screws",
   "fastener supplier", "the same in stainless steel A2-70", m(clamp_thread), "hex key", [], []],
  ["H-26", str("socket head cap screw ", m(clamp_thread), " x ", bridge_screw_length, iso4762), 2 * sides, "pc", "C3's bridge, through its sleeves into the plate",
   "fastener supplier", "the same in stainless steel A2-70", m(clamp_thread), "hex key", [], []],
  ["H-27", "plain washer 8.4 x 16 x 1.6, ISO 7089, steel", clamp_screws_per_side * sides, "pc", "under the clamp screws", "fastener supplier", "any maker's ISO 7089 washer 8", "", "", [], []],
  ["H-28", str("bright steel flat bar 30 x ", backing_width, ", EN 10278, S235JRC+C"), metres(guides_per_side * sides, backing_length), "m", "cold-drawn, cut to length", "steel stockholder (S-84)",
   str("hot-rolled flat bar 30 x ", backing_width, ", EN 10058, the rollers' edge filed smooth"), "", "", [], []],
  ["H-29", str("steel sleeve ", shaft_plate_sleeve()[0], " x ", shaft_plate_sleeve()[1], " x ", shaft_plate_sleeve()[2], " mm"), stubs_per_side * sides, "pc", "in each stub bearing's bore, round its screw", "machine-parts supplier (bearing spacer sleeve)",
   str("cut from precision steel tube ", shaft_plate_sleeve()[0], " x 1 mm (EN 10305-1), drilled out to ", shaft_plate_sleeve()[1], " mm, its ends filed square"), "", "", [], []]];
assert(plate_screw == flat_bar_screw, "the corner plates' screws are no longer the length of H-09");

run_glue_probe = false;
rows = run_glue_probe ? concat(rows_listed, [["H-99", "adhesive tape", 1, "pc", "", "", "none", "", "", [], []]]) : rows_listed;
for (r = rows) {
  assert(len(r) == 11 && r[2] > 0, str("malformed BOM row ", r[0]));
  assert(r[0][0] != "H" || r[6] != "", str(r[0], " has no alternative (project-conventions M9)"));
  echo("BOM", r[0], r[1], r[2], r[3], r[4], r[5], r[6]);
}
echo("CHECK", "every bought item has an alternative; rows well formed (project-conventions M9, SC-19)", len(rows), "rows ok");

// K-09 (SC-20): no glue or adhesive in any row.
function lower(t) = chr([for (c = t) let (o = ord(c)) o >= 65 && o <= 90 ? o + 32 : o]);
function has(t, w) = len(t) >= len(w) && len([for (i = [0 : len(t) - len(w)]) if (lower(substr(t, i, len(w))) == w) i]) > 0;
function substr(t, i, n) = chr([for (k = [i : i + n - 1]) ord(t[k])]);
glued = [for (r = rows) for (f = [r[1], r[4], r[5]]) if (has(f, "glue") || has(f, "adhesive")) r[0]];
assert(len(glued) == 0, str("K-09: glue or adhesive in ", glued));
echo("CHECK", "no glue or adhesive in the bill of materials (K-09, SC-20)", glued, "ok");

// K-08 (SC-21): at most 3 screw sizes and 3 tool types for building and
// repairing. The count here reads "building" as putting the unit together
// (assembly and repair), each screw row naming the tool that fits it;
// making the parts uses the fablab's tools, listed apart (C-03, Q-05). The
// maintainer confirmed that reading (D-19, ADR-0031).
function unique(v, i = 0, out = []) = i == len(v) ? out : unique(v, i + 1, len(search([v[i]], out)) > 0 && search([v[i]], out)[0] != [] ? out : concat(out, [v[i]]));
screw_sizes = unique([for (r = rows) if (r[7] != "") r[7]]);
tool_types = unique([for (r = rows) if (r[8] != "") r[8]]);
making_tools = unique([for (r = rows) for (t = r[10]) t]);
assert(len(screw_sizes) <= 3 && len(tool_types) <= 3, str("K-08: ", len(screw_sizes), " screw sizes ", screw_sizes, ", ", len(tool_types), " tool types ", tool_types));
echo("CHECK", "screw sizes and tool types for building and repairing (K-08, SC-21)", screw_sizes, len(screw_sizes), "<=", 3, tool_types, len(tool_types), "<=", 3, "ok");

// K-15 (SC-23): at least two of the fablab's processes among CNC routing,
// laser cutting and 3D printing.
processes = unique([for (r = rows) for (p = r[9]) p]);
assert(len(processes) >= 2, str("K-15: only ", processes));
echo("CHECK", "fablab processes in the parts so far (K-15, SC-23)", processes, len(processes), ">=", 2, "ok");
echo("INFO", "tools to make the parts, beyond the fablab's machines:", making_tools, "(they widen C-03, ADR-0031; Q-05)");
