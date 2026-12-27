# Test whether a phrase can support each proposed run role

This [M2 experiment](https://github.com/MavenRain/cubical-inference-pilot/blob/5735131853349ce2180f358d69a43bd907a9139e/ROADMAP.md#current-experiment)
uses one new [synthetic issue](thread.md) and eight alternative
[pairs](pairing.json) of comments. Freeze the rule below, its code,
the [facts](facts.txt) and the [key](key.json) before a new writer
receives the individual shuffled cards. Give the writer no pairings,
prompt, examples, scoring rules or code. Keep the first wording.

## One set of readings

Use the unchanged [role prompt](../stated/roles.txt), issue and one
comment per request. Freeze all 16 requests before generation. Use
the shared `qwen3:4b-instruct-2507-q4_K_M` in JSON mode, digest
`0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`,
temperature 0, seed 11, context 4096, output limit 128. Run in A
through H order, first comment then second. Preserve every first
attempt, including failures. No retries, training, prompt changes or
calls to repair claims. Include no case ID, paired comment, answers,
later events or assertion in the prompt.

## Two interpretations

**Raw** uses the roles Qwen explicitly reports in each response.
**Grounded** starts from the very same response and can only drop
assignments. For each proposed role and paste, require the first
matching span in that comment. Preserve refusals and invalid inputs.
No evidence comes from CSV values, another comment or elimination.
The executable rule and examples are frozen in these files.

* [Boundaries](../ground-spans.lang) and [tests](../ground-spans-laws.lang).
  Split at periods, semicolons and newlines. Reject a question or
  sentence containing a listed negative or uncertainty marker before
  splitting at commas and the listed coordinating words. Preserve the
  source text of the trimmed span, with zero-based half-open UTF-8
  byte offsets in the decoded comment.
* [Relations](../ground-link.lang) and [tests](../ground-link-laws.lang).
  Normalize case, articles, punctuation and explicit role aliases
  for comparison. Require one paste marker with the proposed number
  and one role marker. The connecting words and any run description
  must fit the fixed forward or reverse patterns. A nearby number,
  a different paste or mere co-occurrence provides no support.
* [Projection](../ground-filter.lang) and [tests](../ground-filter-laws.lang).
  Preserve each accepted number and its exact phrase. Replace an
  unsupported assignment by unknown. The [restriction laws](restrict-laws.rzk)
  concern the projection. This finite grammar can miss paraphrases
  or misunderstand language outside its patterns.

## Freeze, update, transfer

Apply the same [composition](../disputes/compose.rzk) to both
interpretations. Save 16 histories before applying a common label
identifying Paste 1 as upgraded and then a targeted correction
withdrawing the old label for Paste 1 and confirming its upgrade.
Use the [existing update policy](../updates/change.rzk). A dispute
requires incompatible positive roles naming the same paste. Denying
a role in F supplies no positive label or additional constraint in
this representation.

| Case | Before | After label | After correction |
| --- | --- | --- | --- |
| A | Six possible pairs | 2 to 1 or 3 to 1 | Same |
| B | 3 to 1 | Same | Same |
| C | Disputed 1, unrelated 3 | Still disputed | 2 to 1 |
| D | 1 to 2 or 2 to 1 | 2 to 1 | Same |
| E | 2 to 1 | Same | Same |
| F | 2 to 1 or 2 to 3 | 2 to 1 | Same |
| G | Disputed 2 | Still disputed | Still disputed |
| H | 1 to 3 or 3 to 1 | 3 to 1 | Same |

Freeze all 48 stages before adding a fresh case-sensitive assertion
to the second old column. Use the same [field agreement](../partial/agreement.rzk).
Check both Rzk modes. Enumerate the admissible pairs independently
from the key and compare literal columns with row order fixed. In D
and H both candidate routes swap columns before any update. The
assertion can move left while the citation waits.

## Decision

Score only what the individual comment supports. Record invented and
omitted roles separately. Identify every correct proposal removed by
the filter and count removals of unsupported proposals. A wrong
positive incurs both an invention and an omission if the true value
was known. Compare each condition with the key. Require no invented
roles, exact targets and independent constraints, correct eligible
pairs and both correct field decisions at every stage. Failing the
justified move in either repeated-evidence control fails the test.
Record the first failure in A through H order with the reading before
its updates. Stop after this comparison without tuning.
