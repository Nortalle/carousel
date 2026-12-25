# Review: feasibility spike, trial T-17 (feasibility-spike)

- Date: 2026-12-26
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: the uncommitted addition of T-17 (`git diff`): `docs/00-framing/spike.md`,
  `docs/00-framing/risks.md`, `docs/00-framing/concept-study.md`, `CHANGELOG.md`
  and the new `docs/00-framing/spike/t17-rounded-rectangle.csv`;
  `spike/pat_rr.py`, `spike/pat.py`, `spike/pat-rr-results.csv` and
  `spike/README.md` at `87d0fa8` (`git show`), which `spike/mechanism` and
  `spike-mechanism-final` point to locally and on `origin` (`git ls-remote`);
  the cited page https://www.vecoteas.fr/paternoster.html; read against
  `.claude/skills/feasibility-spike/SKILL.md`. Only T-17 is reviewed.
- Checks run:
  - No full search re-run (about 15 minutes), as the brief asked.
  - Targeted run in the `spike-model` image (`python -I`, `pat_rr.py` from
    `87d0fa8`, chain 20 mm) on the two reported layouts:
    10 mm gap, n 3, loop 270 × 440, r 40, d 230, H 220: `coarse_fail` False,
    `min_distance` 10.0 mm, volume 32.51 %; tray to tray at 1 mm steps over
    one pitch: 11.7 mm (the 10.0 mm is the floor and wall clearance, which
    the placement z0 = gap + H and Wl + d = 500 = 520 − 2 × 10 make exact).
    25 mm gap, n 2, loop 250 × 340, r 30, d 220, H 290: `coarse_fail` False,
    `min_distance` 25.0 mm, volume 25.81 %; tray to tray at 1 mm: 28.4 mm.
  - Hand check of the volume formula, inner width 564 − 2 × (chain + gap) − 18,
    inner depth d − 18, item height H − 9, over 564 × 520 × 684 = 200.60 dm³:
    3 × 486 × 212 × 211 = 65.22 dm³ = 32.5 %; 3 × 446 × 212 × 211 =
    59.85 dm³ = 29.8 %; 2 × 456 × 202 × 281 = 51.77 dm³ = 25.8 %;
    2 × 416 × 202 × 281 = 47.23 dm³ = 23.5 %. All match the evidence.
  - Code read: `loop()` is continuous at the eight segment joints and has
    the stated perimeter; the tray envelope is centred on the reference
    point, which is the midpoint of the two pins, so it models a translating
    tray correctly. Sampling (at most 5 mm, at least 360 per loop) is that of
    T-13 (`pat.py`), as the plan says.
  - Quick bounds, each shown to discard only real failures: 2r ≤ min(Wl, Hl)
    is the shape; Wl + d ≤ 520 − 2 gap and Hl + H ≤ 684 − 2 gap are the fit
    with the loop centred in depth and the lowest tray one gap above the
    floor; Wl < d + gap (and Hl < H + gap) fail always, because the height
    difference z(s + p) − z(s) of two trays is continuous with zero mean, so
    they are at the same height at some time, and then their horizontal
    distance is at most Wl; pitch ≥ min(d, H) + gap because the chord between
    two adjacent pivots is at most the pitch; a straight run at least one
    pitch long holds two trays on it at some time, so it needs pitch ≥ d +
    gap (top and bottom runs) or H + gap (columns).
  - Pre-check: its 48 positions cover one pitch, which is the period of the
    configuration; its distance formula is exact for two equal axis-aligned
    boxes; it uses the same threshold. A failure there is a failure of the
    full check.
  - The evidence file equals `spike/pat-rr-results.csv` at `87d0fa8` plus its
    header line. Every figure in the Summary, the Results, the Proposals,
    `risks.md` and `concept-study.md` matches it (margin 32.5 − 50 =
    −17.5 points; 32.5 − 29.2 = 3.3 points over T-16).
  - Sprockets: pitch radius 8 / (2 sin(180°/N)) is 29.4 mm at 23 teeth and
    39.5 mm at 31 teeth: the "23–31 teeth" claim holds.
  - Depth: the two pivot loops of the diagonal case are the reference loop
    shifted by ± d/2; their outer pitch lines are 10 mm from the front and
    the back (520 − 270 − 230 = 20); the chain plates (about 3.5 mm beyond
    the pitch line for 8 mm pitch) and the sprockets (inside the loop) fit,
    in the side strips where no tray passes.
  - Rigidity of the diagonal attachment worked out by statics (F1).
  - Free core inside the loop: the largest distance from a fixed point to
    every tray over the cycle (2 mm steps), computed for both layouts (F3).
  - Source: the page says the cabins hang from two chains driven by toothed
    pulleys; it says nothing on where the chains attach or on guide rails.
    The report's citation and its dating are right.
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B3 (physical claim), M2 | major | `spike.md` Summary T-17 ("the trays stay level by construction"), Results T-17 first paragraph and last bullet, Proposals option 4 ("level by construction"), "Updates to the framing" R-01; `risks.md` R-01 ("which hanging them at diagonal corners on two offset loops provides") and R-02; `concept-study.md` ("keeps them level") | Two offset loops keep the tray from **pitching** (rotating about the width axis): its two pins are at different depths, so the tray translates. They do not hold its **roll about the diagonal** through the two pins. Forces at the two pins have no moment about that line, so an off-centre load must be carried as a bending moment about the depth axis at each pin, M = m g e / sin α, with α the angle of the diagonal to the width (pins about 544 mm apart across, 230 mm in depth: sin α ≈ 0.39). 10 kg in a free quadrant (front left, e ≈ 102 mm) gives about 26 N·m in total, 13 N·m a pin; a 1 kg jar at a free corner (e ≈ 192 mm) about 5 N·m. That moment goes into the chain as lateral bending (columns) or torsion (top and bottom runs), which a roller chain hardly resists: the chain needs a guide channel along the whole loop, corners included, and the attachments must be rigid, or the tray needs its own guide. The report mentions only the stiffness of "the pins and lugs". The four-pivot case (40 mm, 29.8 % / 23.5 %) hangs the tray at four corners and needs no moment at the pins. The cited page does not say whether building paternoster cabins are also guided by rails. | Replace "level by construction" by "kept from pitching by construction; roll about the diagonal needs moment-carrying attachments and chains guided over the whole loop, about 26 N·m for 10 kg in a free quadrant"; in R-01 write "which two offset loops provide for pitch (T-17), roll needing guided chains or four pins". In Proposals option 4 give both cases: 32.5 % / 25.8 % with one chain a side if a guided chain fits in the 20 mm strip, 29.8 % / 23.5 % with four pins; K-02 then about 23–25 %. |
| F2  | M2 | minor | `spike.md` Results T-17, "Not modelled" | Missing at the corners and straight runs: (a) the top and bottom runs are horizontal, so the tray load (about 59 N a pin) acts across the chain; a free 190 mm span would sag, so these runs need a support rail (also needed for F1); (b) a loop on four sprockets needs a tensioner; (c) the tray translates around a 30–40 mm radius, so at 0.2 m/s it meets v²/r ≈ 1.0–1.3 m/s² (0.1–0.14 g) applied at once at the start of each turn, about four times the stadium of T-13 with R 135–150 mm. None changes the volume, but they belong to the list. | Add to "Not modelled": "support rails on the horizontal runs and a tensioner on each loop; about 0.13 g sideways at 0.2 m/s in the turns, applied suddenly". |
| F3  | M2 | minor | `spike.md` Results T-17 last bullet ("no cross shaft where the trays sweep"); Proposals option 4 ("without a cross shaft") | Not true for the 10 mm layout. A fixed point at the centre of the loop in depth, about 40 mm above the bottom run, stays 19 mm from every tray over the cycle (targeted run, 2 mm steps): a fixed shaft up to about 18 mm in diameter can cross the whole width there with the 10 mm gap. Linking it to a corner sprocket would take room in the side strips, so it may cost the 20 mm saved by the diagonal attachment. In the 25 mm layout no such place exists (13 mm at best). | Write "a cross shaft of up to about 18 mm fits at the centre of the 10 mm layout's loop, but its drive to the chains takes room in the side strips; none fits with 25 mm gaps"; keep the synchronisation as a Step 2 problem. |
| F4  | M2 | minor | `spike.md` Plan T-17 ("from 30 mm up to the stadium of T-13"), Results T-17 ("the best loops have small corner radii (30–40 mm)") | The grid is r 30–130 mm and loop width 160–360 mm, so stadia wider than 260 mm, among them T-16's best (R 150, width 300), are not searched, and the 25 mm best sits on the lower edge r = 30. The conclusion holds (the best are far from the stadium), but the grid limits are not stated. No 10 % sensitivity case or sentence is given, unlike T-16. | Write "r from 30 to 130 mm (the stadium only up to 260 mm loop width); r = 30 is the smallest searched, which a 23-tooth sprocket sets"; add "no 10 % sensitivity run; by T-13's scaling about ±3 points, far from 50 %". |
| F5  | wording | minor | `spike.md` Results heading "T-17, four-pivot paternoster…"; first line of `t17-rounded-rectangle.csv` ("four pivots per tray"); `pat_rr.py` docstring and `spike/README.md` at `87d0fa8` | The preferred case has two pivots per tray (one a side, diagonal); "four-pivot" names only the 40 mm case. The evidence header explains the blocks, but its first phrase contradicts the second block. | Heading: "T-17, paternoster on a rounded-rectangle loop with two offset loops (B)"; header: "two or four pivots per tray (two offset loops a side, or one a side with diagonal attachment)". Leave the spike branch as is, or note the docstring's scope in the Results. |
| F6  | M4 | minor | `spike.md` "Updates to the framing", concept-study bullet | It still gives "B 20–25 %" from T-03, T-13 and T-14, while `concept-study.md` now gives 20–33 % for the continuous paternoster (T-16, T-17). | Write "B 20–33 % continuous (T-13, T-16, T-17)" and list the T-17 sentence of the concept study. |

Pass for the other items read: B4 (evidence on `main` equals the output at
`87d0fa8`, reachable from `spike-mechanism-final`; the targeted run gives the
reported layouts and volumes; dated source), B5 (no spike branch merged), M6
(header line present, no render committed), M7, m1, m2, and the paragraph
under the plan (row written after the run, T-13's criterion). The code
computes what the report says: the loop function, the quick bounds and the
48-position pre-check discard only layouts that really fail, the full check
is T-13's, and the volume formula matches the hand check. Both offset side
loops fit the 520 mm depth with their sprockets.
