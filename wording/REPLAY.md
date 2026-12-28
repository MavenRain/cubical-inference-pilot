# Replay the paired wording comparison

From the repository root use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. Run

```text
langc run wording-verify.lang verify
```

Expected output

```json
{"comparisons":12,"corruptionsRejected":16,"proofRuns":2}
```

A successful replay reproduces a **failed** wording test. It uses the
saved files and makes no model calls. Run the [original veto replay](../veto/REPLAY.md)
and [reader replay](../notes/REPLAY.md) to check their inputs separately.

The [verifier](../wording-verify.lang) checks the following outputs byte
for byte, then checks the paired proofs with both Rzk evaluators. Each
command prints its output. Replay never overwrites a saved file.

| Command | Saved output |
| --- | --- |
| `langc run wording-order.lang numbered` | [facts.txt](facts.txt) |
| `langc run wording-order.lang anonymous` | [texts.json](texts.json) |
| `langc run wording-read.lang freeze` | [evidence.json](evidence.json) |
| `langc run wording-join.lang directions` | [directions.rzk](directions.rzk) |
| `langc run wording-join.lang predict` | [predictions.json](predictions.json) |
| `langc run wording-join.lang audit` | [decisions.json](decisions.json) |
| `langc run wording-pairs.lang prove` | [cases.rzk](cases.rzk) |
| `langc run wording-pairs.lang audit` | [pairs.json](pairs.json) |
| `langc run wording-profiles.lang compare` | [profiles.json](profiles.json) |
| `langc run wording-review.lang audit` | [fidelity.json](fidelity.json) |
| `langc run wording-score.lang score` | [results.json](results.json) |
| `langc run wording-score.lang details` | [details.json](details.json) |

## Which inputs each stage used

1. **Assignment.** From the [previous study](../veto/README.md) at
   `a16eeed`, shuffle the original 24 letters once. The
   [numbering step](../wording-order.lang) checks a bijection and
   requires the source records to reproduce [the original facts](../notes/facts.txt)
   exactly. Commit `3b777b0` fixed the [order](order.json),
   [numbered facts](facts.txt), [brief](brief.txt) and [criteria](PROTOCOL.md).
   Only the brief, numbered facts and file instructions went to the new
   writing agent. It had no conversation history. Keep the entire
   [first response](comments.json).
2. **Anonymous extraction.** Commit `5d0a592` fixed the code
   for the two stages of reading and joining. Strip the numbers in
   ascending order without removing repeated text. In a separate export
   give the [reader](../wording-read.lang) only [this array](texts.json)
   as data. It invokes the [existing extractor](../veto-archive.lang)
   unchanged. It checks the quotation and anchor bytes, including
   UTF-8 offsets, in each individual comment. Commit
   `fa36488` saved these [observations](evidence.json)
   before restoring the links.
3. **Release.** Restore the original letters and [source links](../notes/links.json)
   in the [join](../wording-join.lang). Produce the [new directions](directions.rzk).
   Then attach the [existing proposals](../notes/predictions.json) and
   [requests](../reuse/requests.json). Only [the original gate](../veto-gate.lang)
   can decide whether an assertion survives. Commit
   `722ba9a` fixed the [predictions](predictions.json) and
   [decisions](decisions.json) before comparison.
4. **Paired checks.** Commit `67b3f88` fixed the comparison code and
   [transcription](review.json). The [pairing step](../wording-pairs.lang)
   holds a single source and proposal together with the two readings.
   It reconstructs both sets of decisions and assertions and checks the
   saved bytes. Only the [scorer](../wording-score.lang) reads
   [the manual key](../reuse/expected.json). The scores and proof fixtures
   are at `f19b2ac`.

## Reading the audits

* [Evidence](evidence.json) uses the new writing order, with element
  zero corresponding to comment 01. Each byte interval includes its
  start and excludes its end.
* [Profiles](profiles.json) links each number to the previous letter and
  source. Each assignment array gives sentence owners in that writer's
  order. A profile is present if it has any assigned sentence. A clear
  direction is lost when the second reading no longer supports that
  same direction. This can happen even when the profile is present.
* [Fidelity](fidelity.json) compares the experimenter's
  [transcription](review.json) with the original ordered histories.
  Each profile contains one array per history, with one direction per
  run. An empty outer array means no history. An empty inner array means
  a history without a run. A null marks ambiguity. This audit never
  supplies evidence to the gate.
* [Pairs](pairs.json) records the original proposal, both directions
  and both decisions for every method. A hold on an answerable request
  counts as a miss even if the chosen source itself was unusable.

## Proof boundaries

The [paired proofs](cases.rzk) reuse the [first terms](../veto/cases.rzk)
and the same [gate](../veto/gate.rzk). They evaluate the same M5 candidate
with the second evidence and check both results in one equality. The
[general theorem](../veto/soundness.rzk) is conditional on those inputs.

Eight false claims must fail for the expected reason in both evaluators.
They try to [keep an old reversal](carry-old-reversal.rzk.fail),
[borrow a different method's result](swap-methods.rzk.fail),
[keep an old preservation](carry-old-preservation.rzk.fail),
[bypass the veto](ignore-gate.rzk.fail),
[fill an existing hold](revive-timeout-choice.rzk.fail),
[supply a corrected setting](supply-right-flag.rzk.fail),
[release on a conflict](use-conflict.rzk.fail) or
[erase the earlier result](rewrite-first-result.rzk.fail).
A missing definition, panic or unrelated failure does not count.
Replay checks consistency of the saved observations. It cannot verify
authorship or certify the meaning of English sentences.
