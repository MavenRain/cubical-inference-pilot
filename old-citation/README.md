# Which export came from the old importer?

A maintainer wants to link the original failing CSV. The [earlier
study](../holdout/README.md) answered two different questions about
the upgraded run. Which column gets the regression assertion? Which
paste can we cite for that run?

**Keeping the histories recovered 9 of 12 justified old citations with
single questions and 11 of 12 with list questions.** Keeping only
the two previous answers allowed one safe citation under either policy.
Direct enumeration of the saved run pairs matched the checked field on
every decision. This is evidence for retaining alternatives. We saw no
accuracy advantage for paths over the same structured information.

[Protocol](PROTOCOL.md) · [Replay offline](REPLAY.md) ·
[Scores](results.json) · [All decisions](details.json)

## Two identical answers, two different sources

After the label update, cases B and G both put the assertion on the
**left** and cite **paste 3** for the upgraded run. The saved migrations
show why the old citation must differ.

| Case | Old to upgraded | Previous answers | Cite for the old run |
| --- | --- | --- | --- |
| B after the label | 2 to 3 | left, paste 3 | paste 2 |
| G after the label | 1 to 3 | left, paste 3 | paste 1 |

A function of the two previous answers must return the same result
for B and G. Any paste would be wrong for at least one. The
[collision proof](collision.rzk) shows that a rule safe on both
single-question cases must withhold, for any attached payload.

The fields can also separate in the other direction. Before the label,
G permits both 1 to 2 and 1 to 3. Neither earlier answer is available,
yet the maintainer can cite paste 1. After the correction, E permits
both 1 to 3 and 2 to 3 in one surviving history. Both earlier answers
are available, yet we cannot tell which paste was old.

## What the saved histories recovered

Each policy supplies the same eight cases at three stages, before the
label, after the label and after the correction. The [reference
pairs](../holdout/expected.json) justify 12 old citations and require
12 holds. The 24 decisions are related observations on one synthetic
issue. The two policies reuse those observations.

| Policy | Method | Correct citations | Correct holds | Misses | False releases | Correct overall |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Single | Checked field | 9/12 | 12/12 | 3 | 0 | 21/24 |
| Single | Direct enumeration | 9/12 | 12/12 | 3 | 0 | 21/24 |
| Single | Two previous values | 1/12 | 12/12 | 11 | 0 | 13/24 |
| List | Checked field | 11/12 | 12/12 | 1 | 0 | 23/24 |
| List | Direct enumeration | 11/12 | 12/12 | 1 | 0 | 23/24 |
| List | Two previous values | 1/12 | 12/12 | 11 | 0 | 13/24 |

Both policies passed the [decision rule](PROTOCOL.md#decision).
Single recovered eight citations and list recovered ten in groups
where a rule seeing only the previous answers must withhold to avoid
an error. The extension preserved all 96 earlier decisions, two fields
in each of 48 rows, including earlier holds. The files call the policy
that allows a list `extended`.

Every miss was a hold where the reference requires paste 1. The
[enumeration](enumerated.json) gives the exact survivors.

- **A after the label and after the correction, single only.** One
  history supports 1 to 3. Another is invalid. Dropping it would
  silently change the evidence.
- **E after the correction, both policies.** One history still allows
  either source for paste 3. The other permits only 1 to 3. The narrower
  history cannot settle the broader one's ambiguity.

## How much can the two previous values tell us?

The [frozen lookup](../oldcite-values.lang) knows the CSV layout.
Pastes 1 and 2 have the same column order and 3 reverses it. The lookup
uses the move and upgraded paste to infer a unique possible source when
both fields are present. Only H before the label identifies one.

We also computed a retrospective upper bound. Group each policy's rows
by their [identical previous answers](classes.json). Even with the
labels, a rule restricted to those values can safely cite a paste only
if every row in the group requires the same paste.

| Column | Upgraded paste | Single rows | List rows | Safe old citation for the entire group |
| --- | --- | ---: | ---: | --- |
| held | held | 12 | 9 | none |
| left | held | 1 | 2 | none |
| left | 3 | 10 | 12 | none |
| right | 2 | 1 | 1 | paste 1 |

The measured lookup attains that bound on this bank. The bound uses
the labels after the freeze. It applies only to rules that must avoid
every false release and have no case ID, stage, history or other input
that could distinguish rows in the same group.

## What was checked

The [new field](field.rzk) returns a separate `OldExport` alongside
the existing transferred assertion and upgraded citation. Each
surviving history must permit at least one migration. Every permitted
migration in every survivor must support the same old paste. A dispute,
invalid history, empty set, unavailable witness or disagreement blocks
release. [Soundness](soundness.rzk) proves the support condition for
any release over the saved migration representation. The [field
laws](field-laws.rzk) also check preservation of the earlier answers.

We froze the outputs before scoring on these already known cases.
There was no new reading of the issue, model call, question or change
to the survivors. The proof takes the recorded evidence as given.
It cannot establish that a reader extracted the right evidence from
the report. The remaining ambiguity in E shows why that matters.

The [configuration study](../config/README.md) subsequently reused
the agreement rule with a different kind of migration. The [roadmap](../ROADMAP.md#current-experiment)
tracks the next test.
