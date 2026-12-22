# Evidence-guided vector-to-path retrieval

**What should take the fourth slot?** In the [previous experiment](../hybrid/README.md) different parcels shared a sentence and the right source could rank fifth. Here we give one of four candidate slots to the first source with the requested carrier and parcel ID. We also test two ways to choose candidates without vectors.

On this new bank the reservation recovered 40 answerable fields and lost four relative to vector ranking with supplied roles. It got 112 of 116 right. **Looking up the complete occurrence matched the exhaustive scan**, including when Qwen supplied the query roles. It did so with fewer candidate records, no cosine scores and the same proof obligations.

These are controlled examples with supplied identifiers. Their construction favors exact lookup. There is no case in which a missing or unseen parcel key alone permits a transfer. These results cannot establish how the methods would compare on unstructured text or noisy records.

## Two queries explain the tradeoff

Inspect the [source and query records](labeled.json) alongside the [guided results](guided-dual.json) and [occurrence results](occurrence-dual.json).

| Query | Vector order | Reserved source | Displaced | Effect |
|---|---|---|---|---|
| `Q-N05` | `D-NL, D-NK, D-NA, D-NB` | `D-NE` | `D-NB` | Recovers tracking `T-N05` and receipt `R-N0E` |
| `Q-N10` | `D-NG, D-NH, D-NI, D-NJ` | `D-NF` | `D-NJ` | Keeps tracking `T-N06`, loses receipt `R-N0J` |

For `Q-N05`, five records A through E share a description. K even reuses the bare ID `N-5` under another carrier. The full parcel key `KESTREL/N-5` identifies E. Its witness changes the participant order from Briar, Lionel, Noemi to Noemi, Lionel, Briar. Both orders resolve to the same sender, courier and recipient. The [standalone receipt proof](Q-N05-receipt.rzk) has a path between the delivery indices and a `PathP` carrying the view and receipt along that path.

For `Q-N10`, F through J are deliveries of one reusable case. The first parcel record F displaces J, the only record with the requested occurrence. G through J have identical text. The occurrence method starts with F, G, H, I and replaces I with J. Four sources support tracking and only J supports the receipt. The same displacement costs the guided method receipts for `Q-N23`, `Q-S10` and `Q-S23`.

## Experiment

The [protocol](PROTOCOL.md) fixes the bank design, methods and budget before model capture. The [generator](../evidence-bank.lang) has four groups of 12 sources and 24 queries. Each query requests tracking and receipt, even when the role extractor declines. The independent [answer table](../evidence-gold.lang) declares the expected values and disputes by case. No weights were trained or changed.

| Method | How candidates are chosen |
|---|---|
| Vector | Keep the four largest text cosine scores, rounded to billionths. Break ties in source order. |
| Parcel | Keep up to four records in source order under the exact carrier and parcel ID. |
| Guided | Start with vector ranking. Reserve a place for the first parcel match. |
| Occurrence | Start with parcel lookup. Reserve a place for the first exact completed event with that parcel, event ID and time window. |
| Exhaustive | Inspect the full catalog directly as a reference, without either candidate index or the dispute index. |

A reservation leaves an existing candidate in position. If the reserved source is absent, append it after at most the first three. A missed lookup leaves the base list unchanged. The two metadata methods have an empty base when there is no parcel match. An occurrence lookup can reach beyond the first four parcel records. Both fields share one bounded list. There is no retry.

The [candidate indexes](../evidence-index.lang) use public evidence only. Roles, values and the answer key cannot choose candidates. After selection, the [field checks](../hybrid-core.lang) require role agreement and the right identity for each field. A catalog-wide [dispute index](../hybrid-index.lang) can veto a transfer even when the conflicting record falls outside the shortlist. Only a selected source can supply a value. Proofs check transport given the recorded roles and keys. They cannot establish that a sentence is true or that a recorded identifier is authentic.

## Results

Correct transfers per answerable field are below. A miss includes a refusal on an answerable field. There were **zero wrong values and zero transfers on negatives** in every row. Each row correctly refused all 76 unanswerable requests, 28 for tracking and 48 for receipts, including four disputes of each kind. A source witness supports one transfer. Multiple witnesses for the same query and field count once in the answer columns.

