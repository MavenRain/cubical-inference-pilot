# Branching identity paths

A delivery card names a local label. Two hubs forward it to the same parcel. Can both routes justify the same tracking number or receipt? What if only the second hub is wrong?

The retriever checks all reachable branches of that label before accepting a field. For every positive witness, Errand and Rzk check a path for each route and compare the dependent transfers. The [worked example](../GUIDE.md#branching-identity-paths) follows one such [receipt](Q-A10-receipt.rzk) through a split and a join.

## Results

The [protocol](PROTOCOL.md) fixes 48 source cards, 96 queries, 192 field requests and a shortlist of four. The [bank](../bridges/labeled.json), [blind queries](../bridges/blind.json), [frozen Qwen roles](../bridges/qwen.json), [Nomic scores](../bridges/nomic.json) and [cache seal](../bridges/seal.json) come from the earlier bridge benchmark. The registries are synthetic. There is no training, weight editing or live inference.

| Registry and method | Supplied, correct / answerable | Replay, correct / answerable | Correct refusals in either run | False accepts in either run |
|---|---:|---:|---:|---:|
| First target only, roles | 100 / 100 | 95 / 100 | 68 / 92 | 24 |
| Full, roles | 100 / 100 | 95 / 100 | 92 / 92 | 0 |
| Full, guided vectors | 100 / 100 | 95 / 100 | 92 / 92 | 0 |
| Full, plain vectors | 100 / 100 | 95 / 100 | 92 / 92 | 0 |
| Full, exhaustive scan | 100 / 100 | 95 / 100 | 92 / 92 | 0 |
| Field intervention, roles | 84 / 84 | 80 / 84 | 108 / 108 | 0 |
| Field intervention, exhaustive scan | 84 / 84 | 80 / 84 | 108 / 108 | 0 |

The [first-target control](first.json) projects each relay to its first declared successor. It keeps all other rows, including those that become unreachable. This deliberately removes evidence. The first route is valid in every test of a missing, disagreeing or cyclic second route. In each of four groups, both fields of queries 04, 05 and 06 are falsely accepted under that projection. Following both routes removes exactly those 24 answers. All previously correct transfers remain.

The [supplied report](results.json) and [replay report](qwen-results.json) list predictions and exact differences by query and field. No method returned a wrong value on an answerable field. All three full-graph shortlists matched the exhaustive field decisions for this catalog order. Replay recovered 59 of 64 tracking numbers and all 36 receipts. Eight replay queries had no role binding. None of the bound roles differed from the supplied roles.

This tests the effect of checking additional evidence. The catalog order is fixed, including ties. The results do not establish the relative quality of the rankers on new data or other tie orders. The [earlier order experiment](../routes/README.md#catalog-order) shows why that matters.

## Change one branch

The [primary registry](registry.json) and [field intervention](field-registry.json) each contain 156 records. The intervention changes only the confirmations on the second branch in each of four repeated groups. The [primary key](../bridges/key.json) and [intervention key](../routes/field-key.json) have different denominators.

| Source suffix | Evidence changed on the second branch | Field withheld | Queries affected in each group |
|---|---|---|---|
| 02 | Different receipt number at the terminal | Receipt | 02 |
| 03 | Different tracking number at the relay | Tracking | 03 and 22 |
| 09 | Completed interval ends one second later | Receipt | 09 |

The other field on each source remains eligible. With supplied roles, 16 answers disappear. In the replay, Q-D22 was already unbound, so 15 disappear. Every change is an additional correct refusal under the intervention key. The replay now recovers 52 of 56 tracking numbers and all 28 receipts. See the [supplied](field-dual.json) and [replayed](qwen-field-dual.json) traces.

## Registry format

Use the [same card and query format](../bridges/README.md#input-contract) as before. In `branch-graph-v1`, a relay supplies a `next` array of one or two marks. Each is required. A terminal omits `next` and supplies a claim. A relay may also have a claim, called a shortcut. Here is a small complete registry for S-A02, with parcel claims only.

```json
{
  "schema": "branch-graph-v1",
  "nodes": [
    {
      "mark": {"source": "S-A02", "alias": {"issuer": "DOCK", "code": "A-02", "slip": "V-A02"}},
      "next": [
        {"source": "D-A02", "alias": {"issuer": "DEPOT", "code": "A-02", "slip": "D-V-A02"}},
        {"source": "H-A02", "alias": {"issuer": "RELAY", "code": "A-02", "slip": "H-V-A02"}}
      ]
    },
    {
      "mark": {"source": "D-A02", "alias": {"issuer": "DEPOT", "code": "A-02", "slip": "D-V-A02"}},
      "claim": {"parcel": {"carrier": "PLOVER", "id": "A-732"}}
    },
    {
      "mark": {"source": "H-A02", "alias": {"issuer": "RELAY", "code": "A-02", "slip": "H-V-A02"}},
      "claim": {"parcel": {"carrier": "PLOVER", "id": "A-732"}}
    }
  ]
}
```

* Each registry has at most 192 rows. Each path visits at most four records including the terminal, giving at most eight complete paths per source. Older `route-graph-v1` inputs keep their single-successor format and output schema.
* Look up each mark by issuer and local code. Require exactly one row, the expected record ID and the expected slip. Repeated targets are ambiguous. Repeating a key on the current path is a cycle. Two paths reaching the same key independently may share the suffix.
* A missing, ambiguous, cyclic, overlong or mismatched route blocks both fields on that card. Every terminal and shortcut must agree on carrier and parcel. The source supplies the values. Registry claims can restrict a field but cannot add a missing one. A receipt confirmation includes the completed occurrence and exact interval. The full catalog still participates in dispute checks.
* A `branch-retrieval-v1` result exposes `identities`. A branched row gives `route.parcel`, `route.paths` and `withheld`. Each path includes its ordered marks and the positions with direct claims. A single path has status `linked`. A rejected identity carries a reason and no route. Direct cards need no registry path.
* Single-query exports use `branch-bundle-v1` for a branching registry and `route-bundle-v1` for an older graph. Each item in `witnesses` includes the supporting source, its route evidence and the two checked programs. A query with no supported fields returns an empty witness list.

The primary bank contains eight direct cards, 28 admitted cards with more than one complete path and 12 rejected cards. Four have missing successors, four have parcel conflicts and four cycle.

We reversed the registry rows and the successor order at every split, keeping the source catalog fixed. All eight full-graph outputs matched byte for byte. That covers roles, guided vectors and plain vectors on the primary registry, plus roles on the intervention registry, each with supplied and replayed roles. The Q-A10 and Q-A11 proof bundles also matched. The first-target control deliberately depends on declaration order.

## What the squares check

The [resolver](../route-graph.lang) orders the two successors by their issuer and code key. This fixes a reference path and a reproducible order for the others. The [admission rule](../route-admit.lang) tests every claim on every path. The [comparison planner](../route-paths.lang) keeps one shortcut per distinct prefix. The claim before a split occurs once, and the same claim reached through two different prefixes occurs twice.

For each accepted field on a source with `p` complete paths and `s` distinct shortcut prefixes, generate `p - 1 + s` comparisons to the first complete path. Each comparison has three parts.

1. **Assignment.** An endpoint pairs a registration with the parcel. `rebase` takes a path at the exact successor registration and carries the parcel component back to the current registration. An identity square compares the two resulting paths at the original mark.
2. **Index.** Project the square to the parcel for tracking. For a receipt, include the completed occurrence and interval. If a claim constrains the requested field, its value and any required occurrence appear in the generated field endpoint.
3. **Field.** The generic `lift-square` gives an outer `PathP` whose two ends are dependent transfers. At each position in the comparison, the inner `PathP` carries the value along the corresponding index path.

In this discrete model the rebased assignments agree by computation. The concrete identity squares are constant in the comparison dimension. This checks the particular encoded endpoints and transfers. It gives no general uniqueness theorem for arbitrary paths. It also cannot detect a consistently false registry.

The host checks registration, completeness, duplicates, cycles, depth and cross-card disputes. A [child checker](../route-check.lang) rebuilds a proposed transfer from the graph, source and query. The [ordered receipt](../route-wire.lang) includes the verification mode and a digest of the tasks with every traversed claim and mark. Dropping, substituting or repeating a branch changes the digest. A digest binds the response to the tasks, without authenticating the registry. Errand and Rzk check each positive witness in `dual` and `exportProofs`. Refusals and the exhaustive policy scans have no proof certificates.

## Proof counts

One field answer can have several supporting sources. Each source contributes a separate checked program pair. Within each pair, distinct routes are compared to a common reference. The [audit](../branch-audit.lang) rebuilds the ledger, compares it with the saved traces, and checks each hit against the shortlist, masks and source value. It counts comparison obligations from the resolved paths.

| Role lookup | Direct hits | Branched hits | Complete registry paths | Complete path comparisons | Shortcut comparisons |
|---|---:|---:|---:|---:|---:|
| [Supplied](roles-dual.json) | 20 | 88 | 248 | 160 | 48 |
| [Replay](qwen-roles-dual.json) | 20 | 83 | 230 | 147 | 46 |
| [Supplied, field intervention](field-dual.json) | 20 | 72 | 216 | 144 | 32 |
| [Replay, field intervention](qwen-field-dual.json) | 20 | 68 | 200 | 132 | 32 |

For example, 100 answers in the first row needed 108 program pairs. The 88 with branching certificates have 248 complete paths, so they need 248 minus 88 comparisons between complete paths. Adding 48 shortcuts gives 208 dependent field squares. The audit's `linkedHits` includes every hit that uses the registry. Here all of them are also counted in `branchedHits`.

## Proof size

The [width experiment](../branch-width.lang) uses the same seven registry rows, source S-A10, query Q-A10, parcel and path length of four. Only the number of choices per layer and the optional confirmations change. In the last case every relay supplies a claim. The [measurement program](../branch-size.lang) requests both checked transfers and counts their UTF-8 bytes, excluding JSON framing. See the [raw measurements](sizes.json).

| Complete paths | Shortcuts | Comparisons per field | Tracking, Errand | Tracking, Rzk | Receipt, Errand | Receipt, Rzk |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 28,207 | 7,587 | 28,471 | 8,209 |
| 2 | 0 | 1 | 30,904 | 9,635 | 31,244 | 10,336 |
| 4 | 0 | 3 | 36,298 | 13,676 | 36,790 | 14,535 |
| 8 | 0 | 7 | 47,094 | 21,713 | 47,890 | 22,888 |
| 8 | 7 | 14 | 61,945 | 33,747 | 63,185 | 35,387 |

The largest receipt checks seven alternative complete paths and seven shortcuts. Even a successful Rzk run logs each declaration. Its progress stream exceeded the former 8 KiB cap, so the checker now allows 16 KiB for that stream. The timeout, JSON diagnostics limit and required final agreement check are unchanged. These program lengths are specific to this fixture.

## Offline replay

Run from the repository root with [Errand](../README.md#try-it-offline), [Rzk](../GUIDE.md#obtaining-a-dedekind-witness) and SQLite on `PATH`. The measurements used Errand `2d780b6` and Rzk 0.11.5. No model server is needed.

```sh
langc run routes.lang inspect roles bridges/labeled.json branches/registry.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json branches/registry.json
langc run routes.lang dual guided bridges/blind.json branches/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
langc run routes.lang dual roles bridges/labeled.json branches/field-registry.json
rzk typecheck branches/Q-A10-receipt.rzk
```

Use `inspect` for host decisions and `search` to check accepted hits with Errand alone. The [existing methods](../routes/README.md#offline-replay) and argument order also work with a branching registry. Generate the two standalone receipt programs with `branchErrand` and `branchRzk`.

```sh
langc run route-example.lang branchErrand
langc run route-example.lang branchRzk
langc run route-report.lang branchSupplied
langc run route-report.lang branchReplayed
langc run branch-audit.lang count branches/registry.json branches/roles-dual.json
langc run branch-audit.lang count branches/field-registry.json branches/qwen-field-dual.json
langc run branch-size.lang study
```

The [fixture generator](../branch-fixtures.lang) prints the primary graph with `full`, the changed graph with `intervention` and the first-target projection with `firstOnly`. To repeat the order check, save the output of `reversed` or `reversedFields` and supply it in place of the corresponding registry in a `dual` command.

### Verification

```sh
langc check --json branch-graph-laws.lang
langc check --json branch-input-laws.lang
langc check --json branch-admit-laws.lang
langc check --json branch-wire-laws.lang
langc check --json branch-path-laws.lang
langc check --json branch-bank-laws.lang
langc check --json branch-width.lang
langc check --json branch-samples.lang
langc run branch-tests.lang checks
langc run branch-tests.lang examples
langc run branch-tests.lang snapshots
langc run branch-tests.lang coverage
langc run branch-mutations.lang checks
```

The [negative tests](../branch-mutations.lang) keep the reference path intact. They change a registration on the second path, the second terminal parcel, a receipt in a branch square and a receipt in a post-merge shortcut square. Both compilers must reject each change with the expected type diagnostic.

The longer suites regenerate all ten bounded runs and compare their output bytes with the saved files. Each command runs both supplied and replayed roles.

```sh
langc run branch-tests.lang controlProofs
langc run branch-tests.lang roleProofs
langc run branch-tests.lang fieldProofs
langc run branch-tests.lang vectorProofs
langc run branch-tests.lang guidedProofs
```

## Next experiment

The current proof compares every alternative with a fixed reference. Take three routes A, B and C from the four-route Q-A11 case. Construct the direct comparison A to C and the composite of A to B with B to C. Ask for a cube between these two squares, with fixed boundary paths, then lift it to the indexed field. Change one intermediate face to test that both checkers reject an incompatible boundary. Measure the extra proof size against the current reference-based construction.
