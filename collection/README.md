# Which pickups support an answer?

Eight branch reports give the same tracking number, `T-A07`. They have eight labels and, according to the [request](query.json), eight roots. A [register from the depot](pickup.json) lists all eight names for one pickup. A [second register](separate.json) lists eight pickups. The experiment keeps the request and the retrieved proof fixed while changing the register.

Run these commands at the repository root with the [pinned tools](../README.md). Replay reads the saved branch proof for `Q-A11`. No model service is needed.

```sh
langc run collection.lang replay collection/query.json collection/pickup.json
langc run collection.lang replay collection/query.json collection/mixed.json
langc run collection.lang replay collection/query.json collection/separate.json
```

Check `support.supplied.tracking` in the [first result](result.json). The same counts hold for `qwenReplay`.

| Register | Labels | Declared roots | Distinct events | Two fully matched labels with disjoint events |
| --- | ---: | ---: | ---: | --- |
| [One pickup](pickup.json) | 8 | 8 | 1 | No |
| [Two collectors](mixed.json) | 8 | 8 | 2 | Yes |
| [Separate pickups](separate.json) | 8 | 8 | 8 | Yes |

The middle register matches three of the eight tracking roots. Two share one pickup and the third refers to a pickup with the same number at another depot. The five remaining roots show all three ways a match can fail.

For the last row, `disjointPair` names `O-S-A11-H3-DE` and `O-S-A11-H3-DW`. Both role views report `conflict` for the receipt. It gets zero credit even when the register lists a pickup. In all three runs `lineageResult` contains the original [lineage](../lineage/README.md) response, including its ranking and vetoes.

## Drop the parent links

```sh
langc run collection.lang search lineage/shared.json collection/depot.json
langc run collection.lang search collection/unlinked.json collection/depot.json
```

These searches rebuild the branch proofs for `Q-A01` from the frozen bank. Replay rejects this different query. With [the links](../lineage/shared.json), both copies trace back to `O-PICKUP-1`. The [depot](depot.json) records that pickup once. [Remove the links](unlinked.json) and the same two labels become roots. Both appear as `unregistered` and earn zero event credit. The search still returns the answer.

## Register format

Pass the usual lineage request first and a separate register file second. The query may come from standard input using `-`. This minimal register contains the first row of the [depot example](depot.json).

```json
{
  "schema": "collection-register-v1",
  "events": [
    {
      "collector": "DEPOT-1",
      "event": "PICKUP-1",
      "field": "tracking",
      "reading": "T-A01",
      "roots": ["O-PICKUP-1"]
    }
  ]
}
```

- A pair of collector and event IDs occurs in one row only. It records one field, either `tracking` or `receipt`, with one reading. An explicit `null` denotes a withheld reading. Omission is invalid.
- Each row lists at least one root. A root ID can appear once per field in the whole register. The same ID in the other field needs its own event. Repeating an event number at a different collector identifies a different event.
- IDs and non-null readings use the pilot's [code format](../field-types.lang). Use 1 to 48 uppercase ASCII letters, digits or hyphens, with at least one digit and no empty hyphen-separated segments. Matches are exact.
- The reader accepts an empty register and unrelated valid rows. It rejects extra keys, ambiguous assignments and more than 384 root assignments across both fields. Each input has a 1,572,864-byte limit.

## What earns credit?

`bindings.tracking` and `bindings.receipt` cover every declared root in each graph, including roots that earn no credit. A registration for an intermediate copy cannot replace a missing parent.

| Status | What the resolver found |
| --- | --- |
| `matched` | The field, root ID and reading agree, including explicit withholding. The result carries the collector and event IDs. |
| `unregistered` | Neither field lists that ID. |
| `wrong-field` | Only the other field lists the ID. |
| `wrong-reading` | The field and ID match but the reading differs. |

Only labels credited by the existing retriever participate in `support`. The program evaluates each role interpretation and field separately. It lists each matching event once in first-use order and exposes every missing or mismatched root in `unmatchedRootIds`. A mismatch carries a null event.

`distinctEvents` counts those events. A label with one matched root and one unmatched root still contributes its one known event. Only labels whose **entire** ancestry matched appear in `fullyMatchedOrigins`. The first pair of such labels with disjoint sets of events witnesses `twoDisjointOrigins`. If none qualify, `disjointPair` is null. Two labels that both cite the same two pickups pass `atLeastTwoEvents` but cannot witness disjointness.

`registerSha256` identifies the exact bytes used for this run. The program trusts whoever supplied them. A dishonest register could describe one pickup as several events. Even genuinely different pickups may rely on the same information. The output keeps `independenceVerified` false.

## What changed

The [study](study.json) uses 96 frozen queries in each of ten synthetic profiles. Each query has two role interpretations and two fields, giving 3,840 decisions. The earlier retriever credited at least one label in 1,606 decisions and multiple labels in 496. All seven comparisons use the same labels with separate roots. Only the register varies.

| Register | Event credits | Decisions with at least two events | Unmatched root credits | Decisions with an unmatched root |
| --- | ---: | ---: | ---: | ---: |
| [Separate](separate.json) | 4,118 | 496 | 0 | 0 |
| [One per history](per-history.json) | 2,102 | 496 | 0 | 0 |
| [One per source](pickup.json) | 1,766 | 160 | 0 | 0 |
| [Shared across sources](shared.json) | 1,606 | 0 | 0 | 0 |
| [Missing rows](omitted.json) | 1,430 | 160 | 2,688 | 336 |
| [Changed readings](changed.json) | 1,430 | 160 | 2,688 | 336 |
| [Tracking only on routed sources](tracking-only.json) | 1,690 | 160 | 608 | 76 |

