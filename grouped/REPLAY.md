# Replay the grouped question offline

Use the [pinned Errand compiler](../README.md#try-it-offline) at
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
Run from the root of a clean checkout. The replay uses saved model
readings. It needs no model server, keys for an API, or network access.

```text
langc run grouped-verify.lang verify
```

Expected output

```json
{"comparisons":65,"corruptionsRejected":22,"proofRuns":4}
```

The [verifier](../grouped-verify.lang) compares generated artifacts
byte for byte, including the [previous 48 comparisons](../clarification/REPLAY.md),
eight new checks per issue and the [combined result](results.json).
The two Rzk modes must produce the same transfer trace on each
issue. Each must accept both proof suites and reject eleven specific
incorrect claims for the expected reasons. A successful replay means
the evidence reproduced. The separate `decision.passed` field records
whether the [experiment](PROTOCOL.md) passed.

## What was frozen when

1. [63a0d57](https://github.com/MavenRain/cubical-inference-pilot/commit/63a0d571dd42024cc7cece382ab929836f8e697b) fixes the [protocol](PROTOCOL.md), [meaning of a reply](../grouped-query.lang)
   and [ranking](../grouped-policy.lang). The single policy is the
   [original chooser](../clarify-policy.lang). Both use the same 60
   histories and 180 stage profiles. The failure on the first issue
   was known when we chose the list question.
2. [862aef3](https://github.com/MavenRain/cubical-inference-pilot/commit/862aef3cd988cfd6b00cabc497f162995b574dc3) fixes the questions for the [first](disputes-questions.json)
   and [second](grounding-questions.json) issues. The [chooser](../grouped-ask.lang)
   ran in an export containing source code and four data files, the
   [first index](../clarification/disputes-index.json), [first profiles](../clarification/disputes-profiles.txt),
   [second index](../clarification/grounding-index.json) and [second profiles](../clarification/grounding-profiles.txt).
   Both original question logs reproduced byte for byte. No comment
   text, raw model reply or answer key was in that export.
3. [eed02f0](https://github.com/MavenRain/cubical-inference-pilot/commit/eed02f0ad50f39a733d3a18c39a5e2deca5ce34c) fixes the simulated [first](disputes-replies.json)
   and [second](grounding-replies.json) replies and the [first](disputes-groups.rzk)
   and [second](grounding-groups.rzk) families. The [simulator](../grouped-reply.lang)
   checks each listed occurrence against its own comment's roles.
   The [selector](../grouped-select.lang) ran without keys. It binds each
   bit to the chosen stage and exact list, retaining the two policies
   separately. A no to a list removes every listed proposal. The
   matched assignments stay fixed.
4. [ba903fd](https://github.com/MavenRain/cubical-inference-pilot/commit/ba903fd7d3f4e5f5aa6aefd38b2f141d8f5c4a30) introduces [the new payload](assertion.rzk) and
   [transfers](../grouped-transfer.lang). Both modes ran in an export
   with the Rzk dependencies, saved histories and migrations, selected
   families, new assertion and queries. Selection inputs, original
   comments and keys were absent. [Grading](../grouped-grade.lang)
   checks that each fresh transfer agrees with its earlier field votes
   and uses the [independent reference](../clarify-reference.lang) to
   score the column and citation. [Scoring](../grouped-score.lang)
   compares individual fields and counts each question only once.

## What the proofs establish

The [first](disputes-comparison.rzk) and [second](grounding-comparison.rzk)
comparisons bind the new single policy to the archived single
families at all 42 stages. They compare the entire family of histories
before it acts on a payload. The extended family equals the single
family at 39 stages. At the other three it equals the family from
removing every unmatched proposal. That equality applies to case D
of the first issue after a truthful no. It does not justify deleting
unmatched proposals in general.

In the [first proof](disputes-laws.rzk), `all-stages-D` shows that
any assignment of the five switches consistent with no gives exactly
the three selected families. `yes-does-not-select` gives witnesses for
both possible values of each switch under a yes. The Errand
[partition laws](../grouped-query-laws.lang) also check a yes without
identifying a particular claim.

The [transport definitions](transport.rzk) reuse [unanimity](../clarification/unanimity.rzk).
For any payload type, value and starting slot, `regained-D` proves
the three moves and the later two citations, and `missed-D` proves
the control withheld both fields. The [second proof](grounding-laws.rzk)
checks the tie, its different upgraded paste and an unrelated
correction. These proofs assume the recorded proposals, reply and
update meanings. They cannot validate a reading of English.

## Trace a decision

* Look up D in the [first question log](disputes-questions.json).
  Scores are gains for yes and no at the first disagreement. A null
  entry means no question.
* Compare the two [replies](disputes-replies.json). In the
  [families](disputes-groups.rzk), each `y` or `n` is a present or
  absent unmatched proposal in the original index order. A branch
  with no switches is `fixed`. When one branch remains, the two
  updates still apply to its saved history.
* Compare `evaluate group-D-single-label` and
  `evaluate group-D-extended-label` in the [trace](disputes-answers.txt).
  The [details](disputes-details.json) under `D-label` show the
  independent reference, both actual transfers and the difference
  in states. [Second issue trace](grounding-answers.txt) ·
  [Second issue details](grounding-details.json).
* Each state keeps independent pair constraints separate from
  permission to act. In `change.histories`, an empty array of removed
  sets means nothing was removed. An array containing the empty set,
  `[[]]`, means the alternative permitting no pair disappeared.

[Study guide](README.md) · [Roadmap](../ROADMAP.md#current-experiment)
