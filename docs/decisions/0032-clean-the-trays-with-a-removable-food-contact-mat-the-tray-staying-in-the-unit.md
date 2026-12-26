---
status: accepted
date: 2026-12-26
decision-makers: the maintainer
---

# Clean the trays with a removable food-contact mat, the tray staying in the unit

Proposed by Claude after the reviews of the first parts slice, and accepted by the maintainer on 2026-12-26 ([D-18](../00-framing/scope.md#decisions), the answer to [Q-12](../00-framing/scope.md#open-questions)). It changes the capability [IN-06](../00-framing/scope.md#in-scope) and the criterion [K-06](../00-framing/README.md#success-criteria).

The figures are in section 1 of the design study [tray-support.md](../02-design/tray-support.md). They were rechecked in [02-architecture-and-adr-0032](../reviews/02-architecture-and-adr-0032.md) and [02-architecture-and-adr-0032-r2](../reviews/02-architecture-and-adr-0032-r2.md).

## Context and problem statement

[IN-06](../00-framing/scope.md#in-scope) and [K-06](../00-framing/README.md#success-criteria) ask that a user removes a tray without tools to clean it, in at most 10 s each way. [SC-16](../01-scenarios/README.md#scenarios) tests this standing, and [SC-49](../01-scenarios/README.md#scenarios) tests it for a seated user from the side.

The review of ADR-0031 ([F1](../reviews/02-architecture-and-adr-0031.md)) found that, as the concept stands, a tray cannot come out at all without tools:

- **The lugs hold the tray in the strip.** Each tray's four lugs pass through its side walls and out through the guard to the pins ([ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md)). The side frames hang on the lugs, outboard of the guard ([ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md), [ADR-0031](0031-make-the-lugs-side-frames-and-transfer-rails-from-stock-steel-and-plywood.md)).
- **There is no room to free them.** A lug comes free only by a move across the width, or by a vertical move of 58 to 85 mm. Above the front top tray there are 29 mm, and beside it 25 mm.
- **The inside is narrowed.** The lugs' short legs stand 8 mm inside each side wall, the front ones down to 3 mm above the floor. Anything taller than 3 mm that is lifted out must pass within 312 mm.

What should the user take out to clean, and how?

## Decision drivers

- Cleaning without tools: [IN-06](../00-framing/scope.md#in-scope), [K-06](../00-framing/README.md#success-criteria), [SC-16](../01-scenarios/README.md#scenarios) and [SC-49](../01-scenarios/README.md#scenarios), in 10 s each way, seated users included ([IN-16](../00-framing/scope.md#in-scope))
- Usable volume: [K-02](../00-framing/README.md#success-criteria), 24.7 % today against 24 %
- Lifting items over the front: [SC-07](../01-scenarios/README.md#scenarios), with a 3 mm margin
- Safety and making:
  - [K-05](../00-framing/README.md#success-criteria): 25 mm gaps
  - [K-09](../00-framing/README.md#success-criteria): no glue
  - food contact
  - [K-11](../00-framing/README.md#success-criteria): the reference fablab's machines
  - [K-12](../00-framing/README.md#success-criteria): cost
- Supply and repair: catalogue or fablab-made parts only (the maintainer's constraint of 2026-12-26), available from more than one supplier, and replaceable by the user

## Considered options

- R6: a removable food-contact silicone mat, cut to size; the walls wiped in place
- R5: a removable rimmed polypropylene liner, laser-cut and folded
- R1: a removable bin
- R4: clean in place, and remove the tray with tools for repair only
- R2: a hooked tray that lifts a few mm and slides forward on grooves
- R3: a steel carrier with cross bars under the tray

## Decision outcome

Chosen option: **R6, a removable food-contact mat.**

**What the mat is.**
- A flat silicone mat about 1 mm thick, cut with scissors to about 326 × 197 mm.
- It comes from a roll sold for food contact, with a declaration to EU 1935/2004 ([S-87](../00-framing/risks.md#sources)). Two suppliers are listed.
- It covers the whole tray floor.

**How it comes out.**
- It slides out under the front legs, which stand 3 mm above the floor.
- It bends over the 15 mm front wall as it is pulled, at the open top place. Standing or seated, this is one movement.
- The user washes it in the sink. A spare mat can go in at once.

**The tray stays in the unit.**
- Its walls are wiped in place.
- A repairer takes it out with tools: the fixed front off, the lug screws out.
- Its lugs, side frames and any steel for the lug root ([tray-support.md](../02-design/tray-support.md), section 3) can then be bolted once and for all.

**What it costs.**
- It takes 1 of the 125.7 mm item height: K-02 goes from 24.7 % to about 24.5 %.
- Items are 124.7 mm high, and SC-07 keeps its 3 mm margin.

**The other options, as they compared:**
- R5 holds a small spill only with sealed corners. It costs either volume (K-02 at 22.6 % if items stand inside the rim) or SC-07's margin (a 10 mm front rim).
- R4 costs nothing, but nothing goes to the sink.
- R1 costs 2.2 to 2.7 points of K-02.

### Consequences

- **Good:**
  - K-02 stays met.
  - The mat is a catalogue part, cut with scissors: no machine time, no folding, no glue. The user can replace it.
  - The tray, its lugs and its side frames stay assembled. Nobody takes apart the guard, the fixed front or the lug fixings to clean.
  - The tray's structure can be made stiff with bolts and steel. Tipping and the lug root are then plain design questions for the parts slice ([tray-support.md](../02-design/tray-support.md), sections 2 and 3).
- **Bad:**
  - **IN-06 and K-06 change** ([D-18](../00-framing/scope.md#decisions)). IN-06 now reads "remove a tray's mat without tools to clean it, wipe the tray in place, and put the mat back". SC-16 and SC-49 test the mat.
    - SC-08 also traces to IN-06. Its rows for removing a tray are dropped, and with them its trace to IN-06; SC-53 now tests wiping the tray in place.
  - **A liquid spill is not held.** It runs to the mat's edges and is wiped from the tray floor and walls in place. [R-16](../00-framing/risks.md#register) (spills soak into the wood) then rests on the tray's washable finish, still to settle in Step 2, and no longer on taking the tray to the sink.
  - **The front wall is lower above the mat.** It holds 14 mm instead of 15 ([R-29](../00-framing/risks.md#register)).
  - **The K-02 margin is 0.5 point.** It is taken by the mat, so the thicker-wall option for the lug root (S4, −1.8 %) would bring K-02 to about 24.0 %, at the target's edge.
  - **Cost.** Six mats, and spares, add to K-12. A 1 mm silicone mat of this size weighs about 0.07 kg, within the tray mass of ADR-0030.
- **Neutral:**
  - ADR-0031's parts stay as they are. The lug screws become permanent, and the tray is still removable for repair, with the tools of [K-08](../00-framing/README.md#success-criteria).
  - The mat is bought and cut by hand, so it is no stock sheet for K-11's nesting count.

### Confirmation

- **Automated, in the next parts slice:**
  - the mat modelled, with a check that it passes under the front legs' 3 mm;
  - K-02 and SC-07 recomputed with it.
- **Before buying:** the food-contact declaration of the chosen roll obtained (R-33).
- **Manual:** a mat trial on the mock-up, timed out and back in at the open top place, standing and seated (SC-16, SC-49).

## Pros and cons of the options

### R6 (food-contact mat)

- Good, because it keeps K-02 however the volume is counted, it is a catalogue part with a food-contact declaration, and it comes out past the front legs in one pull
- Bad, because it does not hold a liquid spill, and the walls are wiped in place

### R5 (rimmed polypropylene liner)

- Good, because with sealed corners it would hold a small spill
- Bad, because of four costs:
  - it must stay within 311 mm to rise past the front legs, which leaves a 9.7 mm strip uncovered along each wall;
  - K-02 drops to 22.6 % if the items stand inside the rim;
  - a 10 mm front rim uses up SC-07's margin;
  - folding and clipping do not seal its corners, and the sheet of [S-86](../00-framing/risks.md#sources) has no food-contact declaration

### R1 (removable bin)

- Good, because the whole item space goes to the sink
- Bad, because of three costs:
  - it must pass between the front legs: −9.1 to −11.0 % of the volume (K-02 at 22.0 to 22.4 %), with items about 21 mm narrower;
  - its flat pattern (about 572 × 444 mm) is too big for the reference laser;
  - no gastronorm size fits 312 mm

### R4 (clean in place, tools for repair)

- Good, because it costs nothing
- Bad, because nothing can go to the sink

### R2 (hooked tray)

- Good, because the tray itself comes out, at about −1.8 % of the volume
- Bad, because of four costs:
  - the grooves weaken the walls;
  - the lug roots stay in plywood;
  - the side frames and lugs stay in the strip while the tray is out, loose unless a collar at the guard slot holds them;
  - only a mock-up can tell whether 10 s is reachable

### R3 (steel carrier with cross bars)

- Good, because the carrier carries the lugs' moments in steel
- Bad, because a cross bar stiff enough is 20 to 30 mm deep (K-02 at 18 to 21 %), and its drops would sit in the 25 mm gap

## More information

- Design study: [tray-support.md](../02-design/tray-support.md).
- ADR-0031 and the parts slice are corrected next, with the tray staying in the unit.
