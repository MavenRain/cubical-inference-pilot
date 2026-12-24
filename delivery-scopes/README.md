# Which delivery does a pickup support?

A tracking number can follow a parcel through several trips. A register may correctly identify the collector, reading and pickup while saying nothing about which trip the pickup belongs to. Here the query gets its delivery from the [frozen catalogue](../bridges/labeled.json). A separate file assigns deliveries to registered pickups.

Run these commands from the repository root with the [pinned tools](../README.md#try-it-offline). Neither command calls a model.

```sh
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/trip.json
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/previous.json
```

Both runs retrieve `Q-A11` and track `T-A07`. The [same register](../collection/pickup.json) identifies one tracking pickup, `(DEPOT-1, O-S-A11)`, under eight root names. Both assignments name parcel `A-07` at `PLOVER`. Only the trip changes.

| Assignment | Occurrence | Root status | Tracking pickups credited |
| --- | --- | --- | ---: |
| [Current delivery](trip.json) | `E-A11` | `matched` | 1 |
| [Earlier delivery](previous.json) | `E-A07` | `wrong-occurrence` | 0 |

In the [saved second response](result.json), compare `queryDelivery` with `bindings.tracking["O-S-A11-H3-DE"].delivery`. The failed candidate remains visible. All eight root names appear in `support.supplied.tracking.unmatchedRootIds`. The earlier answer, scores, proof and one-pickup count survive in `collectionResult`. The receipt conflict still withholds receipt credit.

For a query other than the saved proof, use `search`. It runs the frozen retrieval and proof checks again. These examples keep the delivery file fixed and change whether two copies name their parent.

```sh
langc run delivery-scope.lang search lineage/shared.json collection/depot.json delivery-scopes/depot.json
langc run delivery-scope.lang search collection/unlinked.json collection/depot.json delivery-scopes/depot.json
```

With the links, both copies share `O-PICKUP-1` and earn one pickup between them. Without the links, the copies become unregistered roots and earn zero. The saved `replay` proof cannot be reused for those requests.

## Inputs

Pass three arguments in order. The first is a [lineage query](../lineage/README.md) or `-` for standard input. The second is a [collection register](../collection/README.md#register-format). The third assigns deliveries to pickups. The register and assignments each require a file. Use the exact register bytes, including any final newline, to compute `registerSha256`.

```json
{
  "schema": "delivery-scopes-v1",
  "registerSha256": "e5cac85afba9bf7a2687d8c53ec74bce1d71573c5ee1c2610976358c77453c24",
  "assignments": [
    {
      "collector": "DEPOT-1",
      "event": "O-S-A11",
      "delivery": {
        "parcel": {"carrier": "PLOVER", "id": "A-07"},
        "event": "E-A11",
        "interval": {"start": 1880432000, "end": 1880435600},
        "status": "completed"
      }
    }
  ]
}
```

- The outer `event` is a pickup number local to the collector. The inner `delivery.event` identifies the delivery occurrence. Two collectors may use the same pickup number.
- The assignment file can cover any subset of the register, including none. Every supplied key must exist there and appear only once. The reader rejects duplicate or conflicting assignments, extra fields, malformed deliveries and a stale register hash, even for unused rows. At most 384 assignments fit.
- The [field types](../field-types.lang) constrain carrier, parcel and occurrence codes. Times are integer UTC seconds in a half-open interval with `start < end`. The three statuses are `planned`, `completed` and `cancelled`. Only completed deliveries can earn credit.
- The query ID selects the target from the pinned catalogue. Supplying delivery details in the request cannot replace it. An unknown query fails. A known query with incomplete delivery evidence has `queryDelivery: null` and earns no delivery credit.

## How the decision is made

The [retriever](../delivery-scope.lang) checks each field and root once. Read `bindings.tracking` and `bindings.receipt` for the candidate pickup, its assigned delivery, and the first applicable status.

| Check in order | Status if it fails |
| --- | --- |
| The register identifies the root in the requested field with the same reading | `unregistered`, `wrong-field`, `wrong-reading` |
| The catalogue supplies all delivery fields and a completed status | `incomplete-query`, `inactive-query` |
| The pickup has an assignment and the assigned delivery is completed | `missing-scope`, `inactive-record` |
| Carrier and parcel ID match | `wrong-carrier`, `wrong-parcel` |
| Occurrence ID and both interval bounds match exactly | `wrong-occurrence`, `wrong-interval` |

A pickup passing every check is `matched`. Overlapping time windows do not suffice. The [counter](../collection-support.lang) counts distinct matched collector and pickup pairs among the labels that already received credit. A partly covered label can contribute a matched pickup. Only fully covered labels with disjoint pickup sets can witness `twoDisjointOrigins`. A withdrawn reading, a missing report or a conflict cannot gain support from an assignment.

Both `support.supplied` and `support.qwenReplay` report tracking and receipt independently. The outer `catalogSha256`, `scopesSha256` and nested `collectionResult.registerSha256` identify the input bytes. A digest does not tell us who authored the assignment or whether the observation is true. The response keeps `independenceVerified` false.

## Results on frozen evidence

We reused the `separate` register from the [collection study](../collection/README.md#what-changed). Each of its credited labels names its own root and pickup. The [fixture generator](../scope-fixtures.lang) uses a fixed synthetic schedule, independent of which queries retrieve a record. The eight plans differ only in the 64 assignments for the eight routes of each of four sources and their two fields. The other 88 assignments stay fixed.

The same 96 queries appear under ten profiles. Each has four positions, one per field and evidence source. Of 3,840 field decisions, 1,606 had credit before the delivery check. The first two count columns below count decisions. The last column sums distinct credited pickups within each decision. The same pickup can contribute again on a different query or profile.

| Assignment plan | At least one pickup | At least two | Pickup credits |
| --- | ---: | ---: | ---: |
| Before checking delivery | 1,606 | 496 | 4,118 |
| [Aligned](study/aligned.json) | 1,276 | 316 | 2,528 |
| [One current route, seven earlier](study/mixed.json) | 1,276 | 160 | 1,436 |
| [Different carrier](study/carrier.json) | 1,120 | 160 | 1,280 |
| [Different parcel](study/borrowed.json) | 1,120 | 160 | 1,280 |
| [Earlier delivery](study/previous.json) | 1,120 | 160 | 1,280 |
| [End one second later](study/shifted.json) | 1,120 | 160 | 1,280 |
| [Cancelled delivery](study/cancelled.json) | 1,120 | 160 | 1,280 |
| [No assignment](study/omitted.json) | 1,120 | 160 | 1,280 |

Even the aligned schedule cannot support every use of a reading. Some queries retrieve tracking information for a parcel without establishing a particular delivery. Of the 1,590 credits withheld, 400 lacked a complete query delivery, 480 had an inactive query, 390 named another occurrence and 320 had a different interval. These 1,590 cases account for 330 decisions losing all of their pickups.

The [paired comparison](../scope-transitions.lang) follows the same field on the same query and profile through all eight plans. Of 3,840 decisions, 2,234 began with no pickups, 1,120 retained every pickup and 330 lost all of them in every plan. The remaining 156 went from eight in the aligned plan to one in the mixed plan and zero in every other variation.

The shared totals conceal different reasons. For example, the carrier variant produces 1,888 `wrong-carrier` verdicts. The missing variant produces 1,888 `missing-scope` verdicts. Here the count with two disjoint origins equals the count with two pickups because the register uses distinct singleton roots. This equality need not hold for [shared ancestors](../lineage/README.md#what-changed).

These are controlled changes to supplied evidence. The experiment measures which observations still support a delivery. It makes no estimate of real-world accuracy.

## What the proofs establish

- [Field transport](../scope-transport.lang) ties a valid assignment list to a specific register. For a registered key, a successful comparison preserves the key. A failed comparison removes it from the count. [The example](../scope-certificate.lang) uses one typed tracking number for two deliveries of the same parcel.
- [Ranked paths](../scope-path.lang) evaluate the assignment against the delivery at each position along a registered path. The `recover` law projects the entire lifted path back to the earlier path. Absent reports and withdrawn fields remain so. The [entry point](../delivery-scope.lang) also checks that adding these files leaves the retrieval request intact and preserves the collection response.
- In [Dedekind cubical Rzk](assignment.rzk), the pickup number depends on its collector. The parcel depends on its carrier. Occurrence, interval and completion depend on the preceding delivery data. Given pointwise equality of the assigned and expected deliveries, `extend` constructs a dependent path. The `recover` proof shows that forgetting those equalities returns the original path. Establishing the truth of the assignments remains an external responsibility.

## Reproduce the measurements

```sh
langc run scope-fixtures.lang generate mixed
langc run scope-study.lang benchmark
langc run scope-study.lang benchmark --queries
langc run scope-totals.lang overview
langc run scope-oracle.lang summary delivery-scopes/study.json
langc run scope-oracle.lang check delivery-scopes/audit.json
```

The [study](../scope-study.lang) reads the pinned catalogue, register, [previous audit](../collection/audit.json) and assignment files. It checks that the previous event keys line up with the original labels in the same order and that the earlier disjoint witness agrees. It then applies the retrieval checks and counter. The resulting [summary](study.json) and [full audit](audit.json) share the same totals.

In the full audit, open `scenarios[9]` (the `split` profile). For each plan, `byQuery["Q-A11"]` has four positions in the order supplied tracking, supplied receipt, Qwen replay tracking and Qwen replay receipt. Each position holds the verdicts in the earlier audit's `plans[0].evidenceByQuery` event order, followed by the first disjoint pair or `null`. Compare the first position across plans.

| Plan | Tracking verdicts for eight registered roots | First disjoint pair |
| --- | --- | --- |
| `aligned` | All eight matched | `O-S-A11-H3-DE`, `O-S-A11-H3-DW` |
| `mixed` | First matched, seven wrong occurrences | None |
| `previous` | Eight wrong occurrences | None |

The [checker](../scope-oracle.lang) uses a [second calculation](../scope-predict.lang). It starts with the saved origin labels, looks up the pickups directly in the register, and compares raw delivery records using separate maps for each collector. It does not use the retriever's verdict function or counter. The full check compares 960 query rows across eight plans and four positions, or 30,720 field assignments. The summary check verifies aggregates only. Both compare compact JSON bytes in emitted order, with one optional final newline.

### Run the laws and tests

```sh
langc check --json scope-model-laws.lang
langc check --json scope-resolution-laws.lang
langc check --json scope-input-laws.lang
langc check --json scope-fixture-laws.lang
langc check --json scope-measure-laws.lang
langc check --json scope-metric-laws.lang
langc check --json scope-predict-laws.lang
langc check --json scope-transport.lang
langc check --json scope-path.lang
langc check --json scope-certificate.lang
langc check --json delivery-scope.lang
rzk typecheck --json delivery-scopes/assignment.rzk
langc run scope-limits.lang checks
langc run scope-tests.lang checks
langc run scope-tests.lang inputs
langc run scope-tests.lang fixtures
langc run scope-tests.lang reports
langc run scope-tests.lang verification
langc run scope-search-tests.lang visits
langc run scope-search-tests.lang coverage
langc run scope-search-tests.lang ancestors
langc run scope-search-tests.lang native
langc run scope-search-tests.lang catalogue
langc run scope-search-tests.lang proofs
langc run scope-audit-tests.lang tampering
langc run scope-audit-tests.lang metadata
langc run scope-totals.lang checks
langc run scope-transitions.lang checks
```

As a negative control, `langc check --json wrong-delivery.negative` must report `PATH_END` in `borrowedTrip`. The same tracking number and parcel cannot make a pickup from trip seven support trip eleven.

## Next experiment

**Count distinct collectors behind the pickups.** Eight pickups can still come from one depot. Hold the delivery and pickup counts fixed and compare a single depot with several collectors. Report collector counts and which pairs of fully covered labels have disjoint collector sets. Keep the pickup evidence and ranked path available by projection. Different declared collectors alone cannot establish that the observations are independent.
