# Can a saved history support a new citation?

Follow the [M2 decision rule](https://github.com/MavenRain/cubical-inference-pilot/blob/7c5b88817953a64d85a71642632e3d803b132415/ROADMAP.md#current-experiment)
on the [existing holdout families](../holdout/groups.rzk).
The new field is the paste produced by the **old** importer. This is a
known-case reuse study. The earlier results, including the ambiguity
in E, are public. Do not read the issue or the comments again, run
a model, ask a question, alter a survivor or introduce a new case.

Use A through H, each before the label, after the label and after the
correction. Score the single and extended policies separately, with
24 decisions each. Each policy must keep the original column and
upgraded citation at every stage. Freeze the following outputs before
scoring. Use separate exports with only the required data for each.

## Three readings of the saved data

1. Extend the checked field product over the [frozen migrations](../holdout/saved.rzk)
   and [states](../holdout/states.rzk). Vote on the **first** coordinate
   of each eligible ordered pair. Return an old paste only if every
   surviving history permits at least one pair and every eligible pair
   across all of them has that same source. Disputed, invalid, declined
   and empty histories must each block release. Run Rzk in both modes
   and preserve both old fields, including the exact assertion.
2. Enumerate the ordered pairs directly from the saved state masks and
   group membership with Errand. Use no Rzk computations or previous
   answers. Check each survivor separately before combining results.
3. Keep just the [two displayed field values](../holdout/answers.txt).
   Freeze a deterministic lookup and the partition by identical values
   for each policy. The lookup knows the issue's fixed migration layout,
   which favors this comparison. Pastes 1 and 2 have the same order
   and 3 reverses it. Given a move and upgraded paste, return the only
   distinct source consistent with that move, if unique. Withhold if
   either field is missing. The lookup has no per-case information
   beyond those two values. IDs, stages and policies only address rows.

## Scoring and the information limit

Use only the first coordinates of the [independent eligible pairs](../holdout/expected.json)
as labels. An empty or mixed set requires a hold. Count correct citations,
correct holds, missed justified citations, premature citations and wrong
values. Show every change to a previous field, every difference from
enumeration and all misses and collisions.

After the freeze, calculate the **upper bound** for an error-free rule
using only the two previous values. Within each frozen class, a constant
citation is safe exactly when every reference in it requires that same
paste. If any reference requires a hold, or two require different pastes,
any nonempty answer would be wrong somewhere. Count what the best rule
could recover on this bank given the labels. Keep that retrospective
bound distinct from the frozen lookup. Give a checked example with two
equal previous answers requiring different old pastes.

## Decision

Require at least one justified recovery in a class where no constant
citation is safe, zero false releases, zero changes to the original
answers and exact agreement with ordinary enumeration. Report the
decision for each policy and require both for the combined result.
A tie with enumeration establishes no advantage over ordinary structured
data. Stop after this one comparison.
