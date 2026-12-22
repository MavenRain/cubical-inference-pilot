# Multi-hop identity bridges

A delivery card says `DOCK / A-02`. A question asks about `PLOVER / A-732`. The card has a direct registration and a forwarding instruction. Should retrieval stop at the first match?

**Follow the whole chain.** In this experiment, stopping at the source let 24 unsupported answers through. Following the chain blocked all 24. When only the receipt evidence disagreed, the retriever could still return a tracking number.

Try the [four-entry example](../GUIDE.md#multi-hop-identity-bridges), read its [standalone Rzk proof](Q-A10-receipt.rzk), or jump to the [offline replay](#offline-replay). The [protocol](PROTOCOL.md) specifies the comparisons and the later tie-order check.

## Results

The experiment uses the [existing synthetic bank](../bridges/README.md) of 48 sources and 96 queries. Every query asks for two fields. The primary [key](../bridges/key.json) has 64 tracking numbers, 36 receipts and 92 required refusals. A single shortlist of up to four cards serves both fields. The dispute check still considers all admitted sources.

| Primary experiment | With supplied roles | With frozen Qwen roles | Correct refusals in each run |
|---|---:|---:|---:|
| Role lookup, source claims only | 36 / 100 | 36 / 100 | 68 / 92 |
| Role lookup, full registry | 100 / 100 | 95 / 100 | 92 / 92 |
| Plain frozen vectors | 100 / 100 | 95 / 100 | 92 / 92 |
| Guided frozen vectors | 100 / 100 | 95 / 100 | 92 / 92 |
| Exhaustive policy scan | 100 / 100 | 95 / 100 | 92 / 92 |

**What the control measures.** The [flat projection](single.json) gives the existing single-hop retriever the 24 assignments made at source marks. It discards all forwarding information, including downstream contradictions. Direct cards remain available. This changes the available evidence. The [previous single-hop benchmark](../bridges/README.md#results) used a different, complete registry.

Restoring the chain recovered 64 additional answers with supplied roles and 59 with replayed roles, with no previously correct answer lost. It also removed 12 false tracking answers and 12 false receipts. No method returned an incorrect value on an answerable request.

In [Qwen replay](qwen-results.json), eight queries had no binding. Five cost an otherwise available tracking number (`Q-A16`, `Q-B16`, `Q-C15`, `Q-D15`, `Q-D22`). All 36 answerable receipts survived. All accepted role bindings matched the supplied annotations. The [supplied report](results.json) and [replay report](qwen-results.json) include predictions, counts and paired changes. `rolesVsSingle` counts changes on answerable fields. False accepts appear in the per-method metrics.

## Field disagreements

The [second registry](field-registry.json) keeps the same forwarding graph and parcels. It adds three pairs of field confirmations in each of the four groups. Each pair disagrees in one place.

| Example | Disagreement | Withheld | Still available |
|---|---|---|---|
| S-A02 | Root receipt `R-A92` vs terminal `R-A02` | Receipt for Q-A02 | Tracking `T-A02` |
| S-A03 | Relay tracking `T-A03` vs terminal `T-A93` | Tracking for Q-A03 and Q-A22 | Receipt `R-A03` for Q-A03 |
| S-A09 | Same receipt, interval ends one second apart | Receipt for Q-A09 | Tracking `T-A07` |

These changes remove 16 answers from the [field key](field-key.json). A registry confirmation constrains a value already on the card. It cannot supply a missing value.

| Role lookup | Tracking | Receipts | Correct refusals | False accepts |
|---|---:|---:|---:|---:|
| [Supplied](field-dual.json) | 56 / 56 | 28 / 28 | 108 / 108 | 0 |
| [Frozen Qwen](qwen-field-dual.json) | 52 / 56 | 28 / 28 | 108 / 108 | 0 |

The exhaustive scan made the same decisions. Exactly 16 answers disappeared with supplied roles and 15 in replay, where `Q-D22` was already unbound. `primaryVsIntervention.gained` lists the answers available in the primary run and withheld under the intervention, measured against the primary key. The intervention scores themselves use the revised key.

## Catalog order

Six source sentences in each group are identical. Rotating those records leaves the frozen embedding request unchanged. The [sensitivity check](../route-order.lang) verifies this byte for byte and applies all three policies to each rotation. The cells below count correct answers out of 100.

| Left rotation | Roles | Vector | Guided | Qwen roles | Qwen vector | Qwen guided |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 100 | 100 | 100 | 95 | 95 | 95 |
| 1 | 100 | 100 | 100 | 95 | 95 | 95 |
| 2 | 100 | 92 | 100 | 95 | 87 | 95 |
| 3 | 100 | 80 | 100 | 95 | 76 | 95 |
| 4 | 100 | 80 | 100 | 95 | 76 | 95 |
| 5 | 100 | 92 | 100 | 95 | 87 | 95 |

All 36 policy runs refused all 92 negative requests and returned zero wrong values. The [supplied rotations](order.json) and [Qwen rotations](qwen-order.json) include predictions and each method's gains and losses relative to offset zero. Tests compare offset zero with the dual-checked results. These are repeated measurements of one bank. No extra proofs are counted for the rotations.

## Input contract

Keep the [source and query format](../bridges/README.md#input-contract). A source supplies its roles and at least one value. It has either a parcel or an alias. A query carries its own identity evidence and no values. The graph is a separate trusted input. Here is a complete two-entry graph for `S-A02`.

```json
{
  "schema": "route-graph-v1",
  "nodes": [
    {
      "mark": {"source": "S-A02", "alias": {"issuer": "DOCK", "code": "A-02", "slip": "V-A02"}},
      "next": {"source": "H-A02", "alias": {"issuer": "RELAY", "code": "A-02", "slip": "H-V-A02"}},
      "claim": {"parcel": {"carrier": "PLOVER", "id": "A-732"}}
    },
    {
      "mark": {"source": "H-A02", "alias": {"issuer": "RELAY", "code": "A-02", "slip": "H-V-A02"}},
      "claim": {"parcel": {"carrier": "PLOVER", "id": "A-732"}}
    }
  ]
}
```

* A graph has 0 to 192 nodes. Look up each mark by issuer and local code. The row must be unique, including when duplicates are identical. Check its record ID and slip against the incoming mark. An intermediate record can exist only in the registry.
* A terminal has a `claim`. A relay has one mandatory `next` mark and may also have a direct `claim`, called a shortcut. A lookup visits at most four entries including the terminal. A shortcut never ends a lookup early.
* Each claim has a carrier and parcel ID. It can also constrain `tracking` or include `receipt`, `event`, an `interval` with integer `start` and `end`, and `status` equal to `completed`. See the [field registry](field-registry.json). Omit unused fields. Malformed optional evidence fails parsing.
* Repeating an issuer and code is a cycle. Missing or ambiguous entries, mismatched slips or record IDs, a fifth entry, a cycle or any parcel disagreement prevent the card from supplying either value. Its text remains rankable. Disagreements about a single field mask that field alone.

The [primary registry](registry.json) has 100 nodes for 48 source cards. Eight cards are direct, 28 resolve through a chain, and 12 fail. Four have missing successors, four have parcel conflicts and four cycle. See `identities` in [role lookup](roles-dual.json) for each status, route and withheld field. The [graph resolver](../route-graph.lang) handles identity. The [admission rules](../route-admit.lang) check the individual fields before retrieval.

## What the proof establishes

In the [worked receipt](Q-A10-receipt.rzk), `S-A10` goes through `H-A10` and `D-A10` to `Z-A10`. The three earlier records each claim the same parcel. The proof compares each shortcut to the complete chain, preserving the prefix needed to reach that shortcut.

1. **Assignment.** A registration contains a record ID, issuer, local code and slip. The terminal assignment anchors a path. Each `rebase` expects that path at the precise successor registration and re-expresses its parcel component at the preceding mark. The labels themselves can differ.
2. **Index.** The identity square compares two paths at the original registration. Project to the parcel for tracking, or pair it with the exact completed occurrence for a receipt. The projected paths must have the same endpoints.
3. **Dependent field.** `lift-square` lifts the index square to a `PathP` whose elements are themselves dependent paths. The two boundary transfers must agree at the same source and target. If a route also declares a value or occurrence for this field, the generated endpoint includes that claim.

The [Errand laws](../route-types-laws.lang) and Rzk definitions `rebase-compose` and `lift-square` are generic in the input paths. In these discrete examples, the accepted parcel paths agree by computation. The concrete identity squares are constant in the comparison dimension. The construction proves consistency of the encoded assignments and indexed transfers. It assumes the supplied registry and structured evidence are truthful. A consistently wrong registry can pass.

The host checks graph structure, uniqueness, depth and disputes. A [separate checker](../route-check.lang) rebuilds each proposed transfer from its raw source, query and graph. The parent checks an ordered batch receipt tied to the verification mode and a digest of the transfer tasks. The two type checkers run on positive witnesses. Refusals and the exhaustive policy scan have no proof certificates.

| Multi-hop runs | Direct hits | Linked hits | Hits with shortcuts | Shortcut comparisons |
|---|---:|---:|---:|---:|
| Primary, each of three supplied methods | 20 | 88 | 44 | 60 |
| Primary, each of three replay methods | 20 | 83 | 43 | 59 |
| Field intervention, supplied | 20 | 72 | 28 | 44 |
| Field intervention, replay | 20 | 68 | 28 | 44 |
| **Total across eight runs** | **160** | **653** | **317** | **445** |

A hit is one supporting source for a query and field. Multiple sources can support a single answer. The [audit](../route-audit.lang) checks shortlist membership, withheld fields and the order of shortcuts, then counts the comparisons implied by the saved routes. The 813 hits exclude the two flat controls, which also ran with both compilers.

## Offline replay

Run from the repository root with [Errand](../README.md#try-it-offline), [Rzk](../GUIDE.md#obtaining-a-dedekind-witness) and SQLite on `PATH`. The replay was tested with Errand `2d780b6` and Rzk 0.11.5. It uses [the Nomic cache](../bridges/nomic.json), [its seal](../bridges/seal.json) and [the Qwen transcript](../bridges/qwen.json). No training, weight edits, new model samples or model server are needed.

```sh
langc run routes.lang inspect roles bridges/labeled.json routes/registry.json
langc run routes.lang search roles bridges/labeled.json routes/field-registry.json
langc run routes.lang dual guided bridges/blind.json routes/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json routes/registry.json
rzk typecheck routes/Q-A10-receipt.rzk
```

Use `inspect` to see the policy, `search` to check positive hits in Errand, `dual` to run both checkers and `exportProofs` to obtain checked programs for one query. `direct` uses explicit parcel keys for candidates, `alias` adds resolved keys and `roles` also indexes participant roles. `vector` ranks frozen embeddings. `guided` reserves room for a matching key. For either vector method append the cache and seal after the graph. For blind queries append the matching transcript last.

### Verify the measurements

The [fixture generator](../route-fixtures.lang) has `registry`, `fieldRegistry`, `single` and `fieldKey` entries. The [report](../route-report.lang) scores the stored, dual-verified outputs and recomputes the exhaustive reference. It does not invoke the proof checkers. Use the proof suites below to independently regenerate and compare those outputs. The [order check](../route-order.lang) recomputes its six rotations from the fixed bank and cache.

```sh
langc run route-report.lang supplied
langc run route-report.lang replayed
langc run route-order.lang supplied
langc run route-order.lang replayed
langc run route-audit.lang count routes/roles-dual.json
```

| Dual run | Supplied roles | Frozen Qwen roles |
|---|---|---|
| Flat control | [single](single-dual.json) | [single](qwen-single-dual.json) |
| Role index | [roles](roles-dual.json) | [roles](qwen-roles-dual.json) |
| Plain vectors | [vector](vector-dual.json) | [vector](qwen-vector-dual.json) |
| Guided vectors | [guided](guided-dual.json) | [guided](qwen-guided-dual.json) |
| Field intervention | [field](field-dual.json) | [field](qwen-field-dual.json) |

### Run the tests

```sh
langc check --json route-graph-laws.lang
langc check --json route-input-laws.lang
langc check --json route-admit-laws.lang
langc check --json route-view-laws.lang
langc check --json route-types-laws.lang
langc check --json route-proof-laws.lang
langc check --json route-submit-laws.lang
langc check --json route-wire-laws.lang
langc check --json route-bank-laws.lang
langc run route-tests.lang checks
langc run route-tests.lang snapshots
langc run route-tests.lang examples
langc run route-tests.lang coverage
langc run route-tests.lang rotations
langc run route-mutations.lang checks
langc run route-tests.lang controlProofs
langc run route-tests.lang roleProofs
langc run route-tests.lang vectorProofs
langc run route-tests.lang guidedProofs
langc run route-tests.lang fieldProofs
```

The [mutation suite](../route-mutations.lang) alters a forwarded mark, a shortcut parcel, a tracking value, an occurrence time and a square in generated proofs. Each compiler must reject all five changes.

## Next experiment

Allow a registry to declare two independent forwarding branches. Start with one label that reaches the same parcel via two hubs. Verify that both branches agree on each field, retain the evidence for both routes, and distinguish a shared suffix from a cycle. Then break one branch at a time and measure safe refusals and proof size as the graph grows.
