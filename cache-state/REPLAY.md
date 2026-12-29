# Replay the cache-state comparison

Use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. From the repository root run

```text
langc run state-verify.lang verify
```

The [verifier](../state-verify.lang) runs offline. Its success receipt is

```json
{"falseClaimsRejected":12,"frozenFiles":10,"proofModes":2,"replays":8}
```

The verifier checks ten input hashes and compares eight regenerated
outputs with the saved files. It does not rewrite the study. Both Rzk
checkers must produce the same transcript. Each must reject all six
false claims for the expected reason. A missing tool or a truncated
diagnostic fails the replay.

## Inspect one stage

Each row gives the arguments after `langc run`. Running an individual
stage prints its result. Use the full verifier to check the chain.

| Arguments | Saved output |
| --- | --- |
| `state-worker.lang constants` | [Constant tests](constants.json) |
| `state-record.lang record` | [Isolated calls](observations.json) |
| `state-proof.lang freeze` | [Rzk queries](queries.rzk) |
| `state-proof.lang nbe` | [Computed answers](answers.txt) |
| `state-proof.lang classic` | [Same answers](answers.txt) |
| `state-plan.lang freeze` | [Three decisions per request](decisions.json) |
| `state-reference.lang observe` | [Executed two-call tests](traces.json) |
| `state-grade.lang measure` | [Scores](results.json) |

The [protocol](PROTOCOL.md), workers and observations were saved
first. The decision code and all proposals were saved before the
reference runs. The proposal stages use only the [one selected
attachment](../fresh/attachments/j1-b.json), one-call records and
request settings. The constant tests qualify the control. They never
supply the answer to a switch.

The reference runs use the original source regressions and invert
each flag independently. Even a withheld proposal gets a run. The
grader checks the frozen decisions and matches references by worker
and both source flags. The evidence controls use the protocol's
completeness rule and are scored separately from the main cases.

## Proof checks

The [positive laws](composition-laws.rzk) exercise the state boundary.
The deliberately false claims try to

* [start call two in the wrong state](wrong-boundary.rzk.fail) even
  though the two possible rows have identical visible outputs,
* [guess the missing state](guess-state.rzk.fail),
* [borrow a row for a different state](borrow-row.rzk.fail),
* [ignore a changed cache event](ignore-event.rzk.fail),
* [substitute the wrong destination flag](flip-destination.rzk.fail),
* [change a carried assertion](change-assertion.rzk.fail).

These checks validate the use of supplied evidence. The [executed
traces](traces.json) provide the separate behavioral comparison.

[Return to the study](README.md)
