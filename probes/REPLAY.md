# Replay the automatic witness study

Use a clean checkout with the [pinned Errand compiler](../README.md#try-it-offline)
at commit `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on
`PATH`. Run from the repository root. The replay uses the saved responses
and needs no network, weights or model server.

```text
langc run probe-verify.lang verify
```

Expected output

```json
{"comparisons":12,"corruptionsRejected":7,"prefixes":2,"proofRuns":2}
```

The [driver](../probe-verify.lang) checks the two interrupted prefixes,
then compares each regenerated output byte for byte. These commands print
their results to standard output.

| Commands | Saved output |
| --- | --- |
| `langc run probe-reader.lang requests` | [Requests](requests.json) |
| `langc run probe-encode.lang audit` | [Raw candidates and verified spans](observations.json) |
| `langc run probe-encode.lang encode` | [Input readings](evidence.rzk) |
| `langc run probe-freeze.lang plan` | [Inference queries](plan.rzk) |
| `langc run probe-freeze.lang nbe` and `langc run probe-freeze.lang classic` | [Decisions](orders.txt) |
| `langc run probe-freeze.lang save` | [Closed migrations](saved.rzk) |
| `langc run probe-freeze.lang certify` | [Equality checks](binding.rzk) |
| `langc run probe-transfer.lang plan` | [Transfer queries](queries.rzk) |
| `langc run probe-transfer.lang nbe` and `langc run probe-transfer.lang classic` | [Transfer trace](trace.txt) |
| `langc run probe-score.lang score` | [Results](results.json) |

To exercise the transfer alone, only six Rzk files are needed. Both
commands work in a directory containing just these files in their
respective subdirectories.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk probes/saved.rzk probes/transfer.rzk probes/queries.rzk
rzk typecheck --checker classic migrations/view.rzk migrations/chart.rzk migrations/lift.rzk probes/saved.rzk probes/transfer.rzk probes/queries.rzk
```

Each command should print 16 normal forms. Five placements preserve
`retain KiWi`. The other eleven results are held. Rzk prints computations
on standard error. The replay checks their order, exact types, positions
and payloads, ignoring only checker progress formatting.

## Capture record

1. [1222320](https://github.com/MavenRain/cubical-inference-pilot/commit/1222320eb39734d3302378f34ab4bd4fa8a8d33a) froze the [protocol](PROTOCOL.md),
   synthetic comments, reference observations, key and prompt.
   [e14327c](https://github.com/MavenRain/cubical-inference-pilot/commit/e14327cc23fe28149b0f9dc769a8f95a597bb690) froze the two readers,
   request bodies, inference rules and order queries before generation.
2. We sent requests to the shared Ollama service in P01 to P08 order.
   We attempted each report once with pinned Qwen. No retries, training,
   answer repair or changes to generation settings. The original
   [first log](initial.log.txt) contains P01 verbatim and a diagnostic
   for P02. The existing [shared helper](../local-model.lang) discarded
   the incomplete response. Its partial text and exact stop reason are
   unavailable. The log records `incomplete-generation` only.
3. [425c1ed](https://github.com/MavenRain/cubical-inference-pilot/commit/425c1ed2ba41d5d169c26c938f7cdb2909d7c5c7) updated the recorder to preserve
   future incomplete replies. It converted the P02 diagnostic to an
   explicit error record and continued at P03. The [second log](resume.log.txt)
   contains that prefix, P03 and a timeout on P04. The request used a
   90-second curl limit. We cannot tell whether the server finished P04.
   [59e3aff](https://github.com/MavenRain/cubical-inference-pilot/commit/59e3aff47452113225a3d2f519bd2b80e5ffa637) recorded that attempted ID as
   `request-timeout` and excluded it from subsequent dispatch. With the
   shared service idle again we sent P05 through P08.
4. [0ee9819](https://github.com/MavenRain/cubical-inference-pilot/commit/0ee9819d36db5260f81afcb83a52353805254599) froze the eight
   [outcomes](replies.jsonl), grounded observations, orders and saved
   migrations. The new assertion was introduced after this commit.
   The scorer checks that its value occurs nowhere in the reports,
   ignoring case. The [original key](key.json) had already specified the
   expected destination of a future second-column assertion.

The archived JSON lines contain the model's generated text in `reply`
where available. They exclude server timing and prompt token metadata.
`langc run probe-reader.lang initial` and
`langc run probe-reader.lang timedPrefix` reconstruct the two retained
prefixes. The final archive must match both histories. A malformed
reply, incomplete generation or timeout never falls back to the parser.
Replay verifies consistency of these records. It cannot independently
attest to the behavior of the service at capture time.

## Negative checks

Both engines must accept [inference](laws.rzk), [all bindings](binding.rzk)
and [transfer](transfer-laws.rzk). Both must reject each of the following
for the indicated reason.

- [First probe only](first-only.rzk.fail) asserts that exchange fits
  even though the second probe contradicts it.
- [Wrong log](wrong-log.rzk.fail) claims the left destination has the
  preserved stamp after an exchange. The first definition of the
  substituted result checks successfully before the contradiction.
- [Wrong value](wrong-value.rzk.fail) lowercases the literal at the
  correct destination.

The seventh rejection is [a substituted migration](wrong-witness.rzk.fail)
under `classic`. Rzk 0.11.5's `nbe` checker panicked on this deliberately
invalid equality between migrations and on an equality between two
computed log expressions. The verifier excludes the direct invalid
witness from the `nbe` run and requires the concrete wrong-log test in
both modes. A panic, unrelated type error or missing checker fails
verification. No crash is counted as a rejected proof.

Run the Errand laws separately with `langc check --json` on each
`probe-*-laws.lang` file at the repository root. They cover source
addresses, raw response shapes, capture history, local symbol assignment,
trace validation, the scoring rules and the verifier itself.
