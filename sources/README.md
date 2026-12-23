# Rank sources and keep their checked histories

A search with four slots can lose information in two ways. Two routes from one source can displace a different source. Or the right source can come fourth and lose its second route. Here each winning source has one score and a nonempty list of distinct histories.

## Try the two cases

Use the [offline tools](../README.md#try-it-offline) from the repository root. These runs use saved vectors and role bindings. They need no model server or training.

```sh
langc run sources.lang search grouping/paired.json
langc run sources.lang search sources/fourth.json
```

| Query | Four slots for histories | Four slots for sources |
|---|---|---|
| [Q-A11](paired-result.json) | S-A11/three, S-A11/four, S-A10, S-A07 | S-A11 (both), S-A10, S-A07, S-A09 |
| [Q-A10](fourth-result.json) | S-A10, S-A07, S-A09, S-A11/three | S-A10, S-A07, S-A09, S-A11 (both) |

Both searches use the same presentations. In the first, the receipt R-A11 is supported by one source. Ranking histories cited S-A11 twice. In the second, S-A11 scores 827829409 billionths of cosine similarity. Open `result.sourceRanked.ranking[3].histories` to see both routes at that score. The extra handoff through G-A11 survives even though it preserves the order of the fields.

## How to read a result

`search` accepts a [group-query-v1 request](../grouping/PROTOCOL.md) from a file or `-` for standard input. Try the [single-history input](../grouping/example.json) and its [result](result.json). The [forged pause](../grouping/forged.json) fails with `uncertified-presentation` before a ranking is returned.

The `source-retrieval-v1` response includes a proof manifest for all declarations and three views of the query.

* `frozen` gives the original four cards and their scores.
* `historyRanked` spends a slot per distinct history after [certified grouping](../grouping/README.md).
* `sourceRanked` spends a slot per source. Each entry carries `source`, `cosineE9` and `histories` in canonical registry order. Reordering the request does not change the result. Each certified entry includes its candidate label and full journey. A card without a route declaration has one entry with its own ID and a null journey.

Each view includes `supplied` and `qwenReplay` field decisions. The source view reads the original card once per winning source. The conflict index covers the entire catalog, including sources outside the four winners. All histories of one card currently share its evidence.

## Frozen benchmark

```sh
langc run sources.lang benchmark
langc run sources.lang benchmark --queries
```

The [summary](study.json) and [per-query audit](audit.json) use the same 48 synthetic cards, 96 queries, frozen Nomic scores and recorded Qwen responses as the grouping experiment. The audit uses history labels in place of full journeys. In each bank S-A11, S-B11, S-C11 and S-D11 have checked histories. The other 44 cards keep their native entries. The three banks reuse the same queries. Counts below are per bank.

| Bank | Exact top four by history | Exact top four by source | Histories kept by history rank | Histories kept by source rank |
|---|---:|---:|---:|---:|
| Three handoffs | 96/96 | 96/96 | 384/384 | 384/384 |
| Four handoffs | 96/96 | 96/96 | 384/384 | 384/384 |
| Both | 60/96 | 96/96 | 384/423 | 423/423 |

An exact prefix requires the same ordered source IDs and integer scores as the frozen run. Ranking histories in the paired bank matched 96, 68, 64 and 60 prefixes at lengths one through four. Ranking sources matched 96 at each length.

We count a history each time it appears under a frozen winner. The expected list comes from enumerating the original declarations for those winners. It includes one unchanged entry for each card without a declaration. Matching uses the origin, complete proof key and integer score. Each match consumes one occurrence. Order is checked separately.

* The paired bank expects 345 unchanged and 78 certified occurrences. Ranking histories lost 36 unchanged entries and three certified ones. Neither policy added extra occurrences.
* In Q-A10, Q-C08 and Q-D08 the fourth source lost its second history even though the four sources were correct. This explains why only 57 of the 60 matching shortlists also had the exact history list. With one slot per source, all 96 lists matched in full.
* Relative to frozen evidence, ranking histories changed the tracking and receipt source lists on 28 and 8 queries with supplied roles, and 24 and 8 with Qwen replay. Ranking sources restored every list. Neither policy changed field status or value on the frozen queries.

These are preservation measurements on a fixed bank. They do not estimate retrieval accuracy on new text.

## What can change a decision

```sh
langc run source-cutoff.lang check
```

[Six controlled cases](cutoff.json) use five cards, supplied roles, two checked histories of S-A11 and deliberately chosen integer scores. They are separate from the frozen measurements. C01 is the matching card. It can supply tracking T-301 and receipt R-901. Equal scores retain catalog order.

| Case | Four history slots | Four source slots |
|---|---|---|
| `fourth-match` | No match | C01 supplies both fields |
| `earlier-match` | No match | C01 wins the tie for fourth and supplies both |
| `later-match` | No match | C01 loses the tie and neither field matches |
| `paired-at-four` | No match, one S-A11 history | No match, both S-A11 histories |
| `receipt-veto` | No tracking match, receipt conflict | T-301, receipt conflict |
| `tracking-veto` | Tracking conflict, no receipt match | Tracking conflict, R-901 |

In the final two cases, D or E ranks fifth. Its contradictory evidence still vetoes the affected field. [The checker](../source-cutoff.lang) checks both status and value for both fields before emitting the report.

## Exhaustive tie check

```sh
langc run source-ties.lang check
```

[This test](../source-ties.lang) isolates the ranking algorithm using synthetic keys. On five cards it tries all 243 assignments of the scores `-1`, `0` and `1`. Each of the first four cards can have one native entry or two distinct histories, giving 16 layouts. Every card repeats its first key. The reference collects score buckets from high to low, preserving catalog order within a tie. It checks the four sources, their complete lists of histories and the old four-history cutoff. [All 3,888 cases matched](ties.json). This bounded test uses no route certificates.

## What the paths establish

[The ranker](../group-rank.lang) pairs a unique source roster with nonempty history families. It checks the owner of every submitted entry before collapsing repeated proof keys. It ranks the roster using the fixed scores, then attaches the winning families. A missing family fails the request. No second cutoff is applied to the attached histories.

[The ranking laws](../source-rank-laws.lang) include `noninterference`. For any two history indexes, fixing the roster and scores fixes the source order. The benchmark can therefore share that order across banks. To reproduce the old view it expands the winners and takes the first four histories. This works because every source contributes at least one history, all siblings inherit the source score, and ties preserve catalog order. The full scan checks that shortcut against a fold over every declared history.

[The dependent lift](../source-path.lang) indexes a certified occurrence by its position in the untruncated list, the scored identity and the registered handoff depth. One `Path` checks the entry and its depth together. A card with a null journey has no registered depth. In the [cutoff law](../source-path-laws.lang), the fourth winner has three histories at zero-based positions 3, 4 and 5. The proof `nextAtCutoff` selects the middle one.

For any well-typed assignment of fields and routes to these occurrences, `lift` carries the displayed fields along a `PathP` while keeping both the source order and the full history list fixed. `liftTriangles` carries the delivery triangle comparing direct removal of a pause with reassociation followed by removal. `interiorLaw` checks the whole square. These are conditional Errand proofs. The runtime checks submitted presentations against freshly verified Errand and Rzk certificates. The bridge between the serialized requests and the formal model is tested by replay and the full scan. The paths do not establish that a role prediction is true.

## Reproduce the checks

Proof regeneration can take several minutes. Use the pinned Errand compiler and Rzk on `PATH`.

```sh
langc check --json source-rank-laws.lang
langc check --json source-path.lang
langc check --json source-path-laws.lang
langc run source-oracle.lang check sources/audit.json
langc run source-scan.lang check
```

* [The audit replay](../source-oracle.lang) predicts all three reports from the [previous grouping audit](../grouping/audit.json) and the known source labels. It checks the manifest, each ranking, both sets of evidence and the totals without running the new ranker. It should confirm 288 rows. This check depends on the previous audit, which has [its own reproduction steps](../grouping/README.md#reproduce-the-checks).
* [The full scan](../source-scan.lang) regenerates the certificates, checks every source's history list against the original declarations and compares each query with the exhaustive history ranking and frozen winners. It recomputes field evidence for both role bindings without reusing the benchmark's cached reads. [The scan output](scan.json) reports 48 sources per bank and 96 checks in each bank.

```sh
langc run source-tests.lang checks
langc run source-tests.lang examples
langc run source-tests.lang benchmark
langc run source-tests.lang reports
langc run source-tests.lang inputs
```

These [34 runtime checks](../source-tests.lang) cover request errors, regeneration of all saved results, missing or reordered histories, altered evidence and proof metadata, forged pauses and the limit of 32 presentations for each of eight declarations.

## Next experiment

**Reconcile field evidence across histories of one source.** Give each checked route its own transported tracking and receipt observations. Count support once per source and field. Test agreement, withheld values and disagreement between siblings, including a sibling beyond the old cutoff. Keep the catalog-wide conflict check and report which route caused each abstention. Measure changes in field coverage and decisions against this source-level baseline.
