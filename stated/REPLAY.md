# Replay the frozen reader study

Use the [pinned Errand compiler](../README.md#try-it-offline) at commit
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
Run from the root of a clean checkout. The replay needs no network,
Ollama service or model weights.

```text
langc run stated-verify.lang verify
```

Expected output

```json
{"comparisons":14,"corruptionsRejected":12,"proofRuns":2}
```

A successful replay reproduces the [negative result](README.md#first-failure-of-the-role-reader).
It does not require the model to have passed the test.

## What was frozen

1. [2c952de](https://github.com/MavenRain/cubical-inference-pilot/commit/2c952deac8579f2748ecc390b5bfeffac3039b3c) records the [protocol](PROTOCOL.md), issue, six
   comments, prompts and [evaluation key](key.json). The pair prompt
   comes unchanged from the earlier [selection study](../selection/prompt.txt).
2. [0206455](https://github.com/MavenRain/cubical-inference-pilot/commit/0206455f11626a21628c8ed8239c1ffadf1b90bd) freezes the [requests](requests.json), two readers,
   role and pair scoring rules, catalog and six migrations. The
   [reference enumerator](../stated-reference.lang) checked the key
   against all compatible assignments and literal column orders.
   The capture checkout excluded the key and writer's fact cards.
3. [ee86b10](https://github.com/MavenRain/cubical-inference-pilot/commit/ee86b109f5a244cb0db019a2ca7c00f82e942752) records all twelve [first replies](replies.jsonl),
   [explicit claims and alternatives](audit.json), [plans](plans.rzk)
   and [bindings](binding.rzk). Only then did we choose the new
   [assertion](assertion.rzk).

The [model settings](PROTOCOL.md#readers) are fixed. The stored replies
are inputs to this replay. Regenerating replies would be a new run.
The verifier checks the inputs against their recorded consequences.
Git history supplies the order of the freezes.

## Check each stage

The [driver](../stated-verify.lang) compares regenerated files byte
for byte. To inspect one output, run `langc run` with the source and
one entry from the table. Each mode runs separately.

| Source | Entry | Artifact |
| --- | --- | --- |
| `stated-reader.lang` | `requests` | [all requests](requests.json) |
| `stated-source.lang` | `catalog` | [pastes and spans](catalog.json) |
| `stated-source.lang` | `bank` | [six ordered readings](bank.rzk) |
| `stated-source.lang` | `nbe`, `classic` | [orders](orders.txt) |
| `stated-source.lang` | `save` | [saved migrations](saved.rzk) |
| `stated-source.lang` | `certify` | [migration equalities](routes-laws.rzk) |
| `stated-archive.lang` | `audit` | [claims and pairs](audit.json) |
| `stated-archive.lang` | `freeze` | [plans](plans.rzk) |
| `stated-archive.lang` | `certify` | [plan equalities](binding.rzk) |
| `stated-transfer.lang` | `plan` | [queries](queries.rzk) |
| `stated-transfer.lang` | `nbe`, `classic` | [answers](trace.txt) |
| `stated-score.lang` | `score` | [case results and counts](results.json) |

The [scorer](../stated-score.lang) checks that the new tag is absent
from all reader requests even ignoring case. The [decoder](../stated-transfer.lang)
requires the exact case of each delivered payload. The [grader](../stated-grade.lang)
joins by reader and comment, checking claims, alternatives and answers
separately. The full driver also checks the bindings between these stages.

## Use the frozen plans alone

In a directory containing only the eleven files named below, run

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk stated/saved.rzk stated/plan.rzk stated/plans.rzk partial/agreement.rzk partial/transport.rzk stated/assertion.rzk stated/queries.rzk
rzk typecheck --checker classic migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk stated/saved.rzk stated/plan.rzk stated/plans.rzk partial/agreement.rzk partial/transport.rzk stated/assertion.rzk stated/queries.rzk
```

Both checkers compute all twelve [normal forms](trace.txt). The
calculation needs no CSV parser, comments, role decoder, key or model.
The full replay additionally checks that the migrations agree with
the original readings and that the plans match the saved claims.

In each mode six deliberately false equalities must fail. They claim
a [refusal](false-refusal.rzk.fail), [remove a pair](lost-pair.rzk.fail),
[guess a citation](guessed-citation.rzk.fail), [guess a column](guessed-column.rzk.fail),
[misplace the assertion](wrong-placement.rzk.fail) or
[change its case](wrong-tag.rzk.fail). The driver requires exit code
1, the expected file, declaration and mode-specific mismatch. A
checker crash cannot pass this check.

For a separate consistency check, change only `plan-roles-F` to
`noPlan` in a disposable copy. Both field traces stay identical.
The full driver rejects `stated/plans.rzk`, and the binding for F
fails in both modes.
