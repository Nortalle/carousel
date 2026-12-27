# Review: source S-32 and the Schmid Peoplemover note in the concept study (framing)

- Date: 2026-12-27
- Reviewer: subagent, skill `framing`, with the `project-conventions`
  checklist for IDs, links and the changelog
- Inputs: the uncommitted diff of `docs/00-framing/risks.md` (new row S-32
  in the sources table), `docs/00-framing/concept-study.md` (new bullet "Up,
  across and down lift" under "Other mechanisms considered") and
  `CHANGELOG.md` (one line under "Added"); for checking: the rest of
  `risks.md`, `concept-study.md`, `glossary.md`, `docs/02-design/mechanism.md`,
  ADR-0020, `CLAUDE.md`, the `framing` and `project-conventions` skills, and
  `git log -S"S-32"`.
- Checks run: the three cited pages fetched on 2026-12-27
  (https://patents.google.com/patent/EP1051347B1/en,
  https://patents.google.com/patent/EP1051347A2/en,
  https://en.wikipedia.org/wiki/Schmid_Peoplemover); the German original and
  the machine translation of EP1051347B1 searched for the drive, the pivot,
  the stabilising device, the counterweight, the speed limiter and the brake
  catch; the EPO Register (application EP99908758) was tried but returned no
  usable page to an automated client, so the applicant and the legal status
  rest on Google Patents only; the ID history checked with
  `git log -S"S-32"`; the new link targets checked; `git diff --check`
  clean.
- Verdict: **approved with corrections**. Every date, the inventor, the
  number of installations, the drive, the pivoted cabin and the speed limiter
  with its brake catch match the sources. S-32 is a free number in the "other
  mechanisms" block and the header sentence still holds. Five minor
  findings: the stabilising carriage and the counterweight are described a
  little beyond what the patent says (F1, F2); "publishes the whole device"
  and the unhedged "now expired" overstate it (F3); the relevance to the
  chosen mechanism is stated as "the paternoster's transfers", whereas the
  Peoplemover solves what the glossary calls a tray turn, which the chosen
  stepwise paternoster does not have (F4); "applicant Emil Schmid" is not
  shown as such on the cited pages (F5).

## Checks run

1. Bibliographic data, from both Google Patents pages: application
   EP99908758A, filed 1999-02-01, priority date 1998-02-01 (German
   applications DE19806802 of 1998-02-18 and DE19827037 of 1998-06-17
   claimed); EP1051347A2 published 2000-11-15; EP1051347B1 published, and
   the grant recorded, 2002-12-04; inventor Emil Schmid; current and
   original assignee "Individual"; status "Expired - Lifetime", anticipated
   expiration 2019-02-01, with Google's disclaimer that the status is an
   assumption, not a legal conclusion. Family: WO1999038790A2
   (PCT/DE1999/000270), DE19827037A1, ES2189396T3. All dates in S-32 match;
   2019-02-01 is 20 years from the filing date.
2. Wikipedia: invented by Emil Schmid, built by Schmid-Maschinenbau
   (Sonnenbühl); three installations: Pfullingen (2001, over road B 313,
   stopped 2009), Altbach (2006, railway station), Berlin-Rummelsburg
   Betriebsbahnhof (2007, over railways). "Germany, three built from 2001"
   and "crosses a railway or a road" hold. The page says nothing of the
   drive or the patent, so every technical statement rests on the patent.
3. Drive, B1 description and claims: "zwei Synchronantriebe 40, die auf dem
   Dach der Kabine 21 … montiert sind": two gears 42 fixed at both ends of
   one continuous rigid drive shaft 44, mounted on the cabin roof in
   plummer blocks, mesh "nach Art einer Triebstockverzahnung" with fixed
   roller-bolt rails ("Rollenbolzenschienen") 73 and 74 on both sides of the
   track; carriages 41 on angle rails hold each gear in mesh. A second
   embodiment adds a second pair at the cabin floor. Matches "two
   synchronised gears on one shaft … on roller-bolt rails along both sides
   of the track"; the gears mesh with the bolts rather than roll on the
   rails (wording only, see F1).
4. Pivot, claim 1: the unit is supported on fixed rails "pivotally about a
   pivot axis extending perpendicularly to the path and rigidly associated
   with the transporting unit" and "positively held in a substantially
   vertical position by at least one stabilising system". With the drive
   shaft on the roof, "it hangs pivoted from them" is fair.
5. Stabilisation: the stabilising device 60 keeps the cabin "während der
   gesamten Fahrt" in a stable position: support arms 61 with rollers 62
   above the cabin run in a U-rail 69 along the horizontal truss ("damit die
   Kabine nicht wie bei einer Seilbahn schaukeln kann"); at the change to
   vertical travel the arms enter a C-shaped rail profile 94, 96 carried by
   the stabilising carriage 80, which then moves vertically in the tower.
   See F1.
6. Counterweight: steel ropes 113 from the support frame 120 (on the C-rail
   of the stabilising carriage) over fixed pulleys 92 carry counterweight 8,
   which "wie bei einem herkömmlichen Aufzug das Gewicht der Kabine
   ausgleicht" and keeps the stabilising carriage at its top position when
   the rollers have left the C-rail. See F2.
7. Speed limiter: speed limiter 400 with a safety switch above the
   stabilising carriage; brake catch ("Bremsfangvorrichtung") 430 on the
   stabilising carriage with catch lever 432, tripped by rope 410 when the
   cabin exceeds a set vertical speed, pressing brake pads 446 on a guide
   rail; the switch also stops or brakes the drive motor. Matches "a speed
   limiter trips a brake catch".
8. ID: `git log -S"S-32"` finds the string only in the first framing review
   (commit 905a47b), which lists S-32 to S-39 as unused gaps. S-32 was
   never used, lies in the S-30 to S-39 "other mechanisms" block, and after
   it the remaining gaps are still unused, so the header sentence ("missing
   numbers were never used") holds. The row sits in ID order.
9. Links and format: `[S-32](risks.md#sources)` resolves to the "Sources"
   heading; the row uses bare URLs, as the other rows do, and states its own
   check date, as the header asks for dates other than 2026-12-25. The
   CHANGELOG line is under "Unreleased", "Added". All text is English.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | framing B6 | Minor | `concept-study.md`, bullet "Up, across and down lift" ("a stabilising carriage with guide rollers keeps it level through the curves") | In the patent the cabin is held upright over the whole trip by a stabilising device: support arms with rollers above the cabin, running in a rail along the crossing and, at the change to vertical travel, entering a C-shaped rail on a stabilising carriage that moves up and down the tower. The sentence merges the two and places the carriage in the curves only. Lowered from major: it changes no decision. Also, the gears mesh with the roller bolts rather than roll on the rails. | "…two synchronised gears on one shaft that mesh with roller-bolt rails along both sides of the track; it hangs from that shaft, free to pivot, and rollers on arms above it, guided by rails and, in the towers, by a stabilising carriage, hold it upright so it cannot swing;" |
| F2 | framing B6 | Minor | Same bullet ("a counterweight carries most of its weight") | The patent says the counterweight balances the cabin's weight as in an ordinary lift, through the stabilising carriage, so on the vertical runs; "most of its weight" is not in the source. | "a counterweight balances it on the vertical runs, as in a lift," |
| F3 | framing B6 | Minor | Same bullet ("its patent is not an open design, but the patent, now expired, publishes the whole device"); `CHANGELOG.md` ("its expired patent") | "Not an open design" answers the maintainer's question fairly. But a patent discloses the claimed invention and its embodiments (drive, stabilisation, chord-error correction of the curved rails, safety gear), not the whole built device (controls, doors, structure, as-built changes), so "the whole device" overstates it. "Now expired" is stated flatly in the concept study and the changelog, while S-32 rightly says the status is Google's assumption. | "Its design is not open source, but its patent, expired according to Google Patents, describes the mechanism in detail, with drawings." In the changelog: "its patent EP1051347 (expired according to Google Patents)". |
| F4 | framing B4, M1 | Minor | Same bullet, last sentence ("prior art for keeping a load level through a change of direction, the problem of the paternoster's transfers"); `CHANGELOG.md` | In the glossary, a **transfer** moves a tray across between the columns, and a **tray turn** is where a tray changes direction on a loop. The Peoplemover keeps a hung load upright through a continuous change of direction: a tray turn, as in the continuous paternosters of the spike (the glossary's hanger, the rocking found in T-17). The chosen stepwise paternoster (ADR-0020) has no tray turn: its transfers hand a tray from column pins to transfer forks at rest, with the tray level by construction (two lugs a side, the top lug rail of ADR-0028). So the sentence ties it to the wrong part of the mechanism. What does carry over to the chosen mechanism is narrower: a double-sided pin-rack drive kept in step by one rigid shaft (like the cross shaft of `mechanism.md`), and guides that stop a hung load from swinging (the tray's roll at the top transfer, ADR-0034). | "It is noted as prior art for a hung load kept upright through a tray turn, the problem of the continuous paternosters of the spike; the chosen stepwise paternoster has no tray turn, and what may carry over to it is the pin-rack drive kept in step by one rigid shaft and the guides against swinging ([S-32](risks.md#sources))." Add "Not a candidate." for consistency with the other bullets, which each end with a verdict. Adjust the changelog line the same way. |
| F5 | framing B6 | Minor | `risks.md`, row S-32 ("inventor and applicant Emil Schmid") | Both cited pages name Emil Schmid as inventor and give the assignee as "Individual"; neither names him as applicant. He very likely was (the EPO Register would show it, but it could not be read here). Lowered from major: it affects no decision. | "inventor Emil Schmid, filed as an individual", or check the EPO Register (EP99908758) and cite it. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 five files and links | pass | Unchanged; the new link targets resolve |
| B2 goals, scope, criteria | n/a | Not touched |
| B3 criteria measurable | n/a | Not touched |
| B4 no contradiction | pass, with F4 | R-20 ("no product with a … tray loop … found") still holds: the Peoplemover carries one cabin, not a tray loop. F4 is a misplaced relevance, not a contradiction |
| B5 blocking questions in the spike | n/a | Not touched |
| B6 facts cite a dated source | pass, with F1, F2, F3, F5 | Ten statements checked against the sources (checks 1 to 7); all dated 2026-12-27 |
| B7 provisional list and licence ADRs | n/a | Not touched |
| M1 glossary | pass, with F4 | "Transfer" is used where the glossary term for the problem is "tray turn"; "level" as an adjective is used as elsewhere in the framing |
| M2 to M6, M8 to M11 | n/a | Not touched |
| M7 concept study | pass | The bullet is context, not a candidate; the comparison and the recommendation are unchanged |
| m1 vision and users | n/a | Not touched |
| m2 IDs | pass | S-32 is a free number in its block, never used before (check 8); the cross-file reference is a link |
| m3 standards placed | n/a | Not touched |
| m4 "Checks run" line | pass | In this report |
| Conventions B1 English | pass | |
| Conventions M5 changelog | pass | One line under "Added"; wording follows F3 and F4 |
| Conventions m1 relative links | pass | `risks.md#sources` |
| Conventions m4 `.editorconfig` | pass | `git diff --check` clean |

## Notes outside the checklist

- The maintainer came to this through Tom Scott's video ("I thought the
  Schmid Peoplemover was impossible", 2021, Amazing Places series); it is
  not cited. If the maintainer's "add it as a source" meant the video, add
  its YouTube URL to S-32 after checking it on the channel (secondary pages
  disagree on whether it shows Altbach or Berlin-Rummelsburg).
- Wikipedia says the Pfullingen unit stopped in 2009; "three built from
  2001" is right, and "two still running" could be added if useful.
- Placement: the "Other mechanisms considered" section and the S-30 to S-39
  block are a reasonable home for a source the maintainer asked to keep.
  Since its useful lessons are design details (F4), a one-line pointer from
  `docs/02-design/mechanism.md` (drive in step, roll of the tray at the top
  transfer) would let Step 2 find it; not required.
- The patent has 31 claims and also covers the chord-error correction of
  the curved roller-bolt rails; nothing in the deliverable depends on it.

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | The note now says that rollers on arms above the cabin hold it upright all the way, in a rail along the crossing and in a C-rail on the stabilising carriage in the towers, and that the gears mesh with the roller-bolt rails. |
| F2 | "A counterweight balances it on the vertical runs, as in an ordinary lift." |
| F3 | Reworded as proposed: "Its design is not open source, but its patent, expired according to Google Patents, describes the mechanism in detail, with drawings." The CHANGELOG line hedges the expiry too. |
| F4 | The relevance is now a tray turn, which the chosen paternoster does not have; what may carry over is the pin-rack drive kept in step by one rigid shaft and the guides against a hung load's swing. The bullet ends with "Not a candidate." |
| F5 | "inventor Emil Schmid (applicant listed as an individual)", with the priority date. |
| Notes | Tom Scott's video is not cited: the maintainer asked for the Peoplemover as a source, and the patent and Wikipedia carry the facts used. No pointer is added to mechanism.md. |
