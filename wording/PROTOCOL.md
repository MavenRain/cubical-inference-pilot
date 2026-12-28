# M5 protocol for an independent wording test

Change the wording once. Preserve every other input to the
[direction check](../veto/PROTOCOL.md) at local commit `a16eeed`.
The original comments, proposals, errors and results are known.
This is a paired test of the existing rule on new writing about old facts.

## Before writing

* Draw one random permutation of A through X. Freeze the
  [assignment](order.json), [numbered facts](facts.txt), [brief](brief.txt)
  and this protocol before the writer starts. Verify that only the labels
  and order changed from [the original facts](../notes/facts.txt).
* Give one new agent with no conversation history only the brief,
  numbered facts and output instructions. No earlier text, code, prompts,
  example sentences, mapping, decisions or key. Preserve the first 24
  comments, including ambiguity or mistakes. No rewriting or exclusions.
* Keep the existing vocabulary, scope, evidence archive, release function,
  candidate terms and scoring definitions unchanged. No new Qwen call,
  embedding, training, source search, correction or second attempt.

## Independent stages

1. Remove the numbers. In a separate export, run the frozen extractor
   once on the anonymous texts in writing order. Freeze the quote spans,
   profile anchors and two summaries per text before attaching identities.
2. Restore the original order and source links. Apply the existing veto
   to exactly the [saved first choices](../notes/predictions.json) and
   [late requests](../reuse/requests.json). Use only evidence for the
   requested profile. No change to a source or assertion is allowed
   except withholding an assertion. Freeze all 48 new decisions before
   comparing them to the first wording or grading them.
3. Separately audit what the writer reported against the numbered facts.
   Check profile, ordering, mapping in both directions, repeated runs,
   group boundaries and missing versus empty histories. Record any
   ambiguity or difference. This is a manual review by the experimenter.
   It cannot supply a reading or change a score.
4. Compare all three methods with the [old decisions](../veto/decisions.json)
   and [original manual key](../reuse/expected.json). Report retained and
   lost checks, false releases, misses and correct holds for each method.
   Pair each request and method. Keep evidence lost under changed wording,
   changes in sentence attribution, and differences from the writing
   facts separate. Sentences may split or merge across versions, so
   compare profile assignment within each comment and keep both sets of
   quotes. Do not treat sentence positions as aligned across writers.

## Decision rule

Preserve the exact eight correct reuses for ordinary lookup and the
exact eight for checked transport. Preserve the four correct cosine
reuses. Every method must have zero false releases and no new assertion.
All conditions must hold. A system that withholds everything fails.
The three methods share requests and reports. The rows represent paired decisions on the same evidence.

Stop after this one comparison. Failure limits this rule to the original
wording. Success would establish stability across two writers on this
bank only. Neither outcome changes the [M5 reader result](../notes/README.md).
Replay, proof checks and corrupted fixtures only test reproducibility.
