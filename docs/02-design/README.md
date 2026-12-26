# Step 2: Design

The design of the mechanism chosen in
[ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md),
traced to the [scenarios](../01-scenarios/README.md).

| Document | Content | Status |
| --- | --- | --- |
| [mechanism.md](mechanism.md) | Functions F1 to F6, their options and recommendations | Open choices for the maintainer |

## Decided

- F3 sequencing: selector lever ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md))
- F4 holding: self-locking worm gear ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)); K-01 about 60 s ([D-13](../00-framing/scope.md#decisions), to confirm)

## Open choices

| Choice | Recommendation | Leads to |
| --- | --- | --- |
| F1: column step | Chain or belt loops with support pins and vertical guides ([Q-09](../00-framing/scope.md#open-questions)) | ADR, after the 2D model |
| F2: transfers | Loop with pushing dogs | ADR, after the 2D model |
| F5: front | The front top tray as a drawer on rolling runners, with an interlock ([Q-03](../00-framing/scope.md#open-questions)) | ADR |
| F6: guarding | Fixed guards and the front interlock | ADR |

Parts (`P-xx`), bought items (`H-xx`), parameters and assemblies get their
documents once the functions are decided by ADRs.
