# Associativity of three registered handoffs

On route 0 a delivery travels S → D → X → Z. We can join S → D to D → X first, or join D → X to X → Z first. Either way the same three registrations of handoffs supply the evidence. Does the field move consistently when we switch between the two groupings?

The pilot checks two things. There is a path between the two composites. There is also a dependent square between their comparisons to the direct S → Z lift. The square keeps the direct lift fixed and carries a field and an identity-indexed receipt. Agreement of the final display alone would leave this second question open.

## Run it offline

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH` and run from the repository root. All examples use synthetic data. No model, training or network connection is needed.

```sh
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json --errand 0
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json --rzk
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json --bundle
```

The [result](result.json) keeps the entire [journey report](../journeys/README.md#input-and-output) in `journey`. Each entry in `associations` names an original zero-based route index in `journey.action.paths`. The leaves in both trees index `journey.action.relays`. The numbers name handoffs, so different routes can share a leaf.

| Route | Registrations | Left | Right | Errand proof |
| --- | --- | --- | --- | --- |
| 0 | S → D → X → Z | `[[0,2],5]` | `[0,[2,5]]` | [route-0.lang](route-0.lang) |
| 1 | S → D → Y → Z | `[[0,3],6]` | `[0,[3,6]]` | [route-1.lang](route-1.lang) |
| 2 | S → H → X → Z | `[[1,4],5]` | `[1,[4,5]]` | [route-2.lang](route-2.lang) |

For example, relay 2 on route 0 is D → X with action `cba`. Its neighbors are `bac` and `bca`. Both groupings have requested action `cab` and use receipt `R-A11`. The [independent audit](../association-audit.lang) checks both trees against the full registrations and action codes, including their order.

### Output and refusal rules

- With no flag, the command writes a `route-association-result-v1` report. `--errand N` and `--source N` select one standalone Errand proof using the original route index. `--rzk` emits [one directed program](three.rzk) covering the graph.
- `--bundle` writes a `route-association-bundle-v1` object with `result`, `checkedBy`, `errand` (one `route` and `source` per eligible route), `rzk`, `journeyErrand`, `actionErrand` and `pilotErrand`. The last three are the original [journey](../journeys/three.lang), [action](../actions/three.lang) and [concrete specialization](../journeys/registered.lang) for this example. Keep them with the route proofs. Separate checks keep the largest graph within the pinned compiler's memory limit.
- All routes must pass the existing action, receipt and chart checks. Only three-handoff routes have two groupings. Shorter routes remain in `journey` and receive no extra legs. A graph without a triple abstains with `no-three-handoff-route`. Selecting an absent or shorter route abstains with `route-not-eligible`.
- A malformed selector, including a missing index, leading zero or index outside 0 through 7, exits 1. An abstention exits 2. Invalid input exits 3. A failed or missing checker exits 4. Errors go to standard error with empty standard output. Even a single-file request runs all checks before exporting the selected proof.

Use `reassociate` to feed one JSON document with `plan`, `registry` and `charts` on standard input. The same flags work. Try a mixed graph with three, two and one handoffs, then an endpoint-preserving change that fails at H.

```sh
langc run journey-stress.lang unequal | langc run journeys.lang reassociate
langc run journeys.lang associate journeys/compensated.json actions/registry.json journeys/charts.json --bundle
```

The first command returns one pair of trees and three journey traces. The second exits 2 with `chart-disagreement`, even though the role swap has been undone by X.

## What the square proves

Write `p`, `q`, `r` for the three legs and `D` for the direct crossing. A [joined path](../journey-edge.lang) contains the path and a comparison to its direct crossing. Applying `stitch` twice in the two orders gives paths `L` and `R` with comparisons `u` and `v`.

```text
      L = (p · q) · r  ────── α ──────►  R = p · (q · r)
             │                                  │
           u │               H                  │ v
             ▼                                  ▼
             D  ────────── constant ──────────►  D

