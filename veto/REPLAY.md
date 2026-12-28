# Replay the direction comparison

Use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. From the project root run

```text
langc run veto-verify.lang verify
```

The [verifier](../veto-verify.lang) should print

```json
{"comparisons":8,"corruptionsRejected":16,"proofRuns":2}
```

This compares all eight outputs below byte for byte, checks the proofs
in both Rzk modes and requires eight particular type errors in each
mode. It makes no model calls. Verify the inputs separately with the
[original M5 replay](../notes/REPLAY.md) and the [M4 replay](../reuse/REPLAY.md).
Those also use SQLite. The reader study reproduces the original failure.
The direction replay reproduces the positive result on those saved choices.

## Freeze order

The experiment started from local reader commit `a0cb38d`. The original
comments and errors were already known. The [protocol](PROTOCOL.md),
reader, gate, proof generator and scoring rule were fixed at
`e75814d` before applying them to the saved comments. The first
measurement used separate exports with the following inputs.

1. Strip letters from [A through X](../notes/comments.json). In another
   export give the extractor only the resulting [text array](texts.json)
   as data. The extractor has no source identities, model responses,
   requests or labels. Save the [sentence and profile evidence](evidence.json)
   before any join, at `87fdece`. During extraction check the original
   UTF-8 bytes of each quote and each anchor.
2. Attach the [link index](../notes/links.json) to the observations and
   emit [directions](directions.rzk). Only then add the [frozen choices](../notes/predictions.json)
   and [late requests](../reuse/requests.json). Save the
   [predictions](predictions.json), [decision log](decisions.json)
   and [proof pairs](cases.rzk) at `b6cc23d` before scoring.
3. Score all three methods using the [manual key](../reuse/expected.json)
   and the two original runs, [supplied](../reuse/predictions.json) and
   [inferred](../notes/predictions.json). Archive the [result](results.json)
   and [individual scores](details.json) at `be1e4db`.

The eight commands below print their outputs. Run the verifier for the
complete comparison. It reads the saved files, so later commands never
repair an earlier file.

| Command | Output |
| --- | --- |
| `langc run veto-mask.lang anonymous` | [texts.json](texts.json) |
| `langc run veto-archive.lang freeze` | [evidence.json](evidence.json) |
| `langc run veto-proof.lang directions` | [directions.rzk](directions.rzk) |
| `langc run veto-gate.lang predict` | [predictions.json](predictions.json) |
| `langc run veto-gate.lang audit` | [decisions.json](decisions.json) |
| `langc run veto-proof.lang prove` | [cases.rzk](cases.rzk) |
| `langc run veto-score.lang score` | [results.json](results.json) |
| `langc run veto-score.lang details` | [details.json](details.json) |

## Proof checks and limits

The [gate](gate.rzk) takes a pair of profile directions and a single
proposal. Only an unambiguous direction becomes a ready change.
[Profile laws](gate-laws.rzk) and [soundness](soundness.rzk) hold for
arbitrary payloads. [The cases](cases.rzk) use the original
[candidate terms](../notes/candidates.rzk). Each pair checks the original
and resulting values. The Errand comparison separately checks source
identity. A correctly typed computation can still use an inaccurate
reading of English.

The negative fixtures try to [keep a reversal misread as preservation](keep-misread.rzk.fail),
[ignore a conflict](ignore-conflict.rzk.fail), [borrow another choice](borrow-other-choice.rzk.fail),
[supply a replacement](replace-setting.rzk.fail), [revive an existing hold](revive-hold.rzk.fail),
[drop a reversal](lose-reversal.rzk.fail), [change the expected behavior](replace-payload.rzk.fail)
or [lose a supported check](lose-supported.rzk.fail). A crash, a missing
name or an unrelated type error fails verification.

The later join checks span widths, summaries and the link permutation.
Full replay is what checks the saved bytes against the original wording.
It cannot certify the origin, truth or generality of those comments.
