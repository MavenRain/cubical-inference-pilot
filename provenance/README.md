# Evidence provenance across branches

**Eight reports can describe a single observation.** In the [copied example](query.json), eight routes report tracking number `T-A07` for the same source. Both role views return it with eight reporting sites, one source credit and one declared origin. One branch withholds the receipt and another contradicts it. The receipt remains blocked.

A second [two-source example](shared.json) has no branch reports. Two catalog records both cite pickup `O-PICKUP-1`. Both keep their source credits. The pickup contributes one origin.

## Try it offline

Use the [pinned Errand compiler](../README.md#try-it-offline) from the repository root. Fresh search also needs Rzk 0.11.5 on `PATH` and can take several minutes. The experiments use frozen Nomic similarities and saved Qwen role proposals. No training or model server is involved.

```sh
langc run provenance.lang replay provenance/query.json
langc run provenance.lang example per-branch | langc run provenance.lang replay -
langc run provenance.lang search provenance/shared.json
```

Open [the saved response](result.json). Start with `support.supplied.tracking`. Under `origins[0].reports`, follow each `site` to its matching branch in `retrieval.histories`. The receipt conflict is in `retrieval.reconciled.supplied.receipt`. The corresponding `qwenReplay` fields show the frozen model's view.

| Command | What it does |
| --- | --- |
| `example SCHEME` | Emits a request for the pinned split example, using one of the seven label assignments below. |
| `replay FILE` | Accepts changed labels and input order for that same example. Requires the same query, reports and route bindings as the pinned [branch result](../branch-fields/result.json). |
| `search FILE` | Rebuilds the branch proofs and handles other frozen query IDs, readings and missing reports. |
| `benchmark` or `benchmark --queries` | Replays the pinned [branch audit](../branch-fields/audit.json), with summary statistics or full query evidence. |

Both `search` and `replay` accept `-` for standard input. See [the walkthrough](../GUIDE.md#trace-a-reported-field-back-to-its-origin) for edits to try.

## What changed

The original [branch retriever](../branch-fields/README.md) fixes ranks, roles, source credits, withdrawals and vetoes. The provenance layer asks a separate question for each eligible field. **How many different, consistent observation IDs do the credited reports cite?**

With all branches in agreement, 195 of 384 field decisions were eligible. Of those, 84 had two or more supporting reports. Only 16 still had at least two origins when each source repeated one observation. Allowing two catalog sources to cite the same tracking origin reduced that number to eight.

| Assignment | How the synthetic IDs are allocated | Origin credits | Eligible with at least two | Eligible with none |
| --- | --- | ---: | ---: | ---: |
| `copied` | One per source | 211 | 16 | 0 |
| `per-history` | One per source and history, shared by its four branches | 279 | 84 | 0 |
| `per-route` | One per source and stop/arm combination, shared across depths | 415 | 84 | 0 |
| `per-branch` | One per source, history and branch | 687 | 84 | 0 |
| `shared` | As copied, with the tracking labels of records 12 and 01 shared within each group | 203 | 8 | 0 |
| `unattributed` | As copied, with no ordinary catalog labels | 68 | 0 | 127 |
| `reused` | As copied, with record 01 using the tracking label of routed source 11 | 151 | 8 | 52 |

Here an origin credit counts once **per field decision**. The table sums those counts over the agreement scenario. The 211 source credits and 687 supporting reports are fixed across assignments. Changing the number of labels from two to eight per routed source increases the number of origin credits without changing which answers clear the two-origin threshold.

The assignment uses source names and route positions. It never derives an ID from a matching value. In `shared`, records 01 and 12 agree on tracking in groups A and C. In B and D the two tracking readings differ, so those labels appear in `inconsistentOrigins`. In `reused`, all four shared tracking labels are inconsistent. This excludes origins on 60 eligible field decisions, leaving 52 with no usable origin. Eligibility is still decided by the original retriever.

### Keep the contradictions fixed

Each row uses 96 queries, two role views and two fields. Only the field reports change between rows. The last four columns count eligible decisions with at least two of the indicated items.

| Evidence profile | Eligible | Reports | Origins, copied | Origins, per branch | Origins, shared |
| --- | ---: | ---: | ---: | ---: | ---: |
| Agreement | 195 | 84 | 16 | 84 | 8 |
| Withhold tracking | 143 | 32 | 16 | 32 | 8 |
| Withhold receipt | 179 | 68 | 16 | 68 | 8 |
| Dispute tracking | 143 | 32 | 16 | 32 | 8 |
| Dispute receipt | 179 | 68 | 16 | 68 | 8 |
| Mixed | 161 | 50 | 16 | 50 | 8 |
| One withheld | 179 | 68 | 16 | 68 | 8 |
| One disputed | 143 | 32 | 16 | 32 | 8 |
| One missing | 127 | 16 | 16 | 16 | 8 |
| Split | 157 | 46 | 16 | 46 | 8 |
| **Total** | **1,606** | **496** | **160** | **496** | **80** |

These are repeated measurements on the same synthetic bank. The gap between 496 and 160 shows how counting copies can overstate corroboration. A user can also split a copied report into many IDs. Every result says `basis = declared-field-origins` and `independenceVerified = false`. None of these counts establish independent collection, truth, or a gain in retrieval accuracy.

[The summary](study.json) retains the decision counts, source totals, inconsistency lists and threshold counts by field. [The audit](audit.json) also records the credited sources and report count in `creditsByQuery` and the actual usable labels in each scheme's `originsByQuery`. Read the arrays in `fieldOrder`, starting with supplied tracking and receipt, then Qwen replay tracking and receipt. `lostAtTwo` counts eligible decisions with at least two reports and fewer than two usable origins. `withUnattributed` and `withExcluded` count decisions with at least one such source or label.

## Request and counting rules

A `provenance-query-v1` object has exactly `schema`, `query`, `observations` and `nativeOrigins`. Use a query ID from the frozen bank. Origin IDs follow the [reference code grammar](../field-types.lang), with up to 48 uppercase ASCII letters, digits and internal single hyphens, including at least one digit. Matching is exact. Each field has its own namespace, so a tracking and a receipt origin can share a spelling.

- `observations` contains up to 32 distinct branches. Each entry has the four [branch fields](../branch-fields/README.md) `candidate`, `contextSha256`, `tracking` and `receipt`, plus `trackingOrigin` and `receiptOrigin`. Both origin IDs are required even when a value is explicitly withheld as JSON `null`. Omit the whole entry to leave the branch unobserved. A missing branch has no origin.
- `nativeOrigins` supplies optional labels for the 44 ordinary catalog sources. Each entry has exactly `source`, `tracking` and `receipt`. Give at least one present field an origin ID. Use `null` for an unlabelled field, or omit the row to leave both unlabelled. These declarations cannot replace a value or label one of the four routed sources.
- The canonical request follows proof and catalog order. Duplicate locations, extra properties, unknown sources and stale bindings are rejected. The branch digest binds the route context. It does not authenticate a caller or its origin assertion.

[Search](../provenance.lang) strips the labels, passes the branch query to `reconcile.lang branchSearch` on standard input and retains the full response under `retrieval`. For each observation, [route binding](../origin-routes.lang) reconstructs the branch from the proof, checks its context and report, runs the tagged pair of readings through the handoffs and checks the inverse. It rejects a missing, extra or mismatched result. Replay uses the same binding checks against an archived result.

[The ledger](../origin-ledger.lang) keeps one index by source and another by field origin. It compares all uses of a label within that field in this request, including uses outside the ranked sources. Different values or a value paired with a withholding make an origin inconsistent. Repeated withdrawals agree with each other and provide no positive support. Every inconsistent label and its reports remain under `inconsistentOrigins`.

For each eligible field, [the credit calculation](../origin-credit.lang) takes only its credited sources, checks their reports against the returned value, then counts each consistent declared origin once. It lists the contributing sites, excluded labels and unattributed sources. `supportingReports` includes the raw supporting occurrences before these exclusions. A field can remain eligible with zero usable origins. A conflict, withholding, missing match or unbound role earns zero support. The two-origin test never overrides a veto or changes a rank.

## What is checked

[Origin transport](../origin-transport.lang) pairs a field-specific indexed origin with a reading or explicit withdrawal. [The dependent path](../origin-path.lang) keeps the ranked occurrence and branch fixed while the delivery owner and the role frame vary. Tracking stays indexed by parcel and receipt by delivery. [The eight-route law](../origin-arrivals.lang) recovers eight independently chosen optional reports for the registered control words, including both withdrawals and absences.

The native Errand backend cannot lower the dependent pair used for an indexed origin. [The executable](../origin-wire.lang) uses a tagged pair and checks the field tag when reading it. [The refinement proof](../origin-refinement.lang) checks erasure of the indexed representation and proves that erasing before routing gives the same result as erasing afterwards for the four distinct control words. The east and west arms share control words but keep separate branch keys.

[The independent oracle](../origin-oracle.lang) imports no production provenance modules. It reads the pinned branch decisions, derives the expected report multiplicities from the credited sources, uses a separate table of labels and finds conflicting readings in the raw histories and catalog. [The checker](../provenance-oracle.lang) compares the complete JSON, including ordering within each evidence list. It checks 960 query rows and 26,880 field assignments across the seven schemes. Summary mode checks aggregates and issue lists only. The archived bank fixes the rank and reconciliation decisions for this comparison.

## Reproduce the checks

```sh
langc check --json origin-path.lang
langc check --json origin-arrivals.lang
langc check --json origin-refinement.lang
langc check --json origin-input-laws.lang
langc check --json origin-routes-laws.lang
langc check --json origin-book-laws.lang
langc check --json origin-ledger-laws.lang
langc check --json origin-credit-laws.lang
langc check --json origin-synthetic-laws.lang
langc check --json origin-measure-laws.lang
langc check --json origin-study-laws.lang
langc check --json origin-oracle-laws.lang
langc check --json provenance.lang
langc check --json provenance-oracle.lang
langc check --json provenance-tests.lang
langc run provenance.lang benchmark
langc run provenance.lang benchmark --queries
langc run provenance-oracle.lang summary provenance/study.json
langc run provenance-oracle.lang check provenance/audit.json
```

The 84 [integration cases](../provenance-tests.lang) cover the CLI, altered evidence, summary and audit comparisons, both role views and searches with fresh proofs. The last three commands rebuild proofs and take the longest.

```sh
langc run provenance-tests.lang checks
langc run provenance-tests.lang inputs
langc run provenance-tests.lang fixture
langc run provenance-tests.lang bindings
langc run provenance-tests.lang coverage
langc run provenance-tests.lang benchmark
langc run provenance-tests.lang reports
langc run provenance-tests.lang tampering
langc run provenance-tests.lang examples
langc run provenance-tests.lang identities
langc run provenance-tests.lang native
```

## Next experiment

**Follow renamed copies back to their roots.** Give each declared origin a record with optional parent observations. Check the field, reading and ancestry, reject missing parents and cycles, and count distinct roots alongside distinct labels. Start with eight labels derived from one observation and a control with eight separate roots. Make the remaining assumptions about the original observations explicit.
