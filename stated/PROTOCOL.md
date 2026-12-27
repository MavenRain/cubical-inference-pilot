# Can a reader keep an unknown run unknown?

This is a single [M2 comparison](https://github.com/MavenRain/cubical-inference-pilot/blob/103121c2ab08c736c8be3097b5f893f7c681b7c8/ROADMAP.md#current-experiment)
on one [synthetic GitHub issue](thread.md). The six [comments](comments.json)
are alternatives. A separate writer received only the [run facts](facts.txt)
and a writing brief. Keep the wording unchanged. Freeze the prompts,
comments and [answer key](key.json) before testing. The key and fact
cards are for evaluation only.

## Readers

* **Pair** uses the [previous prompt](../selection/prompt.txt) verbatim.
  A pair claims the old and upgraded roles only. The reader cannot
  directly name the unrelated run. An empty array explicitly declines
  to select any pair.
* **Roles** uses [this prompt](roles.txt). Require exactly three role
  fields with a paste number or JSON null, or the sole field
  `"refuse":true`. A null makes no claim. Three nulls keep all six
  possible pairs. A refusal retains no pair and withholds both answers.
  Repeated IDs in a complete schema are contradictory claims. Preserve
  them for scoring. No bijection satisfies them.

Use `qwen3:4b-instruct-2507-q4_K_M` at digest
`0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`
in JSON mode with temperature 0, seed 11, context 4096 and output limit
128. Freeze the twelve complete requests. For A through F, send one
isolated request to Pair then one to Roles. Give neither the version
ID, other comments, expected answers or future assertion. Record each
attempt once. No retries, corrections, extractions by hand or tuning.
An invalid or unavailable reading makes no transfer or citation and
receives no reading or set credit. It cannot count as explicit refusal.

## Reuse

Keep the [parser](../select-catalog.lang), [two-row inference](../probes/inference.rzk)
and [field agreement rule](../partial/README.md) unchanged. The first
two pastes have the same column order and the third reverses it.
Assume fixed row order and one permutation. Generate all six migrations
from this issue. Save both interpretations and all compatible pairs,
including any failed migrations, before choosing a new case-sensitive
tag on the second old column. Replay transport without the text,
model, roles interpreter or key. Check both Rzk modes.

## Scoring and stopping

Evaluate the batch once in A through F order. Report for each reader

* Exact response in its own schema. For Pair this is an empty array
  unless the ordered pair is identified.
* Exact role claims and disposition across both schemas. Score only
  explicit claims. A pair never receives credit for naming the unrelated
  run by implication. Count invented assignments, omitted known facts
  and conflict refusals separately.
* Exact retained pair sets, each lost compatible alternative and any
  extra alternatives. Count the cost of declining a partial case even
  if the refusal was appropriate for the reader's format. Separate
  refusal from narrowing by an invented claim.
* Correct placements and citations, correct holds, misses and false
  answers per field. An incorrect positive counts as missed and false.
  Check the exact spelling of every delivered payload.

F requires explicit refusal. E has no confirmed roles and all six
alternatives. Both withhold both fields. Record the first failure for
each reader, including an incorrect interpretation hidden by correct
field answers. Require Roles to preserve the claims and sets, deliver
the additional justified placement and citation, withhold where required
and make zero invented claims or false recommendations. Stop after this
comparison, irrespective of outcome.
