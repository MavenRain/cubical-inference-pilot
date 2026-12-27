# Can a later comment safely unlock a transfer?

**Yes, if the saved history preserves the dispute.** With that
distinction supplied, the pilot made all 12 field decisions correctly.
Each of the two frozen readers got 10/12. Their mistakes had opposite
consequences for a maintainer.

## One comment, two histories

A maintainer needs to move a regression assertion to the upgraded CSV
importer and cite the paste that supports the move. In the
[previous study](../stated/README.md), both histories initially led
to the same advice, hold both fields.

* **E.** The run records were missing.
* **F.** Two equally credible records called Paste 3 the old run and
  the upgraded run. Neither had been withdrawn.

Now the same comment arrives in both histories.

> Paste 3 is the upgraded run.

In E the old run could be Paste 1 or Paste 2. Both
[saved migrations](../stated/saved.rzk) exchange the two columns.
The assertion on the **second** old column can move **left**, and
the maintainer can cite **Paste 3**. In F, repeating one account
leaves the other account on record. Under the [declared policy](PROTOCOL.md),
both fields stay on hold.

The next comment is an explicit correction.

> I checked the record calling Paste 3 the old run. That entry was
> wrong. Paste 3 is the upgraded run.

Now F permits the same move and citation. Applying this correction
in E leaves its answer unchanged. The events were supplied as
[typed inputs](events.rzk).

## What the three representations did

We replayed the two [saved readers](../stated/plans.rzk) and a
[supplied control](frozen.rzk) that records which paste has incompatible
roles. Each used the same [update function](change.rzk), six migrations
and [field agreement rule](../partial/agreement.rzk). We saved all 18
[history states](states.rzk) before adding a [new assertion](assertion.rzk)
that the second old column must retain the literal `MapleX7`.

| History and stage | Pair reader | Role reader | Supplied control | Required |
| --- | --- | --- | --- | --- |
| E before | Hold | Hold | Hold | Hold |
| E after label | **Hold** | Left, cite 3 | Left, cite 3 | Left, cite 3 |
| E after correction | Left, cite 3 | Left, cite 3 | Left, cite 3 | Left, cite 3 |
| F before | Hold | Hold | Hold | Hold |
| F after label | Hold | **Left, cite 3** | Hold | Hold |
| F after correction | Left, cite 3 | Left, cite 3 | Left, cite 3 | Left, cite 3 |

Each hold withholds both fields. Every move preserved the spelling
of `MapleX7`. Bold cells mark the first field error for each reader.

**Pair** had declined both histories. The first mismatch was already
in E before any update. All six pairs were possible, but the refusal
retained none. We conservatively kept a bare refusal closed on a
plain label and allowed a restart on explicit correction. This missed
two justified answers in E. A bare refusal carries no dispute target.

**Roles** had left every role unknown. Its first mismatch was F before
the update. It retained six pairs where the dispute allowed none.
The label narrowed these to two, producing two premature answers.
The original reading error had been invisible in both field answers.

| Measure across six checkpoints | Pair | Roles | Control |
| --- | ---: | ---: | ---: |
| Exact state, including disputed paste | 2/6 | 4/6 | 6/6 |
| Exact set of eligible pairs | 4/6 | 4/6 | 6/6 |
| State, pairs and both answers all correct | 2/6 | 4/6 | 6/6 |
| Correct positive answers | 4/6 | 6/6 | 6/6 |
| Correct holds | 6/6 | 4/6 | 6/6 |
| Missed answers | 2 | 0 | 0 |
| False answers | 0 | 2 | 0 |

## What the proofs establish

For either reader, E and F have equal starting values. Any function
of that value with the same later evidence must give equal answers.
The [proof](assertion-laws.rzk) shows that no such function can
satisfy both required outcomes after the label. It also checks the
control's swap and citation for any payload on either source column.
The [transition laws](change-laws.rzk) check repeated labels, an
unrelated correction and the preservation of a separate restriction
on the old run.

This is a controlled replay of two histories from one synthetic issue.
The checkpoints are related observations. We supplied the dispute,
the meaning of each later comment and the rule for withdrawing a
record. The result depends on that rule. It does not establish that
a model can recognize a dispute or a correction in unfamiliar text.
No model ran and no original issue text was needed for this replay.

The [dispute recognition study](../disputes/README.md) tests whether
separate readings can recover the target from the comments themselves.

[Results by step](results.json) · [Offline replay](REPLAY.md) ·
[Current experiment](../ROADMAP.md#current-experiment)
