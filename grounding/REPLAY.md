# Replay the role grounding study

Use the [pinned Errand compiler](../README.md#try-it-offline) at commit
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
From the root of a clean checkout, run the following offline check.
It needs no network, model weights or Ollama service.

```text
langc run ground-verify.lang verify
```

A successful replay prints this record.

```json
{"comparisons":19,"corruptionsRejected":20,"proofRuns":2,"spansChecked":6}
```

## What was fixed when

1. [e77a463](https://github.com/MavenRain/cubical-inference-pilot/commit/e77a46303266f05e5d7f111183a9cf5089ec30ab) records the [protocol](PROTOCOL.md), [issue](thread.md),
   [facts](facts.txt), [pairings](pairing.json), [key](key.json) and
   [support rule](../ground-filter.lang) before independent wording.
2. [de4e841](https://github.com/MavenRain/cubical-inference-pilot/commit/de4e84166a0b7ba6e989fe8f40ef081d49837395) fixes the [comments](comments.json), [16 requests](requests.json),
   [reference interpretation](../ground-reference.lang) and [six migrations](saved.rzk).
   The capture directory contained only the reader and its imports,
   [role prompt](../stated/roles.txt), issue, comments, pairings and requests.
   We verified the request bytes there before calling the model.
   Both methods use the same first replies. Generation settings and the
   model digest are in the protocol.
3. [2836148](https://github.com/MavenRain/cubical-inference-pilot/commit/2836148f5c9870fcc6ca5e1fc5b162167c223533) saves the [replies](replies.jsonl), [audit](audit.json) and
   [16 histories](histories.rzk) before the two updates. The
   [binding equalities](binding.rzk) connect the saved histories to the
   decoded claims, keep or drop decisions and [composition](../disputes/compose.rzk).
4. [758889c](https://github.com/MavenRain/cubical-inference-pilot/commit/758889c44743c2e875cad16061f8f1038f0dbb41) records [both updates](events.rzk) and [48 states](states.rzk).
   The [equalities](steps-binding.rzk) apply the second update to the
   result of the first. Both updates have supplied meanings.
5. The [new assertion](assertion.rzk) attaches `JuniperQ6` to the second
   old column. The [queries](queries.rzk) read saved states and migrations
   without the text or a new model call.

## Follow the evidence

* Compare the first reply in case C with `C.first.claims.spans.old`
  in the [audit](audit.json). The [citation check](../ground-citations.lang)
  checks identity and exact UTF-8 slices against the decoded comments.
  The byte range `[31, 65)` in comment B excludes the comma before the
  phrase and the conjunction after it. Offsets start at zero.
* Follow case D through [the histories](histories.rzk), [the computed
  updates](steps.txt) and [the two fields](answers.txt). In the
  [results](results.json), inspect `grounded.steps.grounded-D-before`
  and `grounded.removed.byCase`. The [scorer](../ground-grade.lang)
  uses an independent enumeration from the key and literal columns
  with row order fixed. Each method has 24 stages and 48 field decisions.
  A correct hold counts as a correct decision.
* The [verifier](../ground-verify.lang) makes 19 byte comparisons,
  including requests, histories, both modes' computations and the score.
  It checks the positive proofs in both Rzk modes and requires ten
  deliberately wrong claims to fail for the expected reasons in each.
  These cover invented roles, changed pastes, borrowed evidence,
  lost or wrong dispute targets, lost alternatives, premature or
  wrong citations, the wrong column and a changed literal.

The [restriction laws](restrict-laws.rzk) prove that kept roles preserve
the proposed paste. The [transfer laws](assertion-laws.rzk) show what
information was lost. Neither a well-typed computation nor a matching
byte range establishes what a sentence means. The [key](key.json)
supplies that judgment for this synthetic issue.

[Results and limitations](README.md) · [Current experiment](../ROADMAP.md#current-experiment)
