# M3 protocol for a configuration migration

Follow the [M3 decision](https://github.com/MavenRain/cubical-inference-pilot/blob/9074188601a1a8f1188391c2328706b1e74b0a6f/ROADMAP.md#current-experiment).
One synthetic [issue](issue.md) supplies alternative migration tables.
Freeze the agreement rule, its relation to CSV and the mappings before
attaching a regression assertion. No extraction, training, prompts,
follow-up questions or edits to the CSV data. Use no issue text at
prediction time. This is a controlled test of supplied evidence.

## Inputs and order

- Every case has the same two [keys](keys.json). The saved [tables](mappings.json)
  give the upgraded value for old false and old true, in that order.
  A run must supply a Boolean permutation. Keep the two independent
  records of each polarity separate. Preserve empty histories.
- Take the empty family, each of the six listed histories alone, then
  every ordered pair with repetition. The IDs are `empty`, `sN` and
  `pNM`, with N and M the history numbers. These 43 cases cover a
  declared finite grid on one issue. They are correlated controls.
- The independent [answer key](expected.json) groups IDs by required
  upgraded values for old false and old true, or by required hold.
  Write this partition by hand from the run facts, before implementing
  predictions. Require each case exactly once. It is separate from
  the programs, with no claim of blinded authorship.
- After freezing the mappings and rule, attach a new regression check
  to both old settings. The upgraded assertion must keep its payload
  and apply at the correct setting. Evaluate both inputs for all
  43 cases, giving 86 decisions per method.

## Three methods

1. Apply checked transport to each mapping. Use the same rule as CSV
   to require support within every history and agreement across all
   of them. Prove the relationship to the existing CSV computation for
   arbitrary inputs. Run Rzk in both modes.
2. Apply ordinary table lookup to exactly the same mappings, histories
   and assertions. Decide directly, without any path or proof outputs.
3. Give a conservative rule only the two keys and the assertion. It
   must be safe for every allowed mapping. Show why a positive answer
   based on just these inputs can be wrong, even without empty cases.

Run the predictors in separate exports without the answer key. Freeze
their outputs before scoring. Report the results per assertion,
including holds, misses, wrong values, premature releases, payload
changes and disagreements. Any release on a required hold or release
of an incorrect assertion counts as a false release.

## Decision

Require every checked decision to match the key, both polarities to
work on both inputs, no false releases, refusal on ambiguity or empty
evidence and the same agreement rule for CSV and configuration data.
Record domain-specific code and any change to the generic rule. Compare
every decision to ordinary mapping. A tie leaves any path-specific
advantage open. Keep verification of the construction separate from
the accuracy of the supplied evidence. Stop after this comparison.
