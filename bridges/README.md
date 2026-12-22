# Retrieval through checked identity bridges

A source says “Vincent delivered a harp from Edith to Julian.” Its label says `DOCK / A-02`, slip `V-A02`. The query asks about parcel `PLOVER / A-732`. Which evidence connects them?

[One registry row](registry.json) assigns that parcel to the label on source `S-A02`. The reader checks the issuer, code, slip and source ID before using the assignment. Both proof programs carry that link through the parcel or delivery index. [Try the receipt](Q-A02-receipt.rzk) or [export both proofs](../GUIDE.md#checked-identity-bridges).

**The registry recovered 60 answerable fields missed by direct lookup.** Using participant roles to choose among deliveries recovered the other 20. Plain vectors also recovered all 100 in the original order, but dropped to 80 after a change to tie order alone. Reserving one verified match protected the vector method in this test.

## Results

The [protocol](PROTOCOL.md) fixed the bank design and five bounded policies before model capture. Four groups of 12 sources and 24 queries give 96 queries. Each asks for tracking and a receipt. The [key](key.json) specifies 64 answerable tracking requests and 36 answerable receipt requests, with 92 negatives including eight disputed fields. In one run a single shortlist of at most four sources serves both fields.

| Method | Tracking / 64 | Receipts / 36 | Total / 100 | Missed | Tracking with Qwen / 64 | Receipts with Qwen / 36 | Total with Qwen / 100 | Missed with Qwen |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Direct | 12 | 8 | 20 | 80 | 12 | 8 | 20 | 80 |
| Alias | 44 | 36 | 80 | 20 | 43 | 36 | 79 | 21 |
| Vector | 64 | 36 | 100 | 0 | 59 | 36 | 95 | 5 |
| Guided | 64 | 36 | 100 | 0 | 59 | 36 | 95 | 5 |
| Roles | 64 | 36 | 100 | 0 | 59 | 36 | 95 | 5 |
| Exhaustive | 64 | 36 | 100 | 0 | 59 | 36 | 95 | 5 |

Each method had **zero wrong values, zero false accepts and 92 correct refusals** per run. Every denominator includes the fields on unbound queries. The [supplied](results.json) and [replayed](qwen-results.json) scorecards contain all predictions and paired changes. `gained` and `lost` compare correct transfers on the same query and field, so a gain for `aliasVsDirect` means that alias lookup succeeded where direct lookup missed.

The frozen [Qwen transcript](qwen.json) contains 96 proposals and 89 follow-up checks with cyclically exchanged names. All 88 confirmed assignments agreed with the withheld roles. One review disagreed (`Q-A16`) and seven proposals were incomplete. The eight abstentions cost five tracking answers (`Q-A16`, `Q-B16`, `Q-C15`, `Q-D15`, `Q-D22`). The other three queries had no answer in either field.

These results apply to this synthetic bank. It supplies source roles, a trusted registry and structured query evidence. The four groups reuse a design. Their requests are related, and these scores do not estimate generalization to arbitrary text or records.

## Where the answers came from

Every method checks identity, roles and field ownership after candidate selection. An off-list source may veto a disputed field. Only a selected source may supply an answer. The exhaustive comparison scans all 48 positions with rejected payloads masked. It is a policy reference.

| Method | How the list is built | Checked output | With Qwen |
|---|---|---|---|
| Direct | First four explicit parcel matches. Reserve a place for an exact completed occurrence. | [Supplied](direct-dual.json) | [Replay](qwen-direct-dual.json) |
| Alias | The same lookup over direct and registered parcel IDs. | [Supplied](alias-dual.json) | [Replay](qwen-alias-dual.json) |
| Vector | Four highest frozen text cosines, rounded to billionths. Even a rejected record consumes its slot. | [Supplied](vector-dual.json) | [Replay](qwen-vector-dual.json) |
| Guided | Vector list with one place reserved for the first exact occurrence, falling back to the first admitted parcel match. | [Supplied](guided-dual.json) | [Replay](qwen-guided-dual.json) |
| Roles | Partition both alias lookup keys by sender, courier and recipient. An unbound query has no candidates. | [Supplied](roles-dual.json) | [Replay](qwen-roles-dual.json) |

Catalog order breaks ties. An existing reservation keeps its rank. Otherwise the method preserves up to three earlier candidates and appends the reserved one. There is no retry with a wider list.

* **Same code, different owners.** `Q-A02` receives tracking `T-A02` and receipt `R-A02` through `DOCK`. Code `A-02` under `HALL` belongs to source `S-A03` and parcel `PLOVER / A-481`. The issuer matters.
* **One disputed field.** `S-A01` and `S-A12` both support `T-A01` but disagree on the receipt. Direct retrieval lists only the first source. The full-catalog check still refuses the receipt. Alias retrieval checks two tracking witnesses for one answer.
* **Five couriers.** For `Q-A11`, the occurrence reservation replaces `S-A10` with `S-A11`. In `Q-A13`, only the parcel is supplied. Alias lookup has already filled its four slots, and none of those couriers matches. Both text ranking and the role index retrieve `S-A11`. Across the four groups the twenty alias misses are tracking fields on queries 13 to 17. Planned, cancelled, shifted or different events cannot justify a receipt.
* **No link.** Queries 04, 05, 06 and 23 test unregistered, ambiguous and mismatched records. Even the alternate parcel claim for 05 cannot choose between two registrations. Both vector methods proposed rejected sources 19 times per run. None supplied a field.

## What if the ties break differently?

This is a **post hoc sensitivity check**. Each group starts with six identical source sentences. The first three records are usable and the next three fail the identity rules. For `Q-A02`, `S-A12` ranks first and all six identical sentences score `925791141` in billionths. The three remaining slots go to the earliest three ties.

Rotate only those six records left by the indicated amount in each group. Keep all original IDs, assignments, queries and answers. All twelve banks produced the same embedding request bytes. The [order comparison](../bridge-order.lang) enforces this before reusing the score matrix.

| Offset | Plain vector | Guided | Plain vector with Qwen | Guided with Qwen |
|---:|---:|---:|---:|---:|
| 0 | 100 | 100 | 95 | 95 |
| 1 | 100 | 100 | 95 | 95 |
| 2 | 92 | 100 | 87 | 95 |
| 3 | 80 | 100 | 76 | 95 |
| 4 | 80 | 100 | 76 | 95 |
| 5 | 92 | 100 | 87 | 95 |

Each cell counts correct transfers out of the same 100 answerable requests. No false transfer appeared in any order. At offset 3 the top four for `Q-A02` are `S-A12`, `S-A04`, `S-A05`, `S-A06`. Guidance puts `S-A02` back. The [supplied](order.json) and [Qwen](qwen-order.json) reports name every gained and lost field. These rotations reuse the same queries, so they are sensitivity checks on one bank.

The twenty additional dual runs at offsets 1 through 5 checked 1,952 supporting transfers. This count is separate from the original comparison.

## Input contract

Use [labeled.json](labeled.json) or [blind.json](blind.json) as a template. A bank contains 1 to 48 sources and 1 to 96 queries with globally distinct IDs. Sources supply roles and at least one field value. Queries carry no values. Supply query roles or pass a matching replay transcript. The three people must still align with the text. The [reader](../bridge-input.lang) accepts either a direct record in the [hybrid format](../hybrid/README.md) or an alias record with no parcel key.

```json
{
  "source": "S-A02",
  "alias": {"issuer": "DOCK", "code": "A-02", "slip": "V-A02"},
  "parcel": {"carrier": "PLOVER", "id": "A-732"}
}
```

This is one row of the **separate** registry, an array of up to 96 assignments. In the source, `id` identifies the record and `alias` is a sibling of `evidence`. For a local label, the issuer uses the carrier grammar. Source ID, local code and slip use the code grammar in [field-types.lang](../field-types.lang). A tracking value alone needs no event. A receipt requires the event, interval and completed status.

[Resolution](../bridge-links.lang) groups assignments by issuer and code. It requires exactly one row, even if duplicate rows are identical. It then checks the slip and source ID. The query never selects the assignment. Malformed data fails input validation. A well-formed but unresolved label keeps its sentence and position, with its values masked.

| Source status | Count | May supply a field |
|---|---:|---|
| `direct` | 8 | Yes |
| `linked` | 28 | Yes |
| `unregistered` | 4 | No |
| `ambiguous` | 4 | No |
| `slip-mismatch` | 2 | No |
| `source-mismatch` | 2 | No |

## What the witness checks

1. The [retriever](../bridge.lang) returns source IDs and identity decisions. `inspect` reports eligibility. `search` requires Errand, and `dual` also requires Rzk. `exportProofs` returns both complete programs per supporting source for one query.
2. For each batch of up to 16 hits the [worker](../bridge-check.lang) receives the raw sources, bound queries, requested fields and registry. It rebuilds the assignments and field matches. The [parent](../bridge-certify.lang) checks the returned mode and digest over the ordered transfers and identities before emitting results.
3. In a [linked proof](../bridge-proof.lang), the two endpoints carry a record ID, issuer, local code, slip and parcel identity. [Errand](../bridge-types.lang) distinguishes components with tagged fibers. Rzk uses distinct data types. The path `bridge` compares the observed mark paired with the resolved parcel against the registry assignment. It never equates two identifier strings from different namespaces.
4. The parcel projection of that path gives the tracking index. For a receipt, the path also preserves the source occurrence. The other endpoint must agree with the requested event, time interval and completed status. The dependent field path carries the value along this index.

The reader and policy enforce registry uniqueness and catalog-wide disagreement checks. An exported witness checks a particular transfer under these assumptions. It cannot authenticate the issuer, validate an external registry or establish that a recorded event happened. A unique, internally consistent false assignment remains a risk.

## Work and timings

The [measurements](timings.json) contain three interleaved policy runs and one separately timed dual run for each method and role setting. Rows below show medians of the policy runs in milliseconds per 96 queries. The last column gives the single verification stage in seconds. The machine was shared. Differences between individual timing runs are noisy.

| Roles | Method | Slots / inspected | Resolve | Bind | Indexes | Score and rank | Lookup | Fields | Total ms | Proofs | Verify s |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Supplied | Direct | 56 / 56 | 5.47 | 21.81 | 1.70 | 0 | 1.62 | 13.42 | 43.78 | 20 | 7.79 |
| Supplied | Alias | 224 / 224 | 5.48 | 21.60 | 1.93 | 0 | 1.73 | 45.55 | 76.40 | 88 | 36.54 |
| Supplied | Vector | 384 / 384 | 5.50 | 21.59 | 1.16 | 3466.82 | 0.09 | 88.04 | 3586.64 | 108 | 42.41 |
| Supplied | Guided | 384 / 384 | 5.56 | 22.46 | 1.97 | 2800.84 | 2.00 | 86.28 | 2921.04 | 108 | 58.19 |
| Supplied | Roles | 76 / 76 | 5.66 | 21.61 | 2.29 | 0 | 2.14 | 24.79 | 56.48 | 108 | 55.07 |
| Qwen | Direct | 56 / 52 | 5.69 | 58.78 | 1.76 | 0 | 1.67 | 12.20 | 80.15 | 20 | 9.54 |
| Qwen | Alias | 224 / 207 | 5.58 | 58.54 | 1.92 | 0 | 1.61 | 41.70 | 109.87 | 87 | 40.19 |
| Qwen | Vector | 384 / 352 | 5.54 | 58.14 | 1.15 | 2668.96 | 0.09 | 79.00 | 2813.24 | 103 | 45.91 |
| Qwen | Guided | 384 / 352 | 5.32 | 58.25 | 1.93 | 2706.34 | 2.03 | 78.44 | 2852.10 | 103 | 43.25 |
| Qwen | Roles | 71 / 71 | 5.67 | 58.18 | 2.21 | 0 | 1.99 | 21.65 | 90.06 | 103 | 44.99 |

The [timer](../bridge-time.lang) starts after parsing the bank and registry. It covers resolution, role binding or replay, index construction, candidate retrieval and field inspection. Vector methods also validate cached inputs and compute 4,608 cosines. Index time includes the full-catalog dispute index. The total is the median of per-run sums, so columns need not add up. Model calls, startup and proof checking are excluded from that total.

Unbound queries consume no inspection work. The ten bounded runs checked **848 source-field transfers** in both languages, including 648 with identity bridges. Counts include repeated uses across methods and multiple supporting sources. The [exhaustive reference](../evidence-run.lang) is scored separately.

## Offline replay

Run from the repository root with [Errand](../README.md#try-it-offline) and [Rzk](../GUIDE.md#obtaining-a-dedekind-witness) on `PATH`. The recorded run used the Errand compiler at `2d780b6`, Rzk 0.11.5 and SQLite for cosine scores. No model server is needed.

```sh
langc run bridge-report.lang compare bridges/labeled.json bridges/registry.json bridges/nomic.json bridges/seal.json
langc run bridge-report.lang compare bridges/blind.json bridges/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
langc run bridge-order.lang supplied
langc run bridge-order.lang replayed
langc run bridge-time.lang measure roles bridges/labeled.json bridges/registry.json
langc run bridge-time.lang measureDual guided bridges/blind.json bridges/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
```

The comparison commands pin the bank and registry to the [fixture](../bridge-bank.lang). The [answer table](../bridge-gold.lang) is defined independently of source lookup. To check a rotated list directly, replace `3` with any offset from 0 through 5. For replay, generate `blind` and append `bridges/qwen.json` after the seal.

```sh
langc run bridge-order.lang labeled 3 > rotated.json
langc run bridge.lang dual vector rotated.json bridges/registry.json bridges/nomic.json bridges/seal.json
langc run bridge.lang dual guided rotated.json bridges/registry.json bridges/nomic.json bridges/seal.json
```

### Verification

```sh
langc check --json bridge-bank-laws.lang
langc check --json bridge-plan-laws.lang
langc check --json bridge-order-laws.lang
langc run bridge-tests.lang checks
langc run bridge-tests.lang replay
langc run bridge-tests.lang orderChecks
langc run bridge-tests.lang summaries
langc run bridge-tests.lang examples
langc run bridge-mutations.lang checks
langc run bridge-tests.lang directProofs
langc run bridge-tests.lang aliasProofs
langc run bridge-tests.lang rolesProofs
langc run bridge-tests.lang vectorProofs
langc run bridge-tests.lang guidedProofs
```

The [tests](../bridge-tests.lang) replay the fixtures, compare the scorecards to checked predictions and regenerate both sets of proof summaries. The [mutation suite](../bridge-mutations.lang) changes the source, issuer, code, slip, assigned parcel, event time or value in exported terms. It also puts a valid identifier in a field with the wrong type.

### Frozen inputs

The [Nomic capture](nomic.json) has 144 vectors of dimension 768, sources first. `langc run bridge-assets.lang prepare bridges/labeled.json` regenerates the request. The [seal](seal.json) binds request and response bytes. The role replay checks IDs, order, prompt hashes and exchanges. Both captures must come from a trusted source. See the [capture procedure](../hybrid/README.md) and use `bridge-assets.lang` for `prepare`, `seal` and `extract` with this bank.

| Model | Format | Captured digest |
|---|---|---|
| `nomic-embed-text:latest` | F16 | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |
| `qwen3:4b-instruct-2507-q4_K_M` | Q4_K_M | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |

Nomic reported 2,475 tokens and 1.744 seconds including 0.540 seconds to load. The 185 Qwen calls took 146.80 seconds wall time including process and workload checks. No training or weight changes were used.

## Next experiment

Test two-hop registration with a local label, a hub label and a carrier parcel. Where both a direct assignment and a chain exist, require a coherence square comparing the resulting transfers. Refuse cycles, missing hops and conflicting endpoints. Compare the role index and guided ranking under the same candidate budget and vary tie order from the start.
