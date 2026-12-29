# Replay the fresh issue comparison

Use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`), Rzk 0.11.5 and SQLite
on `PATH`. Run from the repository root on a Unix system with
`/dev/stdin`. The commands below use local files and require no model
server. They leave the study files unchanged.

```text
langc run fresh-verify.lang verify
```

Expected receipt

```json
{"attachments":24,"comparisons":36,"corruptionsRejected":10,"individualSearches":32,"proofRuns":2,"sealedInputs":9}
```

The [verifier](../fresh-verify.lang) checks nine fixed inputs, compares
36 regenerated outputs byte for byte and rebuilds all 24 attachments.
Its counts include the two previous-bank scoring controls. Each of the
two proof runs includes the 48 proposed transfers and 32 comparisons.
Five false claims must fail in each Rzk mode at the right definition
with the expected type mismatch. They try to [trust a wrong
flag](trust-flag.rzk.fail), [continue after success](after-success.rzk.fail),
[open the third ticket](take-third.rzk.fail), [omit a required
read](drop-second.rzk.fail) or [turn a hold into a release](invent-observation.rzk.fail).

## Follow one search

```text
langc run fresh-inspect.lang replay j1-remote-model
langc run fresh-inspect.lang replay j3-remote-cosine
```

The first command uses [one file](attachments/j1-b.json). The second
requires [the first file](attachments/j3-c.json) and then [the
second](attachments/j3-f.json). A missing or mislabelled attachment is
an error. A checked hold is a valid decision.

For an isolated replay, use the root-level `.lang` modules except for
`fresh-preview`, `fresh-plan`, `fresh-reference`, `fresh-monitor`,
`fresh-facts` and `fresh-late`. Include the proof inputs named by `sources` in [scan-check.lang](../scan-check.lang).
Add [the flag names](../config/keys.json), [requests](requests.json),
[orders](orders.json) and just the attachments in the selected record's
`inspections` list in [two.json](two.json). For a visit to source `b`
on `j1-remote`, the file is `fresh/attachments/j1-b.json`.
Leave out the saved observations, answer key, run plans and model outputs.
Compare the returned JSON with the selected record. The verifier checks
all 32 individual outputs. During the study we also ran each in a separate
export with just its inspected files present.

## What was frozen

| Stage | Evidence |
| --- | --- |
| Before wording | [Protocol](PROTOCOL.md), [pools](../fresh-roster.lang), [plan](../fresh-plan.lang), [both settings](reference.json), [run facts](facts.txt), [report facts](report-facts.txt), [run links](links.json) and [report index](report-index.json) |
| Before reading | [Writer output](wording.tsv), [comments](comments.json), [reports](reports.json), [Qwen requests](model-requests.json) and [embedding request](request.json) |
| Before opening settings | [First replies](replies.jsonl), [decoded profiles](readings.json) and [Rzk histories](frozen.rzk) |
| Before ranking | [Vectors](nomic.json), [binding](binding.json), [cosines](cosines.json), [late settings](settings.json), [requests](requests.json) and [key](expected.json) |
| Before reading attachments | [Candidates](candidates.rzk), [queries](queries.rzk), [computations](answers.txt), [proposals](checked.json) and [both full orders](orders.json) |
| Before the second read | [First files](first-files.json), [observations](first.json), [computations](first.txt), [first decisions](one.json) and [authorized files](second-files.json) |
| Before scoring | [Second observations](second.json), [computations](second.txt), [final decisions](two.json), [inspection terms](inspections.rzk) and [comparison proofs](cases.rzk) |

The local history records the protocol at `6f7d83b` and both settings'
reference at `68f9357`. Reader histories at `94d5727` precede the request
and key at `aed8a4e`. Compare orders at `051f087`, first decisions at
`83b957f`, proofs and final decisions at `c52202e`, then scoring at
`2c37dd9`. These IDs document collection order. Run the replay from
the completed tree, which includes the portable vector reader.

The first capture used the unchanged [reader](../notes-reader.lang)
and [prompt](../notes/prompt.txt) on the 24 shuffled comments. The
[request adapter](../fresh-reader.lang) produced byte-identical
payloads. The service also embedded the 16 reports once with the
[original prefixes](../reuse-bank.lang). [Timing](timing.json) records
the installed model IDs and elapsed time for each command. Replay checks
those recorded bytes. It cannot reproduce elapsed time or establish
how a model would respond on a new run.

The [grader](../fresh-grade.lang) reads only the two sealed decision
logs and selected key. To check compatibility it must reproduce the
[previous scores](../scan/results.json) and [previous judgments](../scan/details.json).
The [audit](audit.json) is a post-scoring breakdown. It has no effect
on source order, proof inputs or the decision.
