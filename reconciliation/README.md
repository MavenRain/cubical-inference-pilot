# Reconcile field evidence across histories of one source

For Q-A11, two checked routes agree on tracking number `T-A07`. The three-handoff route reports receipt `R-A11`. The four-handoff route withholds it. The search returns the tracking number once, leaves the receipt empty and names `S-A11/four` as the reason.

## Try the example

From the repository root, use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Regenerating the route certificates can take several minutes. The queries, Nomic vectors and Qwen role proposals are saved. No model server or training is required.

```sh
langc run reconcile.lang example mixed
langc run reconcile.lang search reconciliation/mixed.json
```

Compare the [request](mixed.json) with the [result](result.json). In `baseline.supplied`, both fields have one source. In `reconciled.supplied`, the response contains the following fields. The saved Qwen binding gives the same result here.

| Field | Status | Value | Sources | Withheld by |
|---|---|---|---|---|
| Tracking | eligible | T-A07 | S-A11 | |
| Receipt | withheld | null | | S-A11/four |

Try replacing only the second observation's `receipt` in a copy of the request. With `"R-A11"` the receipt becomes eligible. With `"R-ALT-1"` it becomes a conflict with `contradictedBy` set to `["S-A11/four"]`. The source scores and tracking result stay fixed. Search also accepts `-` for standard input.

## What counts as support

The [previous retriever](../sources/README.md) chooses four distinct sources and retains their complete history lists. The [new search](../reconcile.lang) uses the paired bank. Of 48 sources, 44 use their native fields and four have both a three-handoff and a four-handoff history. A single query is evaluated twice, using the supplied roles and the frozen Qwen replay.

1. Rebuild all eight history certificates. Match each input observation to its candidate name and the SHA-256 digest of its checked context. Restore certificate order before counting support.
2. [Transport the two observations](../history-transport.lang) through every handoff of each of that history's four branches. The tracking, empty and receipt slots have different tags. Undo the target permutation independently and require all branches to return the original observations with the correct tags.
3. [Compare each field](../history-policy.lang) with the source record. Full agreement gives one supporting source. A withheld reading removes that source for that field. Another winning source can still supply it. Any contrary reading takes precedence over a hold, even when both siblings propose the same substitute.
4. Check conflicts across the entire catalog, including sources outside the four winners. Tracking requires the same sender, courier, recipient, carrier and parcel. A receipt also requires the same completed occurrence and interval. A contradiction in that scope blocks the field. Withholding alone has no such veto.

Only winning sources with a matching field can receive credit. A conflict returns no value and no source credit. `withheldBy` lists matching histories whose source lost credit. `contradictedBy` identifies contrary histories in scope. `catalogConflict` preserves a conflict already found in the source records. The latter can be true even with no contrary history. A missing match gives `no-match`. A failed role binding gives `unbound` and a `roleError`.

The response includes the original baseline and all submitted observations for inspection. **Withheld values can still be visible in the audit data.** The digests bind names to checked contexts. Anyone with the request can edit its field values. This pilot supplies neither signatures nor evidence of real-world truth.

## Request and response

A `history-query-v1` request has exactly `schema`, `query` and `observations`. Use an existing frozen query ID. Each observation needs exactly `candidate`, `contextSha256`, `tracking` and `receipt`. Use one record for each of `S-A11`, `S-B11`, `S-C11` and `S-D11` at both `/three` and `/four`. Input order is immaterial. Generate a starting request with `example` and any profile below.

A field is either an explicit JSON `null` or a [valid reference code](../field-types.lang). An omitted field, a duplicate or unknown history, a missing observation, an extra member or a malformed digest yields `invalid-history-query`. A well-formed digest belonging to another context yields `invalid-history-binding`. The caller cannot choose scores, proof material or the source order.

In a `history-retrieval-v1` result, `ranking` stores four scores in billionths of cosine similarity. Follow a name in `histories` to the matching `proofs` and `observations` entries. The handoffs are in `journey.action.paths[].steps`. The native sources have no separate history observation. Compare `baseline` and `reconciled` under the same role binding.

## What changed on the frozen queries

Each cell below counts eligible answers out of **96 queries**. The last two columns count changed field decisions across 192 opportunities per role binding. A tracking change and a receipt change for the same query count separately.

| Profile | Supplied tracking | Supplied receipt | Qwen tracking | Qwen receipt | Supplied changes | Qwen changes |
|---|---:|---:|---:|---:|---:|---:|
| Source baseline | 64 | 36 | 59 | 36 | | |
| `agreement` | 64 | 36 | 59 | 36 | 0 | 0 |
| `withhold-tracking` | 36 | 36 | 35 | 36 | 28 | 24 |
| `withhold-receipt` | 64 | 28 | 59 | 28 | 8 | 8 |
| `dispute-tracking` | 36 | 36 | 35 | 36 | 28 | 24 |
| `dispute-receipt` | 64 | 28 | 59 | 28 | 8 | 8 |
| `mixed` | 50 | 32 | 47 | 32 | 18 | 16 |

