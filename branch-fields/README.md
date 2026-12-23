# Reconcile evidence from individual branches

Eight checked paths lead back to source `S-A11`. In [the split example](split.json), seven branches disclose a receipt, but one of those seven reports the wrong value. The eighth branch withholds the receipt. Search blocks the receipt, names both responsible branches and returns tracking number `T-A07` with **one citation**.

## Try the example

From the repository root, put the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. The route proofs are rebuilt locally and can take several minutes. The examples use saved Nomic similarities and Qwen role proposals. They require no training or running model server.

```sh
langc run reconcile.lang branchExample split
langc run reconcile.lang branchSearch branch-fields/split.json
```

Read [the result](result.json) from `reconciled.supplied` or `reconciled.qwenReplay`. In this example both give the same answer.

| Field | Decision | Evidence |
| --- | --- | --- |
| Tracking | Eligible, `T-A07` | Both histories agree. Only `S-A11` receives credit. |
| Receipt | Conflict, no value | `S-A11/three/depot/west` withholds it. `S-A11/four/relay/east` reports `R-ALT-1` instead of `R-A11`. |

The `histories` array shows where each decision arose. The shorter history's receipt is `withheld`, the longer one's is `conflict`. Both explanations survive in the final answer. See [the walkthrough](../GUIDE.md#inspect-evidence-from-individual-branches) for a sequence of edits that changes the outcome.

## How a report reaches a source

1. Rank four distinct sources using the [source-level retriever](../sources/README.md). Keep every checked history belonging to a winner. Scores and ties depend on sources alone.
2. The paired bank gives each of four sources two histories, with three or four handoffs. Each has four branches, ordered depot/east, depot/west, relay/east and relay/west. The other sources use the original catalog evidence.
3. Carry each report through its own sequence of handoffs and check it in the destination frame. For each field compare all four readings to the source record. A contrary reading causes a conflict. Otherwise any missing report or explicit withdrawal withholds the field for that history. All four must agree with the record to support it.
4. Apply the same precedence across histories. A source can contribute once per field. A different ranked source can still support a withdrawn field. No branch can add a rank slot, provide extra votes or replace the stored reference.
5. Apply the catalog veto to contradictions, even outside the four winners. Tracking requires the same sender, courier, recipient, carrier and parcel. Receipt also requires the same completed delivery and interval. A different delivery of the same parcel can therefore change tracking without blocking the receipt.

The [18 controlled cases](cutoff.json) use explicit scores on five sources. In `fifth-branch-missing` the older top-four history cutoff hides the longer history. Retaining it makes the missing branch visible. In `fallback-when-missing`, a second ranked source still supports both fields. Compare `unranked-absence` with `unranked-veto` and `separate-delivery` with `same-parcel`. In `unanimous-substitute`, all eight branches propose the same incorrect tracking number and still fail the source check.

## Input and provenance

Generate a starting request with `branchExample` and any profile below. `branchSearch` accepts a filename or `-` for standard input. A `branch-query-v1` object contains exactly `schema`, `query` and `observations`. Choose a frozen query ID. A request may contain zero to 32 distinct branch observations in any order. Each observation has four required members.

| Member | Meaning |
| --- | --- |
| `candidate` | The exact source, depth, intermediate stop and arm, for example `S-A11/three/depot/east`. |
| `contextSha256` | The branch's 64 lowercase hexadecimal digits from the checked bank. |
| `tracking`, `receipt` | Each is a [valid reference code](../field-types.lang) or explicit JSON `null`. |

An omitted **observation** leaves both fields missing. An explicit `null` withholds just that field. Omitting either field member makes the input malformed. An empty list provides no support from the four paired sources. It leaves other sources unchanged.

`invalid-branch-query` covers malformed observations, unknown or duplicate names and extra claims such as caller-supplied rankings. `invalid-branch-binding` covers a well-formed digest for the wrong branch. `unknown-query` means the query ID is outside the frozen bank. The original [history interface](../reconciliation/README.md) still requires a complete set of history reports.

The response schema is `branch-retrieval-v1`. For each history, match `candidate` and `contextSha256` to its `proofs` entry. Branches correspond in order to `journey.action.paths`. The branch digest covers the canonical JSON array `["branch-report-v1", branchName, historyDigest, path]`, including the full route and steps. Two siblings can have identical controls and different keys. A missing branch keeps its key and has `report: null`.

The final explanations separate `missingBy`, `withheldBy` and `contradictedBy`. The first two identify lost support among otherwise matching hits. The third includes all relevant contradictory branches. `catalogConflict` records a veto already present before the reports. An unavailable role binding gives `unbound` with a `roleError`. A bound field without a matching hit or veto gives `no-match`.

**This response is an audit record.** The baseline, proof records and reports may disclose values omitted from `reconciled`. A route digest does not sign the submitted values or identify the person who entered them. Passing the checks establishes where a report was applied. Its truth and the independence of its origin remain assumptions.

## What changed

Each row covers 96 frozen queries with two role bindings and two fields, for **384 decisions**. The first four numeric columns count eligible answers out of 96. The final four summarize decisions across both role settings. The [compact results](study.json) include each history, all the branch reports, and totals. The [full audit](audit.json) adds rankings and every query result.

| Scenario | Supplied tracking | Supplied receipt | Qwen tracking | Qwen receipt | Eligible | Withheld | Conflict | Changed |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `agreement` | 64 | 36 | 59 | 36 | 195 | 0 | 16 | 0 |
| `withhold-tracking` | 36 | 36 | 35 | 36 | 143 | 52 | 16 | 0 |
| `withhold-receipt` | 64 | 28 | 59 | 28 | 179 | 16 | 16 | 0 |
| `dispute-tracking` | 36 | 36 | 35 | 36 | 143 | 0 | 68 | 0 |
| `dispute-receipt` | 64 | 28 | 59 | 28 | 179 | 0 | 32 | 0 |
| `mixed` | 50 | 32 | 47 | 32 | 161 | 17 | 33 | 0 |
| `one-withheld` | 64 | 28 | 59 | 28 | 179 | 16 | 16 | 16 |
| `one-disputed` | 36 | 36 | 35 | 36 | 143 | 0 | 68 | 52 |
| `one-missing` | 36 | 28 | 35 | 28 | 127 | 68 | 16 | 68 |
| `split` | 50 | 30 | 47 | 30 | 157 | 17 | 37 | 38 |

The first six rows repeat each report from the [per-history audit](../reconciliation/audit.json) on four branches. **Zero of 2,304 decisions or source lists changed.** The explanations become more precise. For instance, one withholding history now names four branches.

The last four rows compare with per-history agreement. An intervention described as one branch changes one branch per paired source, across four paired sources.

- `one-withheld` sets only the receipt to null on `four/depot/west`. All 16 lost answers were receipts.
- `one-disputed` changes only tracking on that same branch. All 52 lost answers became conflicts.
- `one-missing` omits `three/relay/east`. All 68 lost answers became withheld. The original 16 catalog conflicts remained.
- `split` combines the two A11 changes shown above with an omission and tracking dispute for B11. For C11 one branch withholds tracking and two contradict the receipt. D11 agrees throughout. Of the 38 lost answers, 17 became withheld and 21 became conflicts.

Every row also has 157 `no-match` and 16 `unbound` decisions. The `reference` column in each JSON scenario names the earlier profile used for comparison. `sourceEligible` counts eligible decisions in that reference. `decisionChanges` counts differences in status or value, and `supportChanges` compares ordered source IDs. Exposure of more precise branch names alone changes neither count. All four slots, cosine scores and role bindings stayed fixed. These synthetic changes measure coverage under a stated policy. They do not estimate accuracy on naturally occurring disagreements.

## What the proofs establish

[The ranked path](../branch-field-path.lang) keys a report by a scored history occurrence and a branch. The result keeps both indices even when siblings have identical handoff actions. `carryBranches` constructs a `PathP` over a path of delivery assignments and changing role frames. Each location can supply a different optional report. The tracking field is indexed by parcel and the receipt by delivery. `ranked` specializes this construction to actual source occurrences.

[The arrival proof](../branch-arrivals.lang) quantifies over a delivery identity and eight independently optional typed reports. `allEight` proves that the two squares after routing and inverse lookup equal direct placement, including absence and explicit field withdrawals. The outer option represents routing failure. This is a statement about the registered control words. It does not assert equality of different reports.

[The transport laws](../branch-transport-laws.lang) check route order, digests and the association between a report and its route. [Policy laws](../branch-policy-laws.lang) check missing observations, field precedence and source credit. The [independent checker](../branch-oracle.lang) pins the previous [audit](../reconciliation/audit.json) and [proof transcript](../reconciliation/result.json). It rebuilds route keys from the archived paths, uses a separate table of changes and recomputes the role and delivery scopes from the frozen bank. It compares 320 branch records, 80 history records, 960 query rows and 3,840 field decisions without calling the branch retriever. The summary check omits individual query rows.

## Reproduce the checks

```sh
langc check --json branch-field-path.lang
langc check --json branch-arrivals.lang
langc check --json branch-transport-laws.lang
langc check --json branch-policy-laws.lang
langc check --json branch-profile-laws.lang
langc check --json reconcile-laws.lang
langc check --json reconcile.lang
langc check --json history-cutoff.lang
langc check --json branch-oracle.lang
langc check --json branch-field-tests.lang
langc run history-cutoff.lang branchCheck
langc run reconcile.lang branchBenchmark
langc run reconcile.lang branchBenchmark --queries
langc run branch-oracle.lang summary branch-fields/study.json
langc run branch-oracle.lang check branch-fields/audit.json
```

Run the 60 integration checks from the repository root. The last three commands rebuild route proofs. The other checks compare the example to the saved proof bank, exercise malformed requests and reject altered decisions, causes, ranks and totals.

```sh
langc run branch-field-tests.lang coverage
langc run branch-field-tests.lang checks
langc run branch-field-tests.lang inputs
langc run branch-field-tests.lang reports
langc run branch-field-tests.lang tampering
langc run branch-field-tests.lang examples
langc run branch-field-tests.lang benchmark
langc run branch-field-tests.lang identities
```

## Next experiment

**Track the origin of each field observation.** A single record copied down four routes and four independently recorded observations currently look alike. Give each observation a declared origin, preserve it through transport, and count distinct origins alongside source credit. Compare copied and independent evidence under the same ranks and contradictions. Measure how many eligible answers have two distinct origins and report where those identities are only asserted.
