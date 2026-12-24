# Replay M4 offline

Run these commands from a clean checkout at the repository root. Put [the pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH` for the workers as well as the top-level command. The [protocol](PROTOCOL.md) fixes the evidence, comparisons and scoring rule. The [results](README.md) link to the saved traces. No model server is needed.

## Start with the saved runs

```sh
shasum -a 256 -c ranking/inputs.sha256
langc run ranking-verify.lang summaries
langc run ranking-study.lang compare primary supplied
langc run ranking-study.lang totals field qwen path
```

The first command checks the input files, including the two value keys. The second regenerates the four comparison files from the 16 saved traces and expects `{"verified":4}`. The last two commands print one comparison and one arm's scores. This checks the arithmetic and record alignment. Use a retrieval replay below to check where the traces came from.

## Run one ranking

```sh
langc run ranking-search.lang search primary supplied path
langc run ranking-verify.lang replayOneArm primary supplied path
```

The first command prints a fresh trace. The second runs the search again and compares it byte for byte with [the saved trace](primary-supplied-path.json). Run either one independently. Use these arguments in order.

| Argument | Choices |
| --- | --- |
| Registry | `primary` for the original graph or `field` for the second-branch change |
| Roles | `supplied` or `qwen` for the frozen replay |
| Ranking | `vector`, `structured`, `path` or `off` |

The [driver](../ranking-search.lang) uses eight [workers](../ranking.lang) in sequence, each with 12 queries, two fields and all 48 sources. Batching bounds the Errand interpreter's memory and fuel use. Each worker reads the same inputs, validates the vector cache and bindings, and builds the full catalog dispute index. The driver checks headers, lengths and query/field order before assembling the 192 requests. For a smaller inspection use `langc run ranking.lang batch field supplied path 0`. Batches are numbered 0 through 7.

## Check the proofs

```sh
langc run ranking-examples.lang checks
langc run ranking.lang exportProof primary supplied path Q-A02 receipt
langc run ranking.lang exportProof field supplied path Q-A02 tracking
```

The [example check](../ranking-examples.lang) regenerates five saved bundles and tries seven refused exports. Expect `{"bundles":5,"refusals":7}`. Each positive export contains its selection, the typed transfer description, and the checked Errand and Rzk programs. The two examples print [the primary receipt](Q-A02-primary-receipt.json) and [the surviving tracking number](Q-A02-field-tracking.json). Changing the last argument of the latter to `receipt` must exit 3 with `no-selected-transfer` on stderr and empty stdout.

## Rerun the experiment

```sh
langc run ranking-verify.lang replayAll
```

This is the slow check. It reruns every ranking, including all preselection and final proof checks, and compares all 16 traces and four summaries with the saved files. Expect `{"verified":20}`. A failed worker, a mismatched file or unexpected diagnostics stop verification. No replay overwrites saved results. Check the proof bundles separately with `ranking-examples.lang`. The [timings](times.csv) describe one run per condition and are excluded from byte comparisons.

## Inspect a decision

1. In a trace, find the `requests` row by `query` and `field`. The [selector](../ranking-order.lang) uses the signed cosine in billionths. `eligible` reports graph eligibility for the chosen source. It is null for Vector. A missing role binding gives `unbound`. An unresolved value conflict gives `disputed`. No usable match gives `no-match`.
2. Read `paths` for the local trials. This list includes losing proposals. [The proposal builder](../ranking-candidates.lang) resolves identity first, then takes the source's original field before the graph masks it. [The checker](../ranking-proof.lang) tests an Errand `PathP` with all required branches and shortcuts. A contradiction needs a single type mismatch at the corresponding endpoint plus conflicting registry evidence. An unrelated compiler failure aborts the run. No trial contributes a positive bit in the absence of a confirmed transport.
3. [The runner](../ranking-run.lang) applies the final decision to the chosen card only. Both checkers validate every accepted transfer via [the existing branch verifier](../route-wire.lang). A typed witness certifies the stated inputs and equations. It cannot validate a natural-language reading.
4. [The scorer](../ranking-score.lang) joins each request to the [source key](../ranking-key.lang) and the applicable value key. [The metrics](../ranking-metrics.lang) count a change of status or value as a decision change. A source change counts independently. `changedTrials` counts requests whose entire trial list differs. Compare Path with Path off to isolate use of the bit. Comparing Path with Structured also changes whether trials are constructed.

## Check laws and edge cases

```sh
langc check --json ranking-key-laws.lang
langc check --json ranking-order-laws.lang
langc check --json ranking-equivalence.lang
langc check --json ranking-candidates-laws.lang
langc check --json ranking-proof-laws.lang
langc check --json ranking-run-laws.lang
langc check --json ranking.lang
langc check --json ranking-search-laws.lang
langc check --json ranking-score-laws.lang
langc check --json ranking-metrics-laws.lang
langc check --json ranking-study-laws.lang
langc check --json ranking-verify-laws.lang
langc check --json ranking-examples.lang
langc run ranking-proof-laws.lang checks
langc run ranking.lang checkScores
```

The last two commands exercise two successful and two contradictory proposals, then check the reflexivity witness used for catalog ties on all 4,608 cached scores. [The equivalence laws](../ranking-equivalence.lang) state which comparisons reduce to the same choice and show a counterexample outside those conditions.