The three-handoff history always agrees. Each single-field intervention changes only the four-handoff history of all four paired sources. In `mixed`, S-A11 withholds the receipt, S-B11 disputes tracking, S-C11 withholds tracking and disputes the receipt, and S-D11 agrees. The synthetic substitutes are `T-ALT-1` and `R-ALT-1`.

All 96 ordered source rankings and integer scores match the paired [source audit](../sources/audit.json). All changed decisions lost eligibility. None replaced a value or gained eligibility. For the mixed intervention, the supplied roles lost seven tracking answers to withholding and seven to conflict. Qwen lost six to each. Each binding lost two receipts to each cause. The four pre-existing conflicts per field and eight unbound Qwen queries remain in the denominators.

The [summary](study.json) counts a change in status or value as a decision change, and a change in the ordered list of credited source IDs as a support change. `citedSources` sums the number of credited sources across answers. The [audit](audit.json) stores rankings and baselines once, then gives the observations, totals and decisions for every profile. This measures how a chosen policy responds to controlled changes. It cannot estimate the frequency of disagreements or the accuracy of the models in use.

## Why the cutoff matters

The [15 controls](cutoff.json) use deliberately chosen integer scores and supplied roles. They are separate from the frozen-vector study. The [test](../history-cutoff.lang) checks each field, the source IDs, the reasons, the old four-history prefix and the full retained order before emitting results.

* In `fifth-disagrees`, S-A11 wins the fourth source slot in a tie. The old prefix stops at S-A11/three. S-A11/four still blocks tracking. The receipt survives.
* In `one-remains`, N-A11 supports tracking after S-A11 loses credit. Both sources still support the receipt. In `unranked-disagrees`, S-A11 is fifth by source, yet its contradictory receipt blocks the fourth source's answer.
* In `other-occurrence` and `shared-parcel`, the query describes another completed delivery of the same parcel. A disputed receipt stays local to the earlier delivery. A disputed tracking number affects both.
* In `two-vetoes` the native catalog conflict and the disagreeing history are both visible. In `disagreement-wins` one sibling withholds a value and the other contradicts it.

Q-A07 shows why field text alone is insufficient. S-A07 and S-A11 both carry `T-A07`. Their couriers differ. In `dispute-tracking`, Q-A07 keeps its tracking answer while Q-A11 loses it.

## What the proofs say

[The dependent path](../history-path.lang) indexes the two observations by a scored occurrence from the full history list. A tracking number belongs to a parcel and a receipt belongs to a completed delivery. `carryAll` takes a path between assignments of delivery identities and a pair of role frames per occurrence. Its `PathP` carries the tagged fields through those changing indices while retaining the occurrence key. Each occurrence can have its own report and controls.

[The round-trip law](../history-arrivals.lang) checks all four distinct control sequences used by the 32 branches. It quantifies over both field types and both observations. `pairedLaw` checks the joint tracking and receipt verdict after the two depot routes for arbitrary typed reports and a source anchor. The [runtime checks](../history-tests.lang) compare the saved branch words with the four covered by the law and regenerate the proof records.

These proofs assume well-typed inputs. Parsing, the link between a context and a stored record, the real-world identity of participants and the authority of the observations all require separate checks or assumptions. A certified route can carry a false claim. The saved model proposals were made on synthetic deliveries. The field interventions are constructed examples.

## Reproduce the checks

```sh
langc check --json history-transport-laws.lang
langc check --json history-policy-laws.lang
langc check --json history-path.lang
langc check --json history-arrivals.lang
langc check --json reconcile.lang
langc run history-cutoff.lang check
langc run reconcile.lang benchmark
langc run reconcile.lang benchmark --queries
langc run history-oracle.lang summary reconciliation/study.json
langc run history-oracle.lang check reconciliation/audit.json
```

The [independent checker](../history-oracle.lang) pins the prior source audit by digest and reads the existing normalized bank and bindings. It checks the four paired cards, computes scopes from roles, parcels and completed events, predicts the interventions and recounts the results without invoking the new retriever. The full comparison checks 576 query rows and 2,304 fields. The summary check compares aggregates and observation tables only. Each command accepts `-` in place of an input filename.

Run all 53 new integration checks from the repository root. The last three commands rebuild certificates and can take longer.

```sh
langc run history-tests.lang coverage
langc run history-tests.lang checks
langc run history-tests.lang inputs
langc run history-tests.lang reports
langc run history-tests.lang tampering
langc run history-tests.lang examples
langc run history-tests.lang benchmark
langc run history-tests.lang identities
```

## Next experiment

**Reconcile observations from individual branches.** The four branches of a checked history currently carry a single shared report. Give each branch its own report and record its origin. Test whether one missing or contradictory branch changes the history verdict, then reconcile the histories as here. Keep one vote per source and field, retain the responsible branch names, and compare coverage with this audit while holding ranks and role bindings fixed.
