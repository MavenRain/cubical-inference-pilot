# Can one clarification protect a transfer?

This [M2 test](https://github.com/MavenRain/cubical-inference-pilot/blob/229d7b1249498602f7efc0209f39008e8972b1f5/ROADMAP.md#current-experiment)
reuses the six [dispute](../disputes/README.md) and eight
[grounding](../grounding/README.md) pairs. These are known synthetic
issues. Use only their saved separate replies, with no calls, tuning
or new wording. The reader's original answer to a joint prompt never
votes. Keep the two migration tables and the two sets of events separate.

## What the chooser may see

Run the [frozen phrase check](../grounding/PROTOCOL.md) on each comment.
Keep every matched assignment. For every unmatched positive proposal
make one independent present or absent choice, including repeated
claims in different comments. Keep the card, role and paste number
together. Never invent a role, repair a refusal, conflate two sources
or discard a branch because it gives no answer. No choice supplies
a negative constraint.

For each assignment of choices, use [read-both](../disputes/compose.rzk)
and both [updates](../updates/change.rzk) in sequence. Use the original
label and correction about Paste 2 on the first issue and Paste 1 on
the second. Keep the dispute target, independent constraints and
eligible pairs of each history. Freeze the histories before transferring
a new assertion. Compute what each history would do to the second
old column and which upgraded paste it would cite, using the original
[field agreement](../partial/agreement.rzk).

## Ask once

Treat the column and citation separately. A field is actionable when
all histories give the same positive answer. A hold in any history
blocks that field. A unanimous hold is agreement, so it cannot trigger
a question by itself.

At the first stage with a disagreement, ask about one unmatched role.
For each candidate split the histories by that claim. Score each outcome
by the number of **newly actionable** fields at this stage compared with
agreement across all histories. Maximizing the lower of the two gains
comes first. Break ties by larger higher gain, then by the first
comment before the second, then old, upgraded, unrelated. Ask even
when both gains are zero. Do not use later stages to pick the question.
If no stage disagrees, ask nothing.

Log the stage, candidates, both gains, choice and question before
accessing the keys. Simulate a truthful yes only when that specific
comment assigns that role to that paste. A no removes the proposal.
It does not identify a substitute or contradict another comment.
Restrict the histories from that stage onward. Leave earlier decisions
unchanged. Never ask twice. Freeze the selected histories before adding
a new case-sensitive literal on the second old column.

## Compare and stop

Compare accepting everything, deleting unmatched proposals, agreement
without a question and agreement after at most one reply. Score each
issue separately against its original key and literal column data.
A false release includes a wrong positive or a positive where a hold
was required. A missed answer is a hold where an answer was justified.
Count questions and questions that unlock no field immediately. Also
report how often a question settles a disagreement by unanimous hold.

For targets, constraints and eligible sets, report both whether the
true state survives in any branch and whether all branches match it.
Count a repeated-evidence move only when the correct column is released.
Inspect the D control on the first issue and D and H on the second.
Report the first field error in issue, case and stage order, checking
the column before the citation.

Require zero false releases, fewer missed answers in total than agreement
alone and every justified column move on the repeated controls. Show
each issue's contribution, including any ties. Record failures and
stop after this comparison. A simulated truthful reply measures the
value of information under the supplied events. It gives no estimate
of how a maintainer would respond.
