# Frozen-vector retrieval benchmark

**When does a nearby sentence supply the right value?** The test bank has 16 stored deliveries, 32 queries and two requests per query. Of the 64 requests, 40 have an answer and 24 should be refused. Each query supplies roles and evidence. There is no language model extraction step, training or weight editing.

In Q01, Leon delivered an atlas from Mira to Hana. The same sentence appears in D01. But Q01 refers to the later delivery D03. Both sources have tracking number `T-701`. Only D03 has the right receipt, `R-803`. The annotated cosine for D01 was 0.972151671, above the calibrated receipt threshold of 0.959699409. Checking just D01 prevents the wrong receipt. Searching further recovers the right one.

## Results

[Protocol](PROTOCOL.md) · [Machine-readable metrics](results.json) · [Decisions by query](audit.json) · [Synthetic records](../bench-corpus.lang) · [Answer key](../bench-gold.lang)

| Rule | Issued / 64 | Correct / 40 | False transfers | Misses | Correct refusals / 24 | Coverage | Recall |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Nearest sentence | 64 | 33 | 31 | 0 | 0 | 100% | 82.5% |
| Sentence with cutoff | 30 | 19 | 11 | 18 | 16 | 46.9% | 47.5% |
| Nearest annotated sentence | 64 | 33 | 31 | 0 | 0 | 100% | 82.5% |
| Annotated with cutoff | 49 | 27 | 22 | 8 | 7 | 76.6% | 67.5% |
| Check nearest annotated candidate | 33 | 33 | 0 | 7 | 24 | 51.6% | 82.5% |
| Check all sources | 40 | 40 | 0 | 0 | 24 | 62.5% | 100% |

Coverage counts **all issued answers**, including errors. Recall counts correct transfers among answerable requests. A miss is a refusal on an answerable request. False transfers include both wrong values on answerable requests and answers on negatives. The JSON gives rates in basis points and uses `null` for undefined rates.

| Rule | Tracking correct / 24 | Wrong value | Answer on negative | Receipt correct / 16 | Wrong value | Answer on negative |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `text` | 20 | 4 | 8 | 13 | 3 | 16 |
| `text-cut` | 19 | 3 | 8 | 0 | 0 | 0 |
| `annotated` | 20 | 4 | 8 | 13 | 3 | 16 |
| `annotated-cut` | 16 | 2 | 7 | 11 | 3 | 10 |
| `annotated-check` | 20 | 0 | 0 | 13 | 0 | 0 |
| `full-scan` | 24 | 0 | 0 | 16 | 0 | 0 |

The two nearest-neighbor rows tie in aggregate but disagree on individual cases. Adding annotations fixed both fields in Q04 and tracking in Q25. It lost tracking in Q13 and both fields in Q29, where the sender and courier switch roles. The [audit](audit.json) retains both winners and their scores.

The cutoffs come from a separate bank of eight sources and twelve queries, with disjoint participants. The text cutoff was 0.887177138 for tracking. For receipts, calibration selected **refuse all** (`1000000001` on the integer scale). That avoided every false receipt transfer and missed all 16 valid receipts. The annotated cutoffs were 0.957453052 for tracking and 0.959699409 for receipts.

**What produced the gain?** The [field policy](../field-policy.lang) requires matching roles and parcel identity. A receipt additionally requires matching event, interval and completed status. Giving these facts to the encoder as text still permits near misses. Applying the policy directly filters them. The full scan gets its decisions without using vectors. Multiple eligible sources must agree on the value. In this run, 27 eligible tracking sources and 16 receipt sources yielded 40 distinct request answers.

The policy, Errand and dual runs agreed. Proof checking certifies the permitted change of coordinates and field transfer under the supplied assumptions. It cannot establish whether those assumptions are true. An exact database filter on these keys could also select these records. The experiment isolates retrieval on a small constructed bank. It does not measure general language understanding, robustness to noisy extraction or performance at index scale.

## Reproduce offline