| Roles | Method | Tracking / 68 | Receipt / 48 | Total / 116 | Misses | Sources checked |
|---|---|---:|---:|---:|---:|---:|
| Supplied | [Vector](vector-dual.json) | 44 | 32 | 76 | 40 | 188 |
| Supplied | [Parcel](parcel-dual.json) | 68 | 40 | 108 | 8 | 224 |
| Supplied | [Guided](guided-dual.json) | 68 | 44 | 112 | 4 | 224 |
| Supplied | [Occurrence](occurrence-dual.json) | 68 | 48 | 116 | 0 | 232 |
| Supplied | [Exhaustive](results.json) | 68 | 48 | 116 | 0 | Reference |
| Qwen | [Vector](qwen-vector-dual.json) | 43 | 31 | 74 | 42 | 183 |
| Qwen | [Parcel](qwen-parcel-dual.json) | 63 | 40 | 103 | 13 | 216 |
| Qwen | [Guided](qwen-guided-dual.json) | 63 | 43 | 106 | 10 | 215 |
| Qwen | [Occurrence](qwen-occurrence-dual.json) | 63 | 47 | 110 | 6 | 223 |
| Qwen | [Exhaustive](qwen-results.json) | 63 | 47 | 110 | 6 | Reference |

Both checkers verified all 1,705 supporting transfers across the eight bounded runs, including repeats across methods. The exhaustive reference evaluates the field policy only. The [supplied](results.json) and [Qwen](qwen-results.json) reports include all 192 decisions per method, metrics by field and the query and field for every paired change under `guidedVs`.

| Compared with | Guided gains, supplied | Losses | Guided gains, Qwen | Losses |
|---|---:|---:|---:|---:|
| Vector | 40 | 4 | 36 | 4 |
| Parcel | 4 | 0 | 3 | 0 |
| Occurrence | 0 | 4 | 0 | 4 |
| Exhaustive | 0 | 4 | 0 | 4 |

Guidance changed 54 lists. Reserving by occurrence changed eight parcel lists. The four supplied gains over parcel lookup came from the two groups with distinguishing location words. For instance, in `Q-E10` vector ranking puts J first, so adding F preserves J. Plain parcel lookup ends at I.

### Where the differences came from

Each two-digit suffix occurs in four groups. Counts use supplied roles. Unanswerable fields stay in the requests column.

| Query suffix | Requests | Answerable | Vector | Parcel | Guided | Occurrence |
|---|---:|---:|---:|---:|---:|---:|
| 01 to 05, same description across parcels | 40 | 36 | 12 | 36 | 36 | 36 |
| 06 to 10 and 23, repeated parcel | 48 | 48 | 48 | 40 | 44 | 48 |
| 11 and 12, reused ID and dispute | 16 | 12 | 4 | 12 | 12 | 12 |
| 13 and 18 to 21, tracking only | 40 | 20 | 12 | 20 | 20 | 20 |
| 14 and 24, missing evidence | 16 | 0 | 0 | 0 | 0 | 0 |
| 15 and 16, unseen key or carrier | 16 | 0 | 0 | 0 | 0 | 0 |
| 17 and 22, incompatible roles | 16 | 0 | 0 | 0 | 0 | 0 |

### Role extraction

The [blind bank](blind.json) removes query roles while keeping source roles, sentence text and evidence fixed. Frozen Qwen proposed roles for the 96 queries. Three responses left a role unresolved. The other 93 received a cyclic name substitution check. Two failed agreement. All 91 confirmed assignments agreed with the hidden labels.

The [recorded replies](qwen.json) left `Q-E19`, `Q-S19` and `Q-W19` unresolved. `Q-N19` and `Q-E23` failed the exchange check. The four cancelled events still had valid parcel tracking, and `Q-E23` had two answerable fields. These six requests explain the entire gap between the Qwen occurrence result and the supplied exhaustive scan. No rejected query borrows a role from the labeled run.

## Cost

[Raw timings](timings.json) contain three runs per bounded method and role setting plus one timed dual check each for guided and occurrence with supplied roles. Times below are medians in milliseconds for all 96 queries in a single process. Each column is computed independently. Bank loading, role extraction or replay, reporting, proof checks and process startup are outside the policy totals.

| Roles | Method | Cache and cosine | Rank | Candidate index | Lookup | Dispute index | Fields | Policy total |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Supplied | Vector | 2638.10 | 83.05 | 0.02 | 0.13 | 1.46 | 96.76 | 2819.58 |
| Supplied | Parcel |  |  | 0.31 | 0.28 | 1.50 | 56.96 | 59.07 |
| Supplied | Guided | 2594.93 | 83.38 | 0.32 | 0.38 | 1.32 | 100.94 | 2781.28 |
| Supplied | Occurrence |  |  | 1.03 | 1.62 | 1.43 | 58.01 | 61.96 |
| Qwen | Vector | 2561.45 | 83.16 | 0.02 | 0.11 | 1.31 | 90.56 | 2749.66 |
| Qwen | Parcel |  |  | 0.32 | 0.30 | 1.35 | 52.70 | 54.77 |
| Qwen | Guided | 2700.59 | 83.98 | 0.30 | 0.37 | 1.33 | 93.72 | 2882.98 |
| Qwen | Occurrence |  |  | 0.96 | 1.71 | 1.40 | 53.35 | 57.33 |

