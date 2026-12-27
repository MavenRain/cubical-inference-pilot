# Replay one clarification offline

Use the [pinned Errand compiler](../README.md#try-it-offline) at
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
From the root of a clean checkout, run the following command.
No Ollama service, model weights or network are needed.

```text
langc run clarify-verify.lang verify
```

Expected output

```json
{"comparisons":48,"corruptionsRejected":20,"proofRuns":4}
```

The verifier succeeds when it reproduces the evidence. The
[experimental decision](results.json) is `passed: false` because
the policy lost three required moves. A successful replay includes
that negative result.

## Freeze order

1. [94c0cfc](https://github.com/MavenRain/cubical-inference-pilot/commit/94c0cfcd4c0c13784ab265fb872f98ecbe29223c) fixes the [protocol](PROTOCOL.md), [branch enumeration](../clarify-fork.lang),
   [field vote](../clarify-vote.lang), [ranking and tie break](../clarify-policy.lang).
   The writer and model outputs already existed. These are known cases.
2. [ebd5752](https://github.com/MavenRain/cubical-inference-pilot/commit/ebd57523b3d2cf9056841fc2c5cea9a458ba8017) records the source-specific alternatives and 180
   states from both Rzk modes. The first issue uses the separate
   [dispute readings](../disputes/replies.jsonl), its [six routes](../disputes/saved.rzk)
   and [events about Paste 2](../disputes/events.rzk). The second uses
   the [grounding readings](../grounding/replies.jsonl), its [six routes](../grounding/saved.rzk)
   and [events about Paste 1](../grounding/events.rzk).
3. [b60c942](https://github.com/MavenRain/cubical-inference-pilot/commit/b60c94279c64a6cb83444ffb1b55c6136987c577) freezes the [first](disputes-questions.json) and
   [second](grounding-questions.json) question logs. The chooser ran
   with only the per-issue indexes and [marker](profile.rzk) profiles
   as data. The keys, issue text and original replies were absent.
   A null entry means no disagreement. Scores count new positive
   field decisions at the first disagreement.
4. [2c0f54f](https://github.com/MavenRain/cubical-inference-pilot/commit/2c0f54ff13af7809b7bab5e50f6687c9fd176115) freezes the [first](disputes-replies.json) and
   [second](grounding-replies.json) simulated replies and all 168 groups
   of surviving histories. Only the [simulation](../clarify-reply.lang)
   uses a key to answer a question. Each reply must match the stage,
   source card, role and paste in the frozen log. A no rejects that
   proposal alone.
5. The [new assertion](assertion.rzk) carries `SpruceV7` on the second
   old column. Both Rzk modes ran [the transfers](../clarify-transfer.lang)
   with the selected groups, states and frozen migrations. They needed
   no index, marker profiles, question log, source text or answer key.

## Trace the first failure

* Open D in the [audit](disputes-audit.json) and [index](disputes-index.json).
  Read unmatched assignments in first then second comment order, and
  within each comment in old, upgraded, unrelated order. A branch name
  uses `y` for present and `n` for absent. `fixed` means there is no
  switch. A matched role is present in every branch.
* In [the initial definitions](disputes-histories.rzk), compare
  `initial-D-nnnnn` with `initial-D-nnnny`. Both satisfy the no to
  the first question. The [saved states](disputes-states.rzk) show
  the open and invalid histories. [Binding proofs](disputes-states-laws.rzk)
  check every step. Locate both histories in `group-D-clarified-before`
  in the [groups](disputes-groups.rzk).
* Compare `ask group-D-clarified-before` in the [trace](disputes-answers.txt)
  with `D-clarified-before` in the [details](disputes-details.json).
  A false release is either a wrong positive or a premature positive.
  A missed answer is a hold where a positive was required.

## What replay checks

The [verifier](../clarify-verify.lang) makes 48 byte comparisons,
including source requests, audits, indexes, stage computations, question
scores, simulated answers, groups and measured results. It checks
the new literal for prior exposure and verifies the original keys.
[Scoring](../clarify-grade.lang) checks the actual transfers against the
marker votes independently of the semantic score.

Each issue is typechecked in both Rzk modes, including the
[unanimity proof](unanimity.rzk), 66 equalities to previous states
and 42 comparisons of the two actions for arbitrary payloads.
Ten deliberately wrong claims must fail in both modes at their own
definition with the expected disagreement. A parse failure or checker
panic cannot satisfy that check.

[Results and limitations](README.md) · [Current experiment](../ROADMAP.md#current-experiment)
