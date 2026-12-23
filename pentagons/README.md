# Pentagon coherence for four registered handoffs

Suppose a parcel passes through five registrations. We can compose the four handoffs in five different ways. [Three-handoff associativity](../associations/README.md) lets us move between adjacent groupings. This experiment compares **two whole sequences of those moves**. It keeps the comparison to the direct lift, the carried row and the receipt indexed by the delivery identity.

## Try it

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH` and run from the repository root. The inputs are synthetic. The commands work offline and require no model.

```sh
langc run pentagons.lang prove pentagons/shared.json
langc run pentagons.lang prove pentagons/shared.json --errand 0
langc run pentagons.lang prove pentagons/shared.json --rzk
langc run pentagons.lang prove pentagons/shared.json --bundle
```

In the [report](result.json), route 0 follows D-01 → S-A1 → S-C1 → S-E1 → S-F1. Call its four relays `p = 0`, `q = 2`, `r = 5` and `s = 7`. A pair means paste its left member before its right member.

```mermaid
flowchart LR
    L["(((p · q) · r) · s)"] --> B["((p · q) · (r · s))"]
    B --> R["(p · (q · (r · s)))"]
    L --> M["((p · (q · r)) · s)"]
    M --> N["(p · ((q · r) · s))"]
    N --> R
