# Can one clarification prevent a bad transfer?

**Six questions recovered four answers compared with waiting for all
histories to agree.** The policy made no false releases. It still
missed five answers, exactly the ones missed by accepting every role
proposed by Qwen. It failed the [predeclared test](PROTOCOL.md).

The practical lesson is to keep the alternatives. They give a
maintainer a way to see what blocks a move. One yes/no question
about one proposal can leave several independent mistakes untouched.

## What failed

In [the first issue](../disputes/thread.md), case D has two comments.

> The export index identifies Paste 1 as the unrelated run.

> A saved screenshot identifies Paste 1 as the unrelated run.

That leaves two possibilities, **2 to 3** and **3 to 2**. Both swap
the columns. The assertion on the second old column should move left
immediately. A citation must wait. The later label confirms Paste 2
as upgraded, so the correct citation then becomes Paste 2.

The [audit](disputes-audit.json) shows what reached the chooser.
The fixed rule matched the unrelated role in comment A. Qwen proposed
five additional roles across A and J. All five were wrong. The policy
retained the 32 ways to accept or reject those five proposals.

**The question** was “Does comment A identify Paste 1 as the output
of the old importer?” The [simulated reply](disputes-replies.json) was
no. Of the 16 histories left, one still said Paste 1 was upgraded and
another said Paste 3 was unrelated. Each contradicted the confirmed
role for Paste 1. Under the existing composition rule either
contradiction makes a history invalid. An invalid history votes to
hold both fields, even after the label and correction.

| First issue D | Justified action | After one reply |
| --- | --- | --- |
| Initial | Move left, hold citation | Hold both |
| Label | Move left, cite Paste 2 | Hold both |
| Correction | Move left, cite Paste 2 | Hold both |

[The obstruction proof](disputes-laws.rzk) gives a surviving invalid
history for **each** of the five possible single questions, with a
truthful no. The two conflicts above supply the witnesses. If the
question eliminates one, the other survives. Changing which question
wins a tie cannot recover the three moves and two citations.

## When a question helps

On [the second issue](../grounding/thread.md), D again has two comments
about an unrelated run. This time Qwen proposed only that role and
the phrase check missed both wordings. Confirming just comment J
fixed Paste 3 as unrelated in every remaining history. Both possible
migrations now swapped the columns, so the assertion moved left.
The citation still waited for the label.

All six questions occurred before either update. Each row below
shows the effect of its simulated answer compared with agreement
without a question at the same stage.

| Issue | Pair | Claim checked | Reply | Immediate effect |
| --- | --- | --- | --- | --- |
| Disputes | B | H assigns upgraded to 2 | Yes | Move left and cite 2 |
| Disputes | D | A assigns old to 1 | No | Both fields still held |
| Disputes | F | F assigns old to 3 | Yes | Citation becomes a unanimous hold |
| Grounding | D | J assigns unrelated to 3 | Yes | Move left |
| Grounding | E | H assigns old to 2 | Yes | Cite 1 |
| Grounding | G | E assigns upgraded to 2 | Yes | Both fields still held |

In G, the reply later turned two disagreements into unanimous holds
at each update. The [correction](../grounding/events.rzk) concerned
Paste 1 and could not settle a dispute about Paste 2. The eight other
pairs never needed a question.

## All four policies

Each pair has three stages and two fields. A correct hold counts as
a correct decision. The 84 decisions are related observations from
two synthetic issues. A control move counts only if the correct column
is released. There are nine such opportunities across D on the first
issue and D and H on the second.

| Policy | Disputes | Grounding | Total correct | False releases | Missed | Control moves |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Accept all proposals | 31/36 | 48/48 | 79/84 | 0 | 5 | 6/9 |
| Delete unmatched proposals | 33/36 | 42/48 | 75/84 | 5 | 4 | 8/9 |
| Require agreement | 29/36 | 46/48 | 75/84 | 0 | 9 | 5/9 |
| Clarify once, then require agreement | 31/36 | 48/48 | 79/84 | 0 | 5 | 6/9 |

**The tie with raw acceptance holds at every stage.** The Rzk
comparisons for [disputes](disputes-baseline.rzk) and
[grounding](grounding-baseline.rzk) prove that both policies give
identical column and citation decisions for either starting column
and any payload on these 42 saved groups.

## What the alternatives preserved

A complete history includes the status and dispute target, independent
constraints and eligible pairs. “Any” means that a single retained
history gets all three right together. “All” requires every retained
history to match. These are stricter checks than comparing the final
two fields.

| Policy | Any complete match | All complete | All match status and target | All match constraints | All match eligible pairs |
| --- | ---: | ---: | ---: | ---: | ---: |
| Accept all | 39/42 | 39/42 | 39/42 | 39/42 | 39/42 |
| Delete unmatched | 22/42 | 22/42 | 36/42 | 23/42 | 26/42 |
| Require agreement | 42/42 | 19/42 | 33/42 | 19/42 | 23/42 |
| Clarify once | 42/42 | 27/42 | 36/42 | 27/42 | 31/42 |

The [general proof](unanimity.rzk) shows that a released column or
citation agrees with every surviving history and that a moved payload
is unchanged. The [reference calculation](../clarify-reference.lang)
checks correctness against the original keys and literal CSV columns.
Proofs cannot establish that a comment was read correctly, that a
matched phrase is true, or that a maintainer would reply accurately.

No training or new model calls were used. These were two known issues
with fixed row order, supplied update meanings and truthful simulated
replies. We stopped after this comparison.

[Measured results](results.json) · [First issue details](disputes-details.json) ·
[Second issue details](grounding-details.json) · [Offline replay](REPLAY.md) ·
[Follow-up](../grouped/README.md) · [Current experiment](../ROADMAP.md#current-experiment)