An event earns at most one credit **per decision**. A later decision can use the same event again. These totals measure sensitivity to the stated assignments. They do not estimate retrieval accuracy or the number of independent pickups in a real depot.

Grouping four branches per history reduces event credits from 4,118 to 2,102 but leaves two histories per routed source. Grouping both histories together removes 336 decisions from the two-event count. Sharing the remaining agreeing pickups across sources removes the other 160. In the agreement profile alone the corresponding counts are 84, 16 and 0 out of 195 eligible decisions. Each label here has a single root, so the disjoint-pair and two-event counts coincide.

The [fixture generator](../collection-fixtures.lang) reads the 48 sources in the [frozen catalogue](../bridges/labeled.json) without consulting query answers. It changes the four routed sources in each comparison. The shared register also joins source numbers 01 and 12 for tracking in groups A and C and for receipts in B and D. Their other fields stay separate. The last three registers omit routed rows, replace their readings with `X-999`, or omit just their receipt rows.

A root check is different from a credit. The study inspects 1,510 field roots over ten profiles, once per register, including disputed and withheld observations. For the pickup register, 1,416 match and 94 have a different reading. None of those 94 earn credit in the underlying search. The omitted and changed rows give identical credit totals, yet the former leaves 630 roots unregistered and the latter finds 630 reading mismatches. The tracking-only case reports 315 wrong-field bindings.

## What the proofs cover

- [Field transport](../collection-transport.lang) checks the field, reading and actual root list against a fixed register along a `PathP`. [Arrivals](../collection-arrivals.lang) exercise the eight branch positions and preserve absence and withholding.
- [Ranked paths](../collection-path.lang) carry these checks at each occurrence. Erasing the added evidence recovers the previous lineage path. The [certificate examples](../collection-certificate.lang) run the graph validator, register checks and credit calculation together, including a shared ancestor reached along two routes.
- In [Dedekind cubical Rzk](event.rzk), an event ID depends on its collector. Given two alias memberships for the same key and pointwise reading equalities, `fixed-key` proves that projecting the transported evidence gives the constant path at that key. Those memberships and equalities are assumptions.
- The [retrieval entry point](../collection.lang) proves that projecting the job to its search request erases the register. The checks above concern typed paths and executable examples. They leave the register's authorship and the truth of its entries open.

## Verify the experiment

```sh
langc run collection-fixtures.lang generate pickup
langc run collection-study.lang benchmark
langc run collection-study.lang benchmark --queries
langc run collection-totals.lang overview
langc run collection-oracle.lang summary collection/study.json
langc run collection-oracle.lang check collection/audit.json
```

The study pins the catalogue, the branch evidence and the seven register files. For an edited register use `search` or `replay`. The [audit](audit.json) adds `originsByQuery` to each scenario and `evidenceByQuery` to each plan. In each query the four positions are supplied tracking, supplied receipt, Qwen replay tracking and Qwen replay receipt. Each evidence entry lists the collector/event pairs, the unmatched roots and the first disjoint pair or null.

For the opening example, look up `scenarios[9]` (the `split` profile). Under `plans[0].evidenceByQuery["Q-A11"]`, positions 0 and 2 show the two labels for separate pickups, while positions 1 and 3 contain no credited events. Compare `plans[2]` for one pickup. In the `agreement` profile the receipt is eligible, so that row gives a different result.

The [independent checker](../collection-oracle.lang) anchors the credited labels to the [previous audit](../lineage/audit.json) and [recomputes](../collection-predict.lang) event assignments directly from the register rows. The full check compares 960 query rows across seven registers and four positions, or 26,880 field assignments. It compares compact JSON bytes in the emitted order, allowing one optional final newline. Pretty-printing changes this representation. The summary check covers the aggregate report only.

Run the proof examples, then the reader, search and audit tests.

```sh
langc check --json collection-record-laws.lang
langc check --json collection-input-laws.lang
langc check --json collection-support-laws.lang
langc check --json collection-credit-laws.lang
langc check --json collection-fixture-laws.lang
langc check --json collection-metric-laws.lang
langc check --json collection-predict-laws.lang
langc check --json collection-arrivals.lang
langc check --json collection-path.lang
langc check --json collection-certificate.lang
rzk typecheck --json collection/event.rzk
langc run collection-tests.lang checks
langc run collection-tests.lang inputs
langc run collection-tests.lang registers
langc run collection-tests.lang benchmark
langc run collection-tests.lang verification
langc run collection-tests.lang freshCopies
langc run collection-tests.lang native
langc run collection-tests.lang examples
langc run collection-tests.lang identities
langc run collection-audit-tests.lang tampering
langc run collection-audit-tests.lang metadata
langc run collection-tests.lang coverage
langc run collection-tests.lang ancestors
langc run collection-limits.lang checks
langc run collection-limits.lang inputs
langc run collection-totals.lang checks
```

As a negative control, `langc check --json wrong-collection.negative` must report `PATH_END` in `wrongCollector`. Its expected event number is right but it substitutes another depot.

## Next experiment

**Bind a pickup to a particular delivery.** A register can still misattribute a matching reading to a different parcel. Supply the subject and delivery occurrence independently of the claimed roots. Hold the labels and field value fixed, then substitute a record from another parcel or an earlier delivery of the same parcel. Show the scope mismatch, withhold its event credit and check that the original ranked answer still projects out of the enriched path.
