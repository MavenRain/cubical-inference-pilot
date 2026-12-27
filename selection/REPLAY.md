# Replay the evidence selection study

From a clean checkout, put the [pinned Errand compiler](../README.md#try-it-offline)
at commit `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on
`PATH`. Run from the repository root. The offline check uses the frozen
replies and needs no model, server or network.

```text
langc run select-verify.lang verify
```

A successful replay prints

```json
{"comparisons":14,"corruptionsRejected":8,"proofRuns":2}
```

## What was frozen when

1. [`e52718e`](https://github.com/MavenRain/cubical-inference-pilot/commit/e52718e80fb29e81291771f4ac42d5396cbaac6f) records the [protocol](PROTOCOL.md),
   [three pastes](thread.md), [run facts](facts.txt), [comments](comments.json),
   [prompt](prompt.txt) and [scoring key](key.json).
2. [`0e67de2`](https://github.com/MavenRain/cubical-inference-pilot/commit/0e67de259145de38e58f144c495e2f70bca4066f) records the readers, [requests](requests.json),
   [source spans](catalog.json) and [six ordered readings](bank.rzk)
   before generation.
3. [`04f983b`](https://github.com/MavenRain/cubical-inference-pilot/commit/04f983b9c34d4d926c74c8594a3e6f55bed134bb) records the [three replies](replies.jsonl),
   [selections](selections.json), [computed orders](orders.txt) and
   [saved migrations](saved.rzk). The new literal first appears in
   the subsequent [transfer test](transfer.rzk).

The [reader](../select-reader.lang) made one request per version to
the shared Ollama service. The model digest and generation options
are in the protocol. The capture finished without a retry or a resumed
request. The archive stores the generated text for each version.
Offline replay tests its interpretation. A new live generation would
be a separate experiment.

## What the verifier checks

The [driver](../select-verify.lang) runs each command below and compares
its output byte for byte against the indicated artifact. Entries on
the same line separated by a comma are separate invocations. To inspect
one step, run, for example, `langc run select-evidence.lang audit`.

| Errand source | Entry | Expected output |
| --- | --- | --- |
| `select-reader.lang` | `requests` | [requests.json](requests.json) |
| `select-catalog.lang` | `save` | [catalog.json](catalog.json) |
| `select-evidence.lang` | `bank` | [bank.rzk](bank.rzk) |
| `select-evidence.lang` | `audit` | [selections.json](selections.json) |
| `select-evidence.lang` | `encode` | [evidence.rzk](evidence.rzk) |
| `select-freeze.lang` | `plan` | [plan.rzk](plan.rzk) |
| `select-freeze.lang` | `nbe`, `classic` | [orders.txt](orders.txt) |
| `select-freeze.lang` | `save` | [saved.rzk](saved.rzk) |
| `select-freeze.lang` | `certify` | [binding.rzk](binding.rzk) |
| `select-transfer.lang` | `plan` | [queries.rzk](queries.rzk) |
| `select-transfer.lang` | `nbe`, `classic` | [trace.txt](trace.txt) |
| `select-score.lang` | `score` | [results.json](results.json) |

Each Rzk mode checks the [selection laws](selection-laws.rzk),
[catalog laws](bank-laws.rzk), saved bindings and [transport laws](transfer-laws.rzk).
Each must also reject [reversing B](reversed.rzk.fail),
[calling C unreadable](not-an-answer.rzk.fail),
[placing the fixed result on the right in B](wrong-column.rzk.fail)
and [lowercasing the new value](wrong-value.rzk.fail). The check
requires the target definition, expected conflict and a type error.
An arbitrary nonzero exit or a checker panic fails the replay.

## Run only the new assertion

These two commands also work in a directory containing only the six
named files in their original subdirectories.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk selection/saved.rzk selection/transfer.rzk selection/queries.rzk
rzk typecheck --checker classic migrations/view.rzk migrations/chart.rzk migrations/lift.rzk selection/saved.rzk selection/transfer.rzk selection/queries.rzk
```

The first three answers place `TeAL` on the left. The next three
place it on the left, place it on the right and withhold. This isolated
check relies on the saved migrations. Run the full verifier to also
check their derivation from the selected readings and the independent
scores. See the [study](README.md) for the assumptions about the source.
