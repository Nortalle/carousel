// Colours by kind of part, shared by the side view and the part models
// (review P19 of the first parts slice), so that a kind of part keeps its
// colour from one model to the next.
colour_item = [1, 1, 1, 0.6];
colour_chain = "#333333";
colour_pin = "#000000";
colour_lug = "#a0522d";
colour_transfer = "#1f6f3f";
colour_dog = "#c0392b";
colour_guard = [0.6, 0.6, 0.6, 0.35];
colour_rail = "#4a6fa5";      // fixed transfer supports: top lug rail, runner rail, lip
colour_runner = "#8fb0d9";    // the side frame (P-05)
colour_bracket = "#7f8c8d";   // small steel parts: frame brackets
colour_screw = "#555555";
colour_tray_wall = [0.91, 0.53, 0.37, 0.35];   // the tray wall, cut away, for context
colour_carcass_cut = [0.6, 0.6, 0.6, 0.3];   // the carcass, cut away, for context in a part model
colour_context = [0.5, 0.5, 0.5, 0.4];       // neighbouring parts of a later slice, for context (the standoffs)
colour_base = "#c8a165";      // plywood parts on the carcass bottom: the runner rail base (P-06)
colour_tray_box = "#e3b778";    // the tray box's plywood parts (P-07 to P-10)
colour_frame = "#5d6d7e";      // the trays' steel top frame (P-11 to P-13)
colour_mat = [0.85, 0.3, 0.3, 0.8];   // the silicone mat (H-12)
colour_drive = "#8e44ad";     // the drive of ADR-0039 and ADR-0040: worms and wheels, the cross chain
colour_drive_shaft = [0.56, 0.27, 0.68, 0.45];   // the drive's shafts along the depth
colour_column_line = "#d35400";   // the column line of ADR-0040: couplers and link chains
colour_backing = "#2e86c1";       // the backing guides behind the strands at the couplers (ADR-0040)
colour_dog_sweep = [0.75, 0.22, 0.17, 0.5];       // the circle a transfer loop's dogs sweep round an end sprocket
colour_carcass_side = "#b9b2a6";   // the carcass in a side view
colour_band = [0.95, 0.85, 0.35, 0.35];   // free bands and closing gaps
colour_lugpath = [0.63, 0.32, 0.18, 0.25];   // the band a lug sweeps
colour_plate = "#c9ced3";      // the shaft plate (P-14), aluminium
colour_pocket = "#9aa3ab";     // pockets, reliefs and the track routed into the shaft plate
colour_block = "#7d8a96";      // the stub blocks and spacer discs on the shaft plate (P-15 to P-17)
colour_reserved = [0.95, 0.85, 0.35, 0.3];   // zones kept free for a later slice
