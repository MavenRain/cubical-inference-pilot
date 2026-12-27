# Same endpoints, different column migrations

**Which `tag` owns the regression assertion?** A GitHub issue reports a CSV importer regression after an upgrade. Both versions display `tag,tag`. A maintainer has a check on the **second** column and a migration log. This synthetic experiment asks whether the check can follow its column even when the headers carry no identifying information.

**Yes, when the witness retains the two observations at a shared point.** The same Rzk operation puts the new assertion on the right for one migration and on the left for another. The two outer views are definitionally identical. Restricting this particular construction to a single straight interval erases the observations, making the distinction impossible.

[Protocol](PROTOCOL.md) · [Proof of separation](separation.rzk) · [Results](results.json) · [Offline replay](REPLAY.md)

## Read one trace

The two opaque stamps identify the underlying columns in a migration log. Both report views expose only the duplicate header. The input assertion checks that the importer preserves the spaces in `"  green  "`. A control on the first column checks the case of `"bLuE"`. We represent these as typed literals. We do not run an importer.

| Route | Recorded positions, left to right | Padding check | Case check |
| --- | --- | --- | --- |
| `m01` | ivy, ash → ivy, ash | Right | Left |
| `m02` | ivy, ash → ash, ivy | Left | Right |
| `m02+m04` | ivy, ash → ash, ivy → ivy, ash | Right | Left |
| `m02+m02` | First step ends ash, ivy. Next step starts ivy, ash. | Withheld | Withheld |
| `m08` | ivy, ash → ivy, disputed | Withheld | Withheld |

For `m02`, Rzk evaluates `move Assertion m02 primary` to

```text
ready (Σ (slot : Slot), Assertion) (leftSlot, retain paddedGreen)
```

The destination and the payload are both observable in [the saved computation](trace.txt). The [query plan](plan.rzk) supplies neither a target nor an answer key. The [encoder](../migration-input.lang) only sees [individual logs](logs.txt). The [assertions](assertions.rzk) were introduced after the typed witnesses were frozen.

## Where the information lives

The earlier [ticket lift](../tickets/extent.rzk) depends only on the endpoint layouts. Here a migration is one [extension](view.rzk) on two incident edges of the [Dedekind square](https://rzk-lang.github.io/rzk/en/latest/reference/cube-layer.rzk/). We use `II` in each coordinate. The two edge restrictions are [dependent paths](view-laws.rzk).

```text
                               (1,1)  tag,tag
                                 ↑
                                 │  deliver at the new position
                                 │
(0,0)  tag,tag ──────────────→ (1,0)  old and new log observations
        start at a position
```

Only the point `(1,0)` exposes the raw before and after snapshots. The outer terms are both `bare`. There is no route tag, target permutation or predicted position in either endpoint. The storage ID is only a name for the saved term.

1. [Certify the two snapshots](chart.rzk). Each must name both stamps exactly once. For each of the two valid local orders, the program builds a position-to-stamp function and its inverse, with proofs of agreement with the log and both round trips. Missing, disputed or duplicated stamps withhold the attachment.
2. [Lift the source attachment](lift.rzk). For any payload type `X`, `section` has a source boundary only. At the turn, `Link` requires a single stamp observed at both selected positions and an unchanged payload. The terminal projection computes the result. The underlying calculation looks up the old stamp and locates it in the new order.
3. [Check the join](compose.rzk). Two steps must agree about both columns at the intermediate version. The second step takes the first arrival as input. No missing value can restart.

### What is proved

* [The lift laws](lift-laws.rzk) expose two `PathP` sections with the same center, the link and the preserved payload. [Determinacy](determinacy.rzk) proves **any** answer satisfying that link agrees with the computed one on a certified migration. Choosing another valid certificate cannot change the result.
* [Composition](compose-laws.rzk) proves that for arbitrary certified inputs and agreeing intermediate observations, two arrivals agree with a direct transfer on the outer **logs**. This uses the observations inside the witnesses. It also proves that reversing an arbitrary certified pair restores the attachment.
* [Separation](separation.rzk) proves the two migration witnesses are distinct. Any function of just the outer **views** that agrees on `m01` and `m02` implies an inhabitant of the empty type. So does any function of the whole diagonal `(t,t)` of this square. The [diagonal law](view-laws.rzk) holds for arbitrary snapshots.
* The [wrong position](wrong-position.rzk.fail) and [false stamp link](wrong-link.rzk.fail) are separate negative controls. Both checkers must reject each with a type error at the intended declaration.

**Scope.** The added information is the logged correspondence at the shared point. Ordinary structured matching can use exactly the same information. The result gives a checked action on a pair of connected paths. It establishes neither a general operation to transport along an arbitrary single `PathP` nor a limitation on every possible single-interval construction. The proofs are conditional on the logs being truthful and the policy requiring a complete bijection.

## Results

Each of the [24 routes](routes.txt) was queried with both assertions. There were 12 single migrations and 12 pairs. The two checkers and the [structured implementation](../migration-baseline.lang) produced byte-identical normalized traces, including every literal. Both implementations matched the [independent position key](key.txt).

| Implementation | Correct placements | Correct withholds | Wrong column | Missed | False transfers | Exact |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Rzk | 24 | 24 | 0 | 0 | 0 | 48/48 |
| Structured | 24 | 24 | 0 | 0 | 0 | 48/48 |

These are linked controls on one synthetic issue. No language model read a report, and no weights changed. The tie supports the computational result. It gives no evidence of an accuracy advantage or of reliable extraction from real tickets. The [follow-up study](../probes/README.md) derives the correspondence from two pasted rows under a fixed-permutation assumption.
