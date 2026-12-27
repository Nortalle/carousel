# Glossary

Part of the [framing](README.md). Later documents use these terms and avoid
the synonyms listed in the notes.

| Term              | Definition                                                                                                   | Notes                                                                       |
| ----------------- | ------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------- |
| Backing guide | A fixed strip inside a column loop, behind its strand where a coupler meshes it, on which the chain's rollers roll, so the coupler's teeth cannot push the strand away | [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md); a wear part, replaceable on its own |
| Basket            | The container carried by the frame of a pull-out (concept D of the [concept study](concept-study.md))        | Not used for this design's trays                                            |
| Bill of materials | The list of every made part and bought item of one unit, with quantities, and alternatives for bought items | Abbreviated BOM; avoid "parts list"                                         |
| Bought item       | A part bought ready-made: screw, insert, bearing, belt, chain, runner, sheet                                 | ID `H-xx`; avoid "hardware" alone, which also means the whole object        |
| Carcass           | The box of the kitchen base cabinet: sides, bottom, back and top rails, without the front                   | Avoid "cabinet body"; "frame" only in product names such as IKEA's METOD frame |
| Carousel          | A mechanism whose trays travel around a loop lying flat in the carcass, continuously or in steps            | Horizontal carousel in the brief; working name of the project               |
| Closing gap | A gap between two parts that narrows while the mechanism moves, where a finger could be crushed | See [K-05](README.md#success-criteria) |
| Column            | One of the two straight rows of places of a carousel, or one of the two vertical stacks of places of a paternoster |                                                                             |
| Concept           | One candidate mechanism of the [concept study](concept-study.md)                                             |                                                                             |
| Counter-moving columns | The two columns of a stepwise paternoster moving together by one place in opposite directions, one up and one down |  |
| Coupler | A plate wheel set between facing strands of two column loops, which move opposite ways, so that it turns both: C1 in the front column, C3 between the columns, C2 in the back column | [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md); the worm wheel drives C3 through a link chain |
| Cross move        | In a stepwise carousel, the sideways move of a tray from one column to the other at an end of the loop       | See tray turn                                                               |
| Cut file          | A DXF or SVG file with the outline of one sheet part, for the CNC router or the laser cutter                 |                                                                             |
| Cycle             | One step of the fixed sequence of a stepwise paternoster: the columns step, then both transfers move; it moves every tray one place round the circuit |  |
| Design load       | The mass a tray must carry in normal use, set in the [framing](README.md#reference-fablab)                   | Avoid "capacity"                                                            |
| Drawer-type front | A front panel that is not hinged and leaves the whole opening free when open; no longer used ([D-14](scope.md#decisions))                                 | See front                                                                   |
| Drive             | The parts that carry the user's motion at the handle to the columns and transfers, and sequence them | Settled in Step 2 ([Q-09](scope.md#open-questions)) |
| Fablab            | A workshop open to the public with digital fabrication machines (CNC router, laser cutter, 3D printer)       | Reference fablab: the machine set the design assumes                        |
| Fixed front | The part of the front below the flap; it does not open in use and comes off with tools for repair ([D-14](scope.md#decisions)) | |
| Flap              | The transparent part of the front, at the top place, that hinges down to open the front opening ([D-14](scope.md#decisions)) | |
| Frame             | The moving structure of a pull-out that carries its baskets                                                  | Not the carcass                                                             |
| Front             | The visible panel that closes the cabinet opening                                                            |                                                                             |
| Front opening     | The free area of the carcass behind the open front, where items are loaded and unloaded                      | Avoid "door opening"                                                        |
| Full extension    | A runner that lets a drawer or pull-out come out by its whole depth                                          |                                                                             |
| Guard | A fixed cover over a chain, belt or sprocket that keeps fingers out ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)) | |
| Guide             | A fixed part that keeps a moving tray or part on its path                                                    |                                                                             |
| Handle            | The part the user moves by hand to drive the mechanism                                                       | A crank of 150 mm radius (provisional) driving the two worm shafts, its place open ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md), [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md), [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)); its knob is settled with the part design |
| Handle lock | The latch, moved by the flap, that stops the handle turning while the cabinet is open ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)) | |
| Hanger | The part of a paternoster from which a tray hangs and pivots to stay level | |
| Household         | The user who stores and takes items                                                                          | Avoid "end user", "customer"                                                |
| Kerf              | The width of material a cut removes, set by the router bit diameter or the laser beam                        |                                                                             |
| Level             | One horizontal layer of trays in the carcass                                                                 | Avoid "floor", "tier"                                                       |
| Loop              | The closed path along which trays travel in a carousel or a paternoster                                      |                                                                             |
| Made part         | A part the maker produces from the published files: cut from a sheet or 3D printed                           | ID `P-xx`                                                                   |
| Maker             | The person who builds the unit in a fablab                                                                   |                                                                             |
| Mat               | The flat food-contact silicone mat, about 1 mm thick and cut to size, on each tray floor; the user pulls it out to wash it ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)) | Avoid "liner" and "bin" |
| Mock-up           | A quick physical model (cardboard, offcuts, printed parts) built to test one question                        | Avoid "prototype" for it                                                    |
| Paternoster       | A mechanism whose trays travel around a circuit in a vertical plane, staying level, continuously on a loop or in steps between places | Vertical paternoster in the brief; the chosen mechanism is a stepwise paternoster with counter-moving columns (B3, ADR-0020) |
| Phase             | One part of a cycle: the column step, or the transfers |  |
| Place             | A position a tray can occupy: on a level of a carousel, or in a column of a stepwise paternoster; a stepwise mechanism keeps one or two places empty |                                                                             |
| Plinth            | The recessed base on which a kitchen carcass stands, its bottom 100 to 150 mm above the floor | See [AS-07](scope.md#assumptions); not a plinth drawer |
| Prototype         | A full unit built from the design files, used for the manual protocol                                        | See mock-up                                                                 |
| Pull-out          | A frame on runners that comes out of the carcass with its baskets (concept D)                                |                                                                             |
| Real thickness    | The measured thickness of a sheet, as opposed to its nominal thickness                                       |                                                                             |
| Reference cabinet | The cabinet whose dimensions the [framing](README.md#target-cabinet) gives as defaults                       |                                                                             |
| Release           | A published, numbered version of the design files and documentation                                          | Version numbering: [Q-07](scope.md#open-questions)                          |
| Repairer          | The person who replaces a worn part or adapts the unit later                                                 |                                                                             |
| Runner            | A bought linear guide on which a drawer or pull-out moves in and out                                         | Avoid "slide" as a noun                                                     |
| Seated user       | A user in a wheelchair, or with limited hand function, who approaches beside the front, parallel to it | See [AS-06](scope.md#assumptions) |
| Side strip | The width between a carcass side and the 25 mm gap beside the trays, that holds the drive, the supports and the guard of that side: 84 mm in option A2 ([D-16](scope.md#decisions)); T-19 called it the drive strip | |
| Side frame | The 6.5 mm plywood plate on each tray side, outboard of the guard, held on the tray's two lugs: its bottom edge runs on the runner rail at the bottom transfer and its top edge, the tab, rises under the lip at the top transfer ([ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md), [ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)) | Its bottom edge is also called the tray's runner, not the bought runner above |
| Sheet part        | A made part cut from a stock sheet                                                                           |                                                                             |
| Spike | The feasibility study after the framing: throwaway models, mock-ups and trials that test the riskiest assumptions | See `CLAUDE.md` |
| Shelf             | A board of a commercial unit (for example a corner carousel); not used for this design                       |                                                                             |
| Stay | A hinge or arm that limits and brakes the swing of the flap | |
| Stock sheet | A sheet of material as sold, before cutting (for example 2440 × 1220 mm birch plywood) | Avoid "board" for it |
| Tensioner | A part that keeps a belt or chain taut and lets it be adjusted or replaced | |
| Transfer          | The parts that move one tray across between the front and back columns, at the top or at the bottom (a loop with dogs, or a carriage; settled in Step 2) |  |
| Tray              | A container on which items are stored and which the mechanism moves; it stays in the unit, and only its mat comes out to clean it ([D-18](scope.md#decisions))| Avoid "bin"; see basket and shelf                                           |
| Tray turn         | The part of a loop where a tray changes direction, at each end of a carousel or a paternoster                | Avoid "curve", "U-turn"                                                     |
| Unit              | The whole storage system installed in one carcass, without the carcass and front                             | Avoid "module", "device"                                                    |
| Usable volume     | The sum of the inner volumes of all trays, up to the height items can have on each level                    | Compared with the reference cabinet's inner volume ([K-02](README.md#success-criteria)) |
| Wear part         | A part expected to wear out before the rest of the unit: belt, chain, roller, bearing, runner                |                                                                             |