α  : Path Passage L R
H  : PathP (λ l → Path Passage (α l) D) u v
```

Here `Passage` is itself a path space. Each point of the diagram is a whole crossing with its field and receipt. The family in `H` changes because the comparison starts at a different crossing for each value of `l`.

### Errand

1. [`associate`](../associator.lang) works for arbitrary composable paths in a type. A filler for the last two legs lets the first leg extend along it. `compareRoof` reads the resulting associator. This construction takes no comparisons to `D` as input.
2. [`slotCell` and `totalCell`](../association-faces.lang) use four role frames. Their faces recover the registered panels for both ways of joining. The field is read through the varying slots, and the receipt stays indexed by the same delivery. `cellAgreement` fits the two comparisons together on the canonical legs.
3. [`bracketLeft` and `bracketRight`](../association.lang) call `stitch` on the same three supplied `Joined` values. `restore` uses each supplied comparison to move from the canonical leg back to that value. `comparisonLaw` extends the square across this change, fixing all four sides. It works even when the supplied comparisons are nontrivial.
4. [`Certificate`](../association-certificate.lang) pairs `H` with a dependent square over that exact proof. For each `l` and `k`, the field and receipt are projected from `H l k`. [`compareThree`](../association-instance.lang) packages both groupings, the associator and the certificate. In route 0, follow `regroup0` and `certified0` to see the generic statement specialized to the registered legs, requested row and delivery tag.

The [bracketing law](../association-laws.lang) fixes both expressions at once. The [field laws](../association-field-laws.lang) check the projection for any square with the required boundary and apply it to `comparisonLaw`. The concrete identification of the direct crossing with the action lift uses [the earlier specialization](../journeys/registered.lang).

### Rzk

[The directed proof](../association.rzk.in) uses the Dedekind interval. A `Cell` fixes both inner panels. `CellAt` records the two interior charts, and `LegAt` fixes each handoff's registrations. The field and `ReceiptAt (index-path i)` travel together. The two outer panels are faces of this same cell.

For these explicit fillers, both iterated pastings restrict to `box 1_I 1_I`. The path `turn` is therefore constant. `compare-turn` projects a line of cells with the inner panels fixed. `evaluate-cell` uses the constant line of the supplied cell. In [the generated proof](three.rzk), `coherence-0` names the existing `assembled-0` and `compare-0`, the new `right-0` and `right-compare-0`, and the direct lift read from the endpoint of `agrees-0`.

This is a directed construction for these panels. It assumes neither general composition of directed paths nor uniqueness of fillers. Errand uses its own cubical composition operations. The two checkers validate separate constructions. Use Rzk 0.11.5's default checker. Its optional classic checker rejects an earlier receipt square.

## Proof sizes

```sh
langc run association-study.lang study
```

The [study](../association-study.lang) runs the public commands and audits the checked bundles. [Recorded sizes](study.json) are UTF-8 bytes. Errand sizes are per eligible route, Rzk sizes cover the entire graph, and bundle sizes include the shared programs, JSON escaping and final newline.

| Graph | Routes | Relays | Eligible | Errand per route | Rzk | Bundle |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| unequal | 3 | 5 | 1 | 78,342 | 35,277 | 284,290 |
| three | 3 | 7 | 3 | 76,713 | 38,365 | 438,489 |
| four | 4 | 8 | 4 | 76,713 | 43,640 | 530,096 |
| allEight | 8 | 14 | 8 | 78,342 to 78,388 | 80,874 | 966,658 |

The study measures proof size for synthetic inputs. It gives no estimate of retrieval quality or model accuracy. The caller supplies the trusted charts. The reports contain unredacted field values, including names marked `omit`.

## Regression checks

```sh
langc check --json association-laws.lang
langc check --json association-field-laws.lang
langc check --json association-plan-laws.lang
langc check --json association-io-laws.lang
langc run association-tests.lang checks
langc run association-tests.lang inputs
langc run association-tests.lang snapshots
langc run association-targets.lang checks
langc run association-mutations.lang checks
```

The tests reproduce the exports and measurements, reverse declarations and charts for all six target permutations, and check refusals. The [13 negative proof tests](../association-mutations.lang) require specific diagnostics. They include swapping the interior frames, borrowing another branch's panel, copying the left comparison to the right, changing the common destination and substituting a receipt.

## Next experiment

**Pentagon coherence for four handoffs.** There are five groupings of four paths. Starting at `(((p · q) · r) · s)`, two reassociations or three can reach `p · (q · (r · s))`. First compare those sequences for generic paths and carry the field, receipt and comparisons through that higher cell. Then extend the graph bound to four handoffs and test whether a substituted inner face is detected even when the endpoint displays agree.
