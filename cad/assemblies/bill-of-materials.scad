// Bill of materials of the parts modelled so far (ADR-0031): one ECHO row
// per made part (P-xx) and per bought item (H-xx), with its quantity for one
// unit computed from the parameters, its stock or standard, the process or
// a supplier, and for bought items at least one alternative.
// scripts/bom.sh turns the rows into build/bom.md. The list grows as each
// slice of Step 2 adds parts; the drive, the chains and the carcass parts
// are not in it yet.
//
// Row: "BOM", id, name, quantity, unit, stock or standard, process or
// source, alternative.
//
// Traces to: P-01 to P-05, H-01 to H-09; ADR-0031; K-11, K-15; S-23,
// S-83, S-84, S-85.
//
// Run (devcontainer image):
//   openscad --hardwarnings -o build/bom.echo cad/assemblies/bill-of-materials.scad

include <../lib/kinematics.scad>   // includes parameters.scad

saw_kerf = 2;                      // estimate: kerf and squaring allowance per sawn piece
sides = 2;
lugs_per_unit = tray_count * sides * len(lugs);
frames = tray_count * sides;
function metres(n, piece) = ceil(n * (piece + saw_kerf) / 100) / 10;   // bought length, rounded up to 0.1 m

rail_length = rails[0][1][1][0];
runner_rail_length = runner_rail[1][0];
frame_area = round(frames * tray_depth * tray_height / 1e4) / 100;   // bounding boxes, before nesting

rows = [
  ["P-01", "lug", lugs_per_unit, "pc", "from H-01", "metal saw, file, drill press, M6 tap", ""],
  ["P-02", "frame bracket", lugs_per_unit, "pc", "from H-03", "metal saw, drill press, M4 tap", ""],
  ["P-03", "top lug rail", sides, "pc", "from H-02, with H-04 on top", "metal saw, file, drill press, countersink", ""],
  ["P-04", "runner rail", sides, "pc", str("birch plywood ", runner_rail_board, " mm, with H-04 on top"), "CNC router or laser", ""],
  ["P-05", "side frame", frames, "pc", str("birch plywood ", side_frame_thickness, " mm, ", frame_area, " m2 of bounding boxes"), "laser (or CNC router, dog-bone corners)", ""],
  ["H-01", "steel angle L 100 x 50 x 8, EN 10056-1, S235JR or S275JR", metres(lugs_per_unit, lug_length), "m", "hot-rolled, cut to length",
   "steel stockholder (S-83)", "L 100 x 65 x 8, the short leg sawn to 50 mm"],
  ["H-02", "bright steel square bar 6 mm, EN 10278", metres(sides, rail_length), "m", "cold-drawn, cut to length", "steel stockholder (S-84)",
   "stainless 1.4301 square bar 6 mm"],
  ["H-03", "steel angle L 20 x 20 x 3, EN 10056-1", metres(lugs_per_unit, frame_bracket_length), "m", "hot-rolled, cut to length",
   "steel stockholder or DIY store", "galvanized steel angle 20 x 20 x 3 from a DIY store"],
  ["H-04", "UHMW-PE film tape 0.3 mm, adhesive, 12.7 mm wide, trimmed to width", ceil((2 * rail_length + 2 * runner_rail_length) / 100) / 10, "m",
   "roll of 16.5 m", "3M 5423 (S-85)", "PTFE-coated glass fabric tape 0.2 mm"],
  ["H-05", "countersunk socket screw M6 x 16, ISO 10642, 8.8, zinc-plated", 2 * lugs_per_unit, "pc", "", "fastener supplier", "DIN 7991 M6 x 16"],
  ["H-06", "countersunk socket screw M4 x 10, ISO 10642, 8.8, zinc-plated", 2 * lugs_per_unit, "pc", "", "fastener supplier", "DIN 7991 M4 x 10"],
  ["H-07", "angle bracket 20 x 15 x 20 mm, 2 mm steel, zinc-plated", sides * runner_rail_brackets, "pc", "", "DIY store", "angle bracket 25 x 17 x 25 mm"],
  ["H-08", "chipboard screw 3.5 x 10, pan head", 2 * sides * runner_rail_brackets, "pc", "", "DIY store", "chipboard screw 3 x 10"],
  ["H-09", "countersunk socket screw M3 x 10, ISO 10642, zinc-plated", 3 * sides, "pc", "", "fastener supplier", "DIN 7991 M3 x 10"]];

for (r = rows) {
  assert(len(r) == 7 && r[2] > 0, str("malformed BOM row ", r[0]));
  assert(r[0][0] != "H" || r[6] != "", str(r[0], " has no alternative (project-conventions M9)"));
  echo("BOM", r[0], r[1], r[2], r[3], r[4], r[5], r[6]);
}
processes = ["metal saw", "laser", "CNC router"];
echo("CHECK", "every bought item has an alternative; rows well formed (project-conventions M9)", len(rows), "rows ok");
echo("INFO", "fablab processes in this slice:", processes, "(K-15 asks for at least two of CNC routing, laser cutting, 3D printing)");