```

The short side uses the associator on `(p · q), r, s` and then on `p, q, (r · s)`. The long side reassociates the prefix, moves the middle pair, then reassociates the suffix. Both keep the four leaves in order. The JSON lists the **vertices** visited, so `twoSteps` has three trees and `threeSteps` has four.

| Registration | Frame | Names in that frame | Disclosure levels |
|---|---|---|---|
| D-01 | abc | Nora, Theo, Paz | full, initials, omit |
| S-A1 | bac | Theo, Nora, Paz | initials, full, omit |
| S-C1 | bca | Paz, Nora, Theo | omit, full, initials |
| S-E1 | acb | Nora, Paz, Theo | full, omit, initials |
| S-F1 | cab | Theo, Paz, Nora | initials, omit, full |

Read the frames in `journey.journeys[0]` and the leaf numbers in `pentagons[0]`. The handoffs change the order of the row. Reassociating the handoffs changes the proof of the transport. The receipt R-98 stays attached to the same completed event D-8 for parcel P-7.

## What Errand proves

1. [The shape](../pentagon-shape.lang) fixes all five composites of arbitrary composable paths in a type `X`. Each side uses [the existing associator](../associator.lang). The generic theorem `pentagon` in [pentagon.lang](../pentagon.lang) constructs a path between those **specified** paths of paths. Its type, with common arguments suppressed, is

   ```text
   Path (Path (Path X a e) leftFour rightFour) twoSteps threeSteps
   ```

2. The proof lifts the four edges to [`To X e`](../pentagon-projection.lang), the type of points equipped with a path to the last vertex. Each pair contracts to `(e, refl)` using its own path. `fillCube` uses this contraction on six prescribed faces. Projection forgets the extra paths to `e` and recovers the original pentagon. This requires no uniqueness assumption for paths in `X`.
3. In a delivery, a [`Joined` arrow](../journey-edge.lang) already consists of a passage and its comparison to the direct lift. [`rotateJoined`](../pentagon-turn.lang) carries the earlier `rebracket` and `comparisonLaw` together. [`twice` and `thrice`](../pentagon-rotation.lang) apply it to the same five groupings. The [boundary law](../pentagon-boundary-laws.lang) identifies the two traversals with the generic ones when the arrows are ordinary paths. [`joinedTours`](../pentagon-edges.lang) exposes both delivery traversals and their equality as functions of four arrows.
4. [`joinedPentagon`](../pentagon-joined.lang) fills the square in the space of passages equipped with comparisons. [`underlying` and `comparisons`](../pentagon-fields.lang) project its two components. The dependent cube varies the choice of traversal, progress along that traversal and progress towards the direct lift. Reading the section `carried` gives a dependent path of rows with their indexed receipts at each point. [`routeBoundary`](../pentagon-delivery.lang) packages the diagram with the certificate function and a law that recovers the original square.
5. In [route-0.lang](route-0.lang), `regroup0` receives four legs at the declared registrations. `certified0` uses the actual delivery tag and final row. The [action program](actions.lang) checks every route against the requested permutation and evaluates the names, disclosure settings and receipt. The [registered adapter](../journeys/registered.lang) ties the abstract slot operation to the pilot's slot equivalences.

The generic and delivery proofs share a boundary construction. They do not assert uniqueness of higher fillers or identify their interiors. The proofs concern the supplied registrations and field maps. They give no guarantee that a natural-language prediction is correct.

## What Rzk proves

Read [the template](../pentagon.rzk.in) and [the instantiated program](shared.rzk). A `Quad` has two fixed, overlapping three-handoff cells. They share the panel for `q, r`. The faces at `j = 1`, `m = 1` and `l = 1` supply the rotations for both edges of the short side and the middle edge of the long side. Pasting the prefix rotation with `s` and the suffix rotation with `p` supplies the other two. `CellAt` and `QuadAt` retain the ordered interior frames.

`Splice` requires an explicit pasting square. `Pentagon` retains all five turns, the three pastings, the path between the resulting sides, and a dependent comparison of their comparisons to one destination. In `walk-four` a line of compatible fillers can move that destination. For the concrete route, `close-four` uses the canonical filler and a constant line. The five composite legs reduce to the same corner of this filler. In `coherence-0`, the five named trees must have the required boundaries and the destination comes from `agrees-0`.

This is a directed proof for the supplied compatible panels and cells. It does not give general composition of arbitrary directed paths. Rzk and Errand check separate constructions.

## Input and verification

[shared.json](shared.json) combines the existing action plan, branch registry and role charts as `plan`, `registry` and `charts`. The first argument after `prove` is a file or `-` for standard input.

| Output selection | Successful output |
|---|---|
| No flag | A `route-pentagon-result-v1` report with the full journey evidence and one pentagon per eligible route |
| `--errand N` or `--source N` | A standalone checked source for the original zero-based route number |
| `--rzk` | One checked Rzk program covering the graph |
| `--bundle` | A `route-pentagon-bundle-v1` object with `result`, `checkedBy`, `genericErrand`, `actionErrand`, `pilotErrand`, `errand` and `rzk` |

The array `errand` pairs each eligible `route` with its `source`. The generic theorem and the individual route certificates check as separate programs so each fits the compiler's arena. Every successful output requires all checks, even for a single route.

This command allows at most four handoffs per route, two successors per registration, 30 distinct relays and 31 visited registrations. The other commands retain their previous limits. Every visited registration needs a chart and every real handoff needs one relay declaration. Only routes with exactly four handoffs receive pentagons. In [unequal.json](unequal.json), route 0 takes one handoff, so the sole pentagon keeps number 1.

```sh
langc run pentagons.lang prove pentagons/unequal.json --errand 1
langc run pentagons.lang prove pentagons/compensated.json --source 0
```

The second command abstains. [The changed packet](compensated.json) still produces `cab` at the destination, but the route through S-D1 reaches `bca` where the chart requires `cba`. Route 0 bypasses S-D1 and still cannot be exported. A different negative test changes just the prefix cell of `coherence-0` from `order-3` to the parallel branch's `order-4`. Both external displays remain unchanged. Rzk rejects the substituted `CellAt`.

Usage errors exit 1. Selectors are canonical decimal numbers from 0 through 15. An ineligible route, no four-handoff route or inconsistent evidence exits 2. Invalid packets and coverage errors exit 3. Checker failures exit 4. On failure, the command writes a diagnostic to standard error and leaves standard output empty.

## Proof sizes

The [study](../pentagon-study.lang) measures fresh checked bundles. [The audit](../pentagon-audit.lang) independently rebuilds the trees, checks the registrations and action code of every leaf against the relay table, and replays the fields at every visited stop, including those on shorter routes. [Recorded sizes](study.json) are UTF-8 bytes. Bundle sizes include all shared sources, JSON escaping and the final newline.

| Synthetic graph | Routes | Relays | Pentagons | Errand per eligible route | Rzk total | Bundle |
|---|---:|---:|---:|---:|---:|---:|
| Mixed lengths | 2 | 5 | 1 | 91,045 | 39,227 | 281,225 |
| Shared suffix | 3 | 8 | 3 | 91,045 | 54,736 | 487,749 |
| Full binary tree | 16 | 30 | 16 | 93,431 to 93,506 | 198,381 | 1,982,979 |

The last graph uses long identifiers. Its route sources repeat the proof library for standalone checking. The measurements describe proof size only. They do not measure retrieval quality or inference latency.

```sh
langc run pentagon-examples.lang sixteen | langc run pentagons.lang prove - --source 15
langc run pentagon-study.lang study
langc check --json pentagons/generic.lang
langc check --json pentagons/route-0.lang
rzk typecheck --json pentagons/shared.rzk
```

## Reproduce the checks

```sh
langc check --json pentagon-boundary-laws.lang
langc check --json pentagon-edges.lang
langc check --json pentagon-plan-laws.lang
langc check --json pentagon-admit-laws.lang
langc check --json pentagon-io-laws.lang
langc run pentagon-tests.lang checks
langc run pentagon-tests.lang inputs
langc run pentagon-targets.lang checks
langc run pentagon-mutations.lang checks
langc run pentagon-tests.lang snapshots
```

These five suites run 65 checks. They include all six target permutations, reversed declaration order, a conflicting last branch and exact reproduction of the tracked outputs. The [17 proof mutations](../pentagon-mutations.lang) require specific diagnostics from the two checkers.

## Next experiment

**Unit and triangle coherence.** Construct the left and right unit paths for a certified identity step at one registration. For two handoffs separated by that step, compare removing it directly with reassociating first and then removing it. Carry the row, receipt and direct comparison through the triangle. As a negative control, retain a real handoff between distinct registrations even when its permutation happens to be `abc`.
