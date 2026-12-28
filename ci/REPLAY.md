# Reproduce the CI trace comparison

Put the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`), Rzk 0.11.5
and SQLite on `PATH`. From the repository root, run

```text
langc run ci-verify.lang verify
```

The expected output is

```json
{"attachments":24,"comparisons":19,"corruptionsRejected":16,"proofRuns":2}
```

The [offline verifier](../ci-verify.lang) reads saved files. It does
not call a model, run a GitHub service or rewrite the files. It checks
the bytes of each generated attachment and every output below. It
also checks the joint proofs and eight invalid claims in each Rzk
mode. The [original study](../notes/REPLAY.md) has a separate replay
for the frozen Qwen answers.

## Order of operations

1. Freeze the [reader](../ci-match.lang), [rules](PROTOCOL.md) and
   control expectations before generating the [attachments](attachments/).
   `langc run ci-fixture.lang file u1/b` prints one. The only input
   data for generation were [mappings](../config/mappings.json) and
   [run assignments](../reuse/readings.json). The generator interleaves
   runs and uses a fixed permutation of their rows. It omits direction
   labels and assertion outcomes.
2. Encode in an isolated export containing source code and just the
   24 attachments. Freeze the projections from the archive without
   the attachment files, requests, proposals or grading key. The archive
   retains the four IDs for each accepted run. A stored mapping that
   disagrees with those IDs fails validation.
3. Introduce [flag names](../config/keys.json) and [late requests](../reuse/requests.json).
   Check that the two projections still correspond to the same archive.
   Generate the candidate terms and compare the two transcripts byte
   for byte. Ordinary lookup must reproduce the same 48 answers.
4. Add the original [proposals](../notes/checked.json) and
   [nominations](../notes/predictions.json). Freeze both predictions
   and their proof cases before grading. The paired proofs use the
   [original declarations](../notes/frozen.rzk) and
   [original candidates](../notes/candidates.rzk). The prefix
   `second-` denotes the trace in the shared two-input comparison.
5. Read the [manual key](../reuse/expected.json) for scoring.
   The [candidate audit](../ci-evidence.lang) also reads the
   [shuffled reference](../notes/reference.json) and its
   [link index](../notes/links.json). Offline replay checks the saved
   results. The replay command runs in a complete checkout. The initial
   workspace separation applied during the recorded experiment.

## Saved outputs

`langc run ci-fixture.lang verify` checks every file in the fixed
roster and prints `24`. Each command below prints one artifact.
Two comparisons intentionally share the same transcript and two
share the same answer table.

| Command | Expected output |
| --- | --- |
| `langc run ci-archive.lang encode` | [encoded.json](encoded.json) |
| `langc run ci-archive.lang freeze` | [readings.json](readings.json) |
| `langc run ci-witness.lang freeze` | [frozen.rzk](frozen.rzk) |
| `langc run ci-checked.lang candidates` | [candidates.rzk](candidates.rzk) |
| `langc run ci-checked.lang queries` | [queries.rzk](queries.rzk) |
| `langc run ci-checked.lang nbe` | [answers.txt](answers.txt) |
| `langc run ci-checked.lang classic` | [answers.txt](answers.txt) |
| `langc run ci-checked.lang checkedAnswers` | [checked.json](checked.json) |
| `langc run ci-checked.lang ordinary` | [checked.json](checked.json) |
| `langc run ci-plan.lang alone` | [trace.json](trace.json) |
| `langc run ci-plan.lang requireBoth` | [predictions.json](predictions.json) |
| `langc run ci-plan.lang compareAll` | [decisions.json](decisions.json) |
| `langc run ci-plan.lang prove` | [cases.rzk](cases.rzk) |
| `langc run ci-examples.lang generate` | [controls.json](controls.json) |
| `langc run ci-controls.lang prove` | [controls.rzk](controls.rzk) |
| `langc run ci-controls.lang score` | [controls-results.json](controls-results.json) |
| `langc run ci-score.lang score` | [results.json](results.json) |
| `langc run ci-score.lang details` | [details.json](details.json) |
| `langc run ci-evidence.lang audit` | [audit.json](audit.json) |

## Negative cases

The verifier requires a type error at the intended declaration, with
the expected mismatch for that evaluator. An unrelated error, a
missing declaration or a crash fails the replay.

* A disagreement cannot release the [proposal](trust-first.rzk.fail)
  or [replace it with the trace](repair-by-hand.rzk.fail). A
  [withheld proposal](revive-hold.rzk.fail) stays held in the combined
  policy. The rule cannot [discard an exact agreement](drop-confirmation.rzk.fail).
* A local run missing a row cannot [borrow the remote result](borrow-remote.rzk.fail).
* A witness cannot certify the [wrong direction](wrong-direction.rzk.fail),
  an [ambiguous grid](ambiguous-grid.rzk.fail) or a
  [partial match](partial-grid.rzk.fail).

For a direct check of all 15 equality patterns of the four preview
IDs, run `langc check --json ci-match-laws.lang`. Its
[outer paths](../ci-match-laws.lang) are ordinary typed definitions.
The compiler's separate count of registered domain laws does not
count them.