Run from the repository root. Put [Errand](https://github.com/MavenRain/errand-lang/tree/2d780b6979a82f694330d180a5b9863e51c69ec1) and `sqlite3` on `PATH`. The [cosine query](cosine.sql) uses JSON functions, ordered aggregates and `sqrt`. Replay was tested with SQLite 3.51.0 on macOS 26.4 arm64. For `dual`, add [Rzk 0.11.5](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) to `PATH`. No model service is needed.

```sh
langc run bench-tests.lang numeric
langc run bench-tests.lang replay
langc run benchmark.lang compare policy
langc run benchmark.lang compare
langc run benchmark.lang compare dual
langc run benchmark.lang audit dual
langc run bench-time.lang measure dual
```

`policy` skips certificate generation. The default `errand` checks a fresh Errand witness for every eligible full-scan source. `dual` adds Rzk's Dedekind witness. The checked modes withhold the report on a failed check or unexpected transfer. See [how the two witnesses differ](../GUIDE.md#obtaining-a-dedekind-witness). The nearest-candidate check uses the same selection rule. There is no second round of certificates for it.

`compare dual` and `audit dual` emit [results.json](results.json) and [audit.json](audit.json) respectively on standard output. `replay` compares the two faster policy outputs with those files, allowing only the verification tag to differ. `numeric` checks small known cosines and rejects malformed inputs. For independent analysis, export the records, key and integer score matrices separately.

```sh
langc run bench-export.lang dataset
langc run bench-sim.lang similarities
langc run bench-paths.lang run policy
```

Each matrix is query-major with columns in source order. The four matrices are calibration text, test text, calibration annotated and test annotated. The last command lists eligible source IDs from the field scan alone.

## Where the time went

Five consecutive invocations of `langc run bench-time.lang measure dual` from a clean checkout gave these elapsed times. The [raw samples](timings.jsonl) are in nanoseconds, including the slower first replay.

| Stage | Work per run | Median | Min to max |
| --- | --- | ---: | ---: |
| Frozen vectors | 1,216 cosines, 933,888 coordinate products | 0.848 s | 0.790 to 2.260 s |
| Field scan | 1,024 candidate-field checks | 0.071 s | 0.068 to 0.245 s |
| Certificates | 43 Errand and 43 Rzk checks | 17.661 s | 17.117 to 19.356 s |

[Monotonic timers](../bench-time.lang) separate the stages. The first includes cache validation, reading JSON, starting SQLite, normalization, cosine computation and selecting winners across **both views and both splits**. For one view on the test bank alone there are 512 cosines shared by two fields. The second covers preparing records and checking **only the test bank**, 32 queries × 16 sources × 2 fields. The third covers generating and checking the eligible witnesses, including child processes and confirming their reported transfers. The nearest-only policy would check 64 pairs.

The timings exclude initial interpreter startup, embedding generation, threshold fitting and reporting. These workloads differ. They do not establish a speed ratio between a vector database and a path index. No persistent index is built here. The original Ollama batch included sources and queries together and reported 2.749 s total, including 1.146 s of model loading, for 8,436 prompt tokens. That is a single measurement without a separate indexing or query-time estimate.

## Exploratory shortlist

After the main comparison, we asked how often an eligible candidate appeared in the first `k` results. Run `langc run bench-shortlist.lang shortlist`. It uses the complete ranking and the eligible IDs from the full scan. The table counts requests with at least one eligible source. Both views gave these totals, with some differences in which queries they missed.

| Candidates per query | Potential field checks | Tracking / 24 | Receipt / 16 |
| ---: | ---: | ---: | ---: |
| 1 | 64 | 20 | 13 |
| 2 | 128 | 23 | 15 |
| 4 | 256 | 24 | 16 |
| 8 | 512 | 24 | 16 |
| 16 | 1,024 | 24 | 16 |

For the annotated ranking, the remaining misses at two candidates were Q01's receipt and Q31's tracking number. The first eligible source ranked third in both cases. Four candidates retained every valid answer here with one quarter of the potential field checks. This is a retrospective count. No speedup was measured. A shortlist can omit valid sources or hide a conflicting value beyond the cutoff. Test a fixed budget against a full scan on fresh records before relying on it.

The [follow-up on 48 sources](../hybrid/README.md) fixed the budget at four and used sentence text alone. It recovered 97 of 112 answerable fields with supplied roles. Repeated descriptions and disagreements outside the shortlist made the budget consequential.

## Frozen input and provenance

[The cached response](nomic.json) contains 136 vectors of width 768 from one batch to Ollama's `/api/embed` on 21 December 2026 (Pacific time). The model was `nomic-embed-text:latest`, F16, with manifest digest `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f`. A moving tag alone cannot identify the weights. The response includes timing metadata.

`langc run bench-input.lang prepare` emits the exact request including the trailing newline. Each view lists calibration sources, calibration queries, test sources and test queries, in order. Sentence-only comes first. The annotated view appends canonical role and evidence JSON. Source payloads, sample IDs and gold labels are excluded. The evaluator verifies both SHA-256 digests before scoring.

| File | SHA-256 |
| --- | --- |
| Request as printed | `b66b4a98732dd44352b4dfc853ec167cdfe9409e4c6c8d035d2b5354a379a57c` |
| `benchmark/nomic.json` | `b6699eda0152ed1f6c1c1bc64c529941348d13a0cd1892b276ab6f9d8f6584a8` |

For a separate capture, check the installed model digest and the shared Ollama service before using it. Defer if another model is loaded, a worker is stopping or the state is unclear. From the repository root, use fresh file names outside this checkout. The paths below assume the two files do not exist.

```sh
env OLLAMA_HOST=127.0.0.1:11434 ollama ps
pgrep -l -i 'ollama|llama|mlx_lm'
```

Only with an idle service or the same ready model, save a new batch separately.

```sh
langc run bench-input.lang prepare > ../pilot-request.json
curl --fail --silent --show-error --max-time 180 --header 'Content-Type: application/json' --data-binary @../pilot-request.json http://127.0.0.1:11434/api/embed --output ../pilot-response.json
```

Even if the coordinates are identical, server timings change the response hash. Preserve the original file for replay. A new model or corpus needs its own capture, calibration and report.