The two vector methods validate the cache and compute 4,608 exact cosine scores in SQLite. Blank cells mean the method skips that stage. Vector alone pays the timer overhead for selecting no candidate index. Lookup gathers the base and any reservation. The fields stage forms the final list, checks both fields of each selected record for bound queries and applies the dispute veto.

With supplied roles, vector and guided each selected 384 candidates and checked 768 candidate-field pairs. Parcel and occurrence each selected 196 and checked 392 pairs. With Qwen, selection stayed fixed but unbound queries reduced those checks to 728 and 376 respectively. A full scan considers 9,216 pairs with supplied roles and 8,736 with Qwen. These counts exclude constructing the dispute index from all 48 sources.

The separate dual checks took **82.76 seconds** for 224 guided witnesses and **82.05 seconds** for 232 occurrence witnesses. They include preparing proof jobs, worker processes, both checkers and validating the responses. Proof time dominates these small runs. The timings describe this implementation and machine, including the cost of reading and validating frozen vectors. They do not predict latency in a service with an in-memory vector index.

## Replay offline

Run these commands from the repository root with `langc` on `PATH`. Vector scoring also needs SQLite with JSON and math functions. Dual verification and proof export need `rzk`. This experiment used SQLite 3.51.0 and Rzk 0.11.5. Replay uses no model server.

```sh
langc run evidence-report.lang compare evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence-report.lang compare evidence/blind.json evidence/nomic.json evidence/seal.json evidence/qwen.json
langc run evidence.lang inspect parcel evidence/labeled.json
langc run evidence.lang inspect guided evidence/blind.json evidence/nomic.json evidence/seal.json evidence/qwen.json
langc run evidence.lang search occurrence evidence/labeled.json
langc run evidence.lang dual guided evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence.lang exportProofs Q-N05 guided evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence.lang exportProofs Q-N10 occurrence evidence/labeled.json
rzk typecheck evidence/Q-N05-receipt.rzk
```

`compare` accepts only the fixed evaluation banks. It reports policy predictions. The [retriever](../evidence.lang) works on other banks in the [hybrid format](../hybrid/README.md) with 1 to 48 sources, 1 to 96 queries and unique IDs. Use `vector` or `guided` with a bank, frozen response and seal. Use `parcel` or `occurrence` with just the bank. Append a trusted Qwen transcript to either form to use replayed query roles. The [guide](../GUIDE.md#evidence-guided-retrieval) explains the output and verification modes.

### Reproduce checks and timing

The [test suite](../evidence-tests.lang) checks invalid inputs, compares the generated banks, answer key and both reports byte for byte, and joins each prediction to its checked output by query and field. The proof suites rerun both role settings for each method. The example suite checks the receipt program against the export and covers the lost and recovered receipt. Expect several minutes for full verification.

```sh
langc check --json evidence-laws.lang
langc check --json evidence-index-laws.lang
langc check --json evidence-run-laws.lang
langc check --json evidence-score-laws.lang
langc run evidence-tests.lang checks
langc run evidence-tests.lang replay
langc run evidence-tests.lang examples
langc run evidence-tests.lang vectorProofs
langc run evidence-tests.lang parcelProofs
langc run evidence-tests.lang guidedProofs
langc run evidence-tests.lang occurrenceProofs
langc run evidence-time.lang measure guided evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence-time.lang measure occurrence evidence/blind.json evidence/qwen.json
langc run evidence-time.lang measureDual occurrence evidence/labeled.json
```

### Frozen inputs

The [Nomic response](nomic.json) contains 144 vectors of dimension 768, with the sources first. `langc run hybrid-vectors.lang prepare evidence/labeled.json` reproduces the input request. Its bytes are identical for `blind.json`. The [seal](seal.json) binds the request and response by SHA-256. The [Qwen parser](../hybrid-roles.lang) validates IDs, order and prompt hashes, then replays the replies. These checks rely on a trusted capture.

On 22 December 2026 the local model tags resolved to the following digests.

| Model | Format | Digest |
|---|---|---|
| `nomic-embed-text:latest` | F16 | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |
| `qwen3:4b-instruct-2507-q4_K_M` | Q4_K_M | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |

Nomic reported 3,095 tokens and 2.080 seconds, including 0.528 seconds loading. The 189 Qwen calls took 386.60 seconds wall time including process and workload checks. The [capture instructions](../hybrid/README.md) apply to either bank. A new inference run can differ. The checked-in responses define these measurements.

## Next experiment

Try incomplete **source** metadata with independently verifiable alternatives. Keep a clean query key and provide some records with a trusted alias or manifest link instead of a directly joinable key. Compare exact lookup, lookup through those links and vector proposals at the same budget. Require a checked link before any value moves. Include missing, ambiguous and incorrect links that must lead to refusal. This isolates a concrete question about vectors. Can they surface the right evidence when a direct lookup cannot?
