# Step 1: Scenarios

The scenarios turn the [framing](../00-framing/README.md)'s success criteria (`K-xx`) and in-scope capabilities ([`IN-xx`](../00-framing/scope.md#in-scope)) into behaviour that a CI check or a step of the manual protocol can pass or fail, for the mechanism of [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md): two columns of 4 places, 6 trays, transfers at the top and the bottom. Thresholds quote the criterion they come from, so that a changed value is found by its ID. The feature files are in [`features/`](../../features/).

## Actors

- **User**: a member of the household of the [framing](../00-framing/README.md#users); operates the unit at the front of the open cabinet, standing or crouching; children may be near ([AS-06](../00-framing/scope.md#assumptions)).
- **Maker**: builds and installs the unit in a fablab, and takes it apart.
- **Repairer**: replaces a worn part, or adapts the unit to another cabinet.
- **Tester**: runs the manual protocol on a prototype (Step 3).
- **Seated user**: a user in a wheelchair, or with limited hand function, who approaches beside the front, parallel to it ([AS-06](../00-framing/scope.md#assumptions)).
- **CI**: builds the model and runs the automated checks on every change.
- **Reviewer**: checks a release against the DIN SPEC 3105-1 checklist.

## Cabinets

Scenarios that depend on size use three cabinets of the [range](../00-framing/README.md#target-cabinet):

| Cabinet | Width | Depth | Height | Side panels |
| --- | --- | --- | --- | --- |
| reference | 600 mm | 560 mm | 720 mm | 18 mm |
| smallest (every range parameter at its minimum) | 400 mm | 460 mm | 720 mm | 16 mm |
| largest (every range parameter at its maximum) | 900 mm | 590 mm | 800 mm | 19 mm |

## Scenarios

| ID | Scenario | Feature file | Kind | Traces to | Checked by |
| --- | --- | --- | --- | --- | --- |
| SC-01 | The fixed cycle brings every tray to the front top place | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@automated` | IN-02 | CI check |
| SC-02 | Turning the drive backwards reverses the cycle | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@automated` | IN-02 | CI check |
| SC-03 | Any tray reaches the front opening in time | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@manual` | K-01, IN-02 | Manual protocol on a prototype |
| SC-04 | The handle force stays low with every tray loaded | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@manual` | K-03, IN-02, R-03 | Manual protocol on a prototype |
| SC-05 | The handle force stays low with uneven loads | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@manual` | K-03, IN-02, R-24 | Manual protocol on a prototype |
| SC-06 | The unit does not drift while a tray is loaded or unloaded | [hold-a-tray-at-the-front.feature](../../features/hold-a-tray-at-the-front.feature) | `@manual` | IN-03, R-24 | Manual protocol on a prototype |
| SC-07 | A tray at the front opening can be loaded and unloaded | [hold-a-tray-at-the-front.feature](../../features/hold-a-tray-at-the-front.feature) | `@manual` | IN-05 | Manual protocol on a prototype |
| SC-08 | Every closing gap stays wide enough during each motion | [move-safely.feature](../../features/move-safely.feature) | `@automated` | K-05, IN-12, R-13 | CI check |
| SC-09 | No moving parts collide during each motion | [move-safely.feature](../../features/move-safely.feature) | `@automated` | IN-12, R-01 | CI check |
| SC-10 | The mechanism does not jam | [move-safely.feature](../../features/move-safely.feature) | `@manual` | IN-13, R-01 | Manual protocol on a prototype |
| SC-11 | The usable volume reaches its target | [store-items.feature](../../features/store-items.feature) | `@automated` | K-02 | CI check |
| SC-12 | A tray carries the design load without permanent deformation | [store-items.feature](../../features/store-items.feature) | `@manual` | K-04 | Manual protocol on a prototype |
| SC-13 | The mechanism runs with every tray loaded | [store-items.feature](../../features/store-items.feature) | `@manual` | K-04, IN-01 | Manual protocol on a prototype |
| SC-52 | Items stay in a moving tray | [store-items.feature](../../features/store-items.feature) | `@manual` | IN-01, R-29 | Manual protocol on a prototype |
| SC-14 | A loaded tray stays in place when bumped or pulled | [store-items.feature](../../features/store-items.feature) | `@manual` | IN-03, R-14 | Manual protocol on a prototype |
| SC-15 | The front flap opens and closes | [use-the-front-and-the-trays.feature](../../features/use-the-front-and-the-trays.feature) | `@manual` | IN-04, R-21 | Manual protocol on a prototype |
| SC-16 | A tray's mat comes out and goes back without tools | [use-the-front-and-the-trays.feature](../../features/use-the-front-and-the-trays.feature) | `@manual` | K-06, IN-06, R-34 | Manual protocol on a prototype |
| SC-53 | A spill is wiped from a tray in place | [use-the-front-and-the-trays.feature](../../features/use-the-front-and-the-trays.feature) | `@manual` | IN-06, R-16 | Manual protocol on a prototype |
| SC-17 | Every sheet part has its cut file | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | IN-07, IN-12 | CI check |
| SC-18 | The sheet parts nest on few stock sheets | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-11 | CI check |
| SC-19 | The bill of materials offers an alternative for each bought item | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | IN-07, R-22 | CI check |
| SC-20 | No glue is used | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-09 | CI check |
| SC-21 | Few tools and screw sizes are needed | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-08 | CI check |
| SC-22 | The unit stays within its budget | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-12 | CI check |
| SC-23 | The build uses at least two fablab processes | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-15 | CI check |
| SC-24 | The assembly instructions cover every part | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | IN-07 | CI check |
| SC-25 | The unit installs in an empty carcass with screws only | [build-the-unit.feature](../../features/build-the-unit.feature) | `@manual` | IN-08 | Manual protocol on a prototype |
| SC-26 | The model builds and passes its checks for each cabinet of the range | [adapt-to-a-cabinet.feature](../../features/adapt-to-a-cabinet.feature) | `@automated` | K-10, IN-09, IN-12 | CI check |
| SC-27 | The real sheet thickness sets the joints | [adapt-to-a-cabinet.feature](../../features/adapt-to-a-cabinet.feature) | `@automated` | IN-09, R-12 | CI check |
| SC-28 | Each wear part is replaced on its own | [repair-and-take-apart.feature](../../features/repair-and-take-apart.feature) | `@manual` | K-07, IN-10 | Manual protocol on a prototype |
| SC-29 | The unit comes fully apart | [repair-and-take-apart.feature](../../features/repair-and-take-apart.feature) | `@manual` | IN-11 | Manual protocol on a prototype |
| SC-30 | Printed parts are closed meshes | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-12 | CI check |
| SC-31 | The bill of materials comes from the model | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-12 | CI check |
| SC-32 | Images and the animation are rendered | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-12, K-14 | CI check |
| SC-33 | The site shows the current release | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | K-14, IN-14 | CI check |
| SC-34 | Each release has an Open Know-How manifest | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-15 | CI check |
| SC-35 | Each release meets DIN SPEC 3105-1 | [check-and-publish.feature](../../features/check-and-publish.feature) | `@manual` | K-13, IN-15 | Review of the release against the checklist |
| SC-36 | Each cycle returns the empty places to their start | [bring-a-tray-to-the-front.feature](../../features/bring-a-tray-to-the-front.feature) | `@automated` | IN-02 | CI check |
| SC-37 | A parameter outside the range stops the build | [adapt-to-a-cabinet.feature](../../features/adapt-to-a-cabinet.feature) | `@automated` | IN-12 | CI check |
| SC-38 | Every printed part has its print file | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | IN-07, IN-12 | CI check |
| SC-39 | The prototype's closing gaps pass a 25 mm gauge | [move-safely.feature](../../features/move-safely.feature) | `@manual` | K-05, IN-13, R-13 | Manual protocol on a prototype |
| SC-40 | The tray calculation shows it carries the design load | [store-items.feature](../../features/store-items.feature) | `@automated` | K-04 | CI check |
| SC-41 | The 3D view keeps the shape of the model | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-14, R-11 | CI check |
| SC-42 | The carcass carries the loaded unit | [build-the-unit.feature](../../features/build-the-unit.feature) | `@manual` | IN-08, R-15 | Manual protocol on a prototype |
| SC-43 | Every file declares its licence | [check-and-publish.feature](../../features/check-and-publish.feature) | `@automated` | IN-15, R-19 | CI check |
| SC-44 | Every made part fits a reference machine | [build-the-unit.feature](../../features/build-the-unit.feature) | `@automated` | K-11 | CI check |
| SC-45 | The front tray and the handle are within seated reach | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@automated` | K-16, IN-16 | CI check |
| SC-46 | The front tray is shallow enough for a side reach | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@automated` | K-19, IN-16, R-25 | CI check |
| SC-47 | The handle works with a closed fist | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@manual` | K-17, IN-16, R-26 | Manual protocol on a prototype |
| SC-48 | The flap opens with a low force | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@manual` | K-18, IN-16 | Manual protocol on a prototype |
| SC-49 | A seated user brings a tray forward, loads, unloads and removes its mat from the side | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@manual` | IN-16, K-06 | Manual protocol on a prototype |
| SC-50 | The flap works with a closed fist | [use-the-unit-seated.feature](../../features/use-the-unit-seated.feature) | `@manual` | K-17, IN-16 | Manual protocol on a prototype |
| SC-51 | Nothing moves while the cabinet is open | [move-safely.feature](../../features/move-safely.feature) | `@manual` | IN-03, R-13 | Manual protocol on a prototype |

52 scenarios: 29 automated, 23 manual. IDs follow the order in which scenarios were written, not the file order; they are never renumbered.

Size-dependent automated scenarios, run by SC-26 for each of the three cabinets: SC-08, SC-09, SC-17, SC-30, SC-38, SC-44, SC-45 and SC-46. SC-11 checks the reference cabinet only, on which K-02 is defined; SC-27 and SC-37 vary their own parameter from the reference cabinet.

## Coverage

Every success criterion and in-scope capability of the framing, with the scenarios that cover it.

| ID | Covered by | Note |
| --- | --- | --- |
| K-01 | SC-03 |  |
| K-02 | SC-11 |  |
| K-03 | SC-04, SC-05 |  |
| K-04 | SC-12, SC-13, SC-40 | SC-40 is the calculation, SC-12 and SC-13 the load test |
| K-05 | SC-08, SC-39 | SC-08 on the model, SC-39 on the prototype |
| K-06 | SC-16, SC-49 |  |
| K-07 | SC-28 |  |
| K-08 | SC-21 |  |
| K-09 | SC-20 |  |
| K-10 | SC-26 |  |
| K-11 | SC-18, SC-44 |  |
| K-12 | SC-22 |  |
| K-13 | SC-35 |  |
| K-14 | SC-32, SC-33 | SC-32 renders the animation that SC-33 shows |
| K-15 | SC-23 |  |
| K-16 | SC-45 | |
| K-17 | SC-47, SC-50 | |
| K-18 | SC-48 | |
| K-19 | SC-46 | |
| IN-01 | SC-13, SC-52 | SC-13 checks the whole mechanism loaded, SC-52 that items stay in moving trays; every scenario uses it |
| IN-02 | SC-01, SC-02, SC-03, SC-04, SC-05, SC-36 |  |
| IN-03 | SC-06, SC-14, SC-51 |  |
| IN-04 | SC-15 |  |
| IN-05 | SC-07 |  |
| IN-06 | SC-16, SC-53 | SC-16 takes the mat out and back, SC-53 wipes the tray in place |
| IN-07 | SC-17, SC-19, SC-24, SC-38 |  |
| IN-08 | SC-25, SC-42 |  |
| IN-09 | SC-26, SC-27 |  |
| IN-10 | SC-28 |  |
| IN-11 | SC-29 |  |
| IN-12 | SC-08, SC-09, SC-17, SC-26, SC-30, SC-31, SC-32, SC-37, SC-38 |  |
| IN-13 | SC-10, SC-39 | The manual scenarios form the protocol; Step 3 writes it out |
| IN-14 | SC-33, SC-41 |  |
| IN-15 | SC-34, SC-35, SC-43 |  |
| IN-16 | SC-45, SC-46, SC-47, SC-48, SC-49, SC-50 | |

Risks whose mitigation is a check: R-01 (SC-09, SC-10); R-03 (SC-04); R-11 (SC-41); R-12 (SC-27); R-13 (SC-08, SC-39, SC-51); R-14 (SC-14); R-15 (SC-42); R-16 (SC-53); R-19 (SC-43); R-21 (SC-15); R-22 (SC-19); R-24 (SC-05, SC-06); R-25 (SC-46); R-26 (SC-47, SC-50).

## Open points

- Step 2 sets, as parameters: the reach zone of SC-08 ([R-13](../00-framing/risks.md#register)), the clearance of SC-27, and the material limits of SC-40.
- Step 3 (test strategy) sets the sampling of positions in SC-08 and SC-09, the nesting tool of SC-18, the tolerance of SC-41, and the protocol values of the manual scenarios: number of cycles (SC-10), load time (SC-12, SC-42), pull and push forces (SC-14).
- Accessibility: Step 2 makes the plinth height of [AS-07](../00-framing/scope.md#assumptions) a check parameter; SC-46 is met on the model since [D-15](../00-framing/scope.md#decisions) (255 mm, R-25); Step 3 sets the item of SC-49.
- The front is fixed with a top flap ([D-14](../00-framing/scope.md#decisions)); SC-15 checks it. The reach of R-25 is settled by [D-15](../00-framing/scope.md#decisions), with no margin.
- The drive runs in both directions: the maintainer decided it on 2026-12-26 (D-12); SC-02 checks it, and the load and jamming scenarios run in each direction.
