# Transport under partial evidence

A maintainer remembers that **Paste 2 came from the old importer**.
The records do not identify the upgraded paste. Can the maintainer still
put a new regression assertion in the correct column?

**Yes, for these [three CSV pastes](../selection/thread.md).** Paste 2
has `opal, flint` down its second column. Both possible upgrades have
that sequence on the left. The assertion belongs on the left, but
neither Paste 1 nor Paste 3 is justified as the citation.

## Results

We checked all 64 ways to specify or omit one paste number for each
of the three roles. Every retained set matched an independent
enumeration. We froze the six checked migrations and all 64 sets
**before** introducing a new second-column assertion, `retain CoBaLt`.
Both Rzk modes produced identical answers on all 128 queries.

| Policy | Correct placements | Correct column holds | Correct citations | Correct citation holds | False answers |
| --- | ---: | ---: | ---: | ---: | ---: |
| Require one pair | 24/29 | 35/35 | 24/27 | 37/37 | 0 |
| Check agreement for each field | 29/29 | 35/35 | 27/27 | 37/37 | 0 |

**Eight additional answers came from seven cases.** The single-pair
rule missed placements on `001`, `002`, `003`, `020` and `200`. It missed
citations on `010`, `020` and `030`. The overlap is `020`. All other
answers were the same.

[Results by case](results.json) · [Independent expectations](expected.json) ·
[Hand calculation](reference.md) · [Offline replay](REPLAY.md)

## Reading the cases

Each digit identifies one paste in the order **old, upgraded, unrelated**.
Zero means the role is unknown. An arrow in the table runs from the
old paste to the upgraded one.

| ID | Compatible pairs | Where to put `CoBaLt` | Which upgraded paste to cite |
| --- | --- | --- | --- |
| `200` | 2 → 1, 2 → 3 | Left | Withhold |
| `010` | 2 → 1, 3 → 1 | Withhold | Paste 1 |
| `020` | 1 → 2, 3 → 2 | Left | Paste 2 |
| `100` | 1 → 2, 1 → 3 | Withhold | Withhold |
| `310` | 3 → 1 | Right | Paste 1 |
| `110` | None | Withhold | Withhold |

In `010` the upgraded paste is known. Starting at Paste 2 would swap
the columns, while starting at Paste 3 would preserve them. This
explains why a citation can survive without a column recommendation.
In `110` one paste would have to play both roles. An empty set cannot
justify either answer.

The [protocol](PROTOCOL.md) uses the earlier study's fixed row order
and single-permutation assumption. It asks what can be concluded
**given** the partial facts. We used no model or training in this step.

## What travels

The [facts interpreter](../partial-facts.lang) filters six ordered pairs.
A [second implementation](../partial-reference.lang) fills in the unknown
roles, rejects assignments with repeated IDs and reads literal columns
vertically. It shares the input grid and source catalog. It never calls
the pair filter or uses the saved permutations. The scorer compares
[every pair list](alternatives.json), including order, and both fields.

The [Rzk role rules](roles.rzk) enumerate the six bijections. The
[bindings](binding.rzk) check each [saved set](sets.rzk) against those
rules and each [migration](saved.rzk) against the earlier two-row
inference. An excluded pair has no vote. A retained pair whose migration
failed has a vote that blocks the column recommendation.

[Agreement](agreement.rzk) counts possible pairs and compares votes
separately for the two fields. Its [laws](agreement-laws.rzk) show why
a failure or conflicting votes cannot be outvoted. Even if later
observations agree with one another, the blocked field stays blocked.

[Transport](transport.rzk) uses the existing [dependent lift](../migrations/lift.rzk).
Each successful column vote carries a proof that its payload equals
the input. The checker can therefore compare slots without assuming
a procedure to decide equality of arbitrary payloads. Erasing the
proof gives the same action as `move`. Citations depend on the upgraded
paste ID alone.

The [general transport laws](transport-laws.rzk) include two damaged
families outside the 64-case count. In `200`, one failed reading
blocks the placement. In `020`, it blocks the placement while both
possible pairs still support citing Paste 2. The [new assertion](assertion.rzk)
was introduced after the [freeze](https://github.com/MavenRain/cubical-inference-pilot/commit/cedc6cc1900fec0c285a4b91ce7ff091f36cd295).
It needs no new reading of the issue.

## Scope

These are exhaustive assignments for one synthetic issue. Thirty are
contradictory. The counts describe coverage of a finite input space.
They do not estimate accuracy on GitHub. The supplied roles, interpretation
of the CSV text and assumptions about the importer remain outside the
proof. An incorrect fact can exclude the true route and make a wrong
answer look unanimous. Ordinary enumeration also computes the correct
answers here. The checked construction gives us an explicit reason
for retaining a field and a way to apply the saved evidence to a
new payload.

The [frozen reader comparison](../stated/README.md) tested this rule
on independently worded comments. It found a reading error that both
field answers concealed.
