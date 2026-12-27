# Protocol for partial run evidence

Can a maintainer reuse an assertion even when the discussion fails to
identify a unique upgrade? This is the [M2 test](../ROADMAP.md#current-experiment)
after [evidence selection](../selection/README.md). Reuse the same three
[pastes](../selection/thread.md), their [checked spans](../selection/catalog.json)
and the same [two-probe rule](../probes/inference.rzk). Hold row order
fixed. Assume the importer applies one permutation to both rows.

## Inputs

Use an exhaustive grid of supplied facts. There is one old run, one
upgraded run and one unrelated run. Each must be a different paste.
Each role can be unknown or known to be Paste 1, 2 or 3. Use a
three-digit ID in that order, with 0 for unknown. This gives 64 inputs,
including inconsistent ones. All describe the same synthetic example.
No model call, training or new prose is needed.

For each input, retain every ordered old/upgraded pair consistent with
all known roles. Keep two equal-looking pastes distinct. A compatible
pair stays in the set even if a cell reading fails or no migration can
be derived. A failed reading must never silently become an exclusion.
Save the alternatives and their checked migrations or holds before
introducing a new, case-sensitive assertion on the second old column.

## Comparisons

1. **One pair.** Give advice only when there is exactly one compatible
   pair. Its migration determines the column. Its upgraded ID determines
   the citation.
2. **Agreement.** For nonempty sets, recommend a column only if every
   candidate yields the same destination with the payload unchanged.
   Cite an upgraded paste only if its ID is the same in every candidate.
   The roles can justify a citation even when the cells cannot justify
   a transfer. For the empty set withhold both answers.

Run both policies on the same frozen alternatives in both Rzk modes.
Check each set against an independent enumeration of all six assignments
of roles to pastes. Derive the expected destinations directly from the
literal columns, independently of the Rzk computation. Compare placements
and citations separately. Count correct answers, correct holds, missed
answers and false advice. A wrong positive counts as both missed and
false. Keep unanswered cases in the denominator.

## Decision and stopping rule

* `200` must give a useful column without a guessed citation.
* `100` must withhold on conflicting destinations.
* `310` must give both answers, and `110` must give neither.
* Include cases with a uniquely known upgraded paste but an uncertain
  column. Include failed readings as separate proof controls, outside
  the 64 complete-catalog cases.
* Require exact sets, agreement with the independent answers on every
  input and zero false advice. Record all errors for either policy.
  Do not tune the reader or expand the study after seeing results.

The experiment tests what follows from stipulated facts. It does not
test extraction from prose, estimate accuracy on real issues, or check
an actual importer.
