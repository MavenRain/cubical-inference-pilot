# Replay agreement on two descriptions

Use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. From the repository root, run

```text
langc run agreement-verify.lang verify
```

Expected output

```json
{"comparisons":16,"corruptionsRejected":14,"proofRuns":2}
```

**Success reproduces a failed agreement test.** The
[verifier](../agreement-verify.lang) makes no model calls and never
overwrites a saved file. It rebuilds each output below, compares the
bytes, checks the proofs in both Rzk modes and checks seven deliberate
failures per mode. The first study and second writer have their own
[reader](../notes/REPLAY.md) and [wording](../wording/REPLAY.md) replays.

## Outputs

Each command prints one artifact. Both evaluators must reproduce
the same normal forms. The ordinary lookup and the decoded Rzk
answers must reproduce the same candidate table.

| Command | Saved output |
| --- | --- |
| `langc run agreement-reader.lang requests` | [requests.json](requests.json) |
| `langc run agreement-reader.lang freeze` | [readings.json](readings.json) |
| `langc run agreement-link.lang freeze` | [frozen.rzk](frozen.rzk) |
| `langc run agreement-checked.lang candidates` | [candidates.rzk](candidates.rzk) |
| `langc run agreement-checked.lang queries` | [queries.rzk](queries.rzk) |
| `langc run agreement-checked.lang nbe` | [answers.txt](answers.txt) |
| `langc run agreement-checked.lang classic` | [answers.txt](answers.txt) |
| `langc run agreement-checked.lang checkedAnswers` | [checked.json](checked.json) |
| `langc run agreement-checked.lang ordinary` | [checked.json](checked.json) |
| `langc run agreement-plan.lang alone` | [second.json](second.json) |
| `langc run agreement-plan.lang requireBoth` | [predictions.json](predictions.json) |
| `langc run agreement-plan.lang compareAll` | [decisions.json](decisions.json) |
| `langc run agreement-proof.lang prove` | [cases.rzk](cases.rzk) |
| `langc run agreement-score.lang details` | [details.json](details.json) |
| `langc run agreement-score.lang score` | [results.json](results.json) |
| `langc run agreement-evidence.lang examine` | [evidence.json](evidence.json) |

## Boundaries

1. **Capture.** The only data files in the capture directory were
   the [original prompt](../notes/prompt.txt), the
   [24 numbered comments](../wording/comments.json) and the frozen
   [request batch](requests.json). The [adapter](../agreement-reader.lang)
   calls the original builder, sender and decoder. The live sender
   checks shared resources, reserves one slot before each attempt
   and never resends a reserved slot. Keep the original
   [replies](replies.jsonl) as inputs to replay. A new model run
   could give different responses.
2. **Bind.** After freezing the decoded readings, apply the checked
   [number to letter](../wording/order.json) and
   [letter to source](../notes/links.json) bijections. Freeze the
   histories before adding [late requests](../reuse/requests.json).
   Only generated Rzk identifiers receive the `second-` prefix.
3. **Compare.** Check the [first choices](../notes/predictions.json)
   against their [archived table](../notes/checked.json). Resolve the
   second answer at the same source and profile. The
   [comparison proofs](cases.rzk) refer to the original and second
   candidate terms and check the whole triple in one equality.
4. **Grade.** The scoring entry regenerates all three decision files
   and refuses changes before reading the [manual key](../reuse/expected.json).
   The [history audit](../agreement-evidence.lang) uses the
   [reference histories](../notes/reference.json) only after prediction.
   The [results](results.json) identify repeated errors by request and
   source so sharing a nominee does not multiply the evidence.

## Rejections

Each evaluator must reject choosing the [first](trust-first.rzk.fail)
or [second](trust-second.rzk.fail) side of a disagreement,
[reviving a hold](revive-hold.rzk.fail),
[borrowing another source](replace-source.rzk.fail),
[dropping an agreement](drop-agreement.rzk.fail),
[correcting a shared error by hand](correct-by-hand.rzk.fail) or
[changing the cache expectation](change-expectation.rzk.fail).
The verifier checks the exit status, declaration, location and expected
mismatch. A panic, unrelated failure or missing name fails replay.
This checks consistency with the recorded model replies. Semantic
correctness is measured separately.
