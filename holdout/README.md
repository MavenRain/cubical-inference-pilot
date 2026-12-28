# Five more correct decisions on one new GitHub issue

**A list helped when the same mistaken claim appeared twice.** On this
[synthetic issue](thread.md), the option to show several claims in one
question gave **48/48** correct field decisions. Asking about one claim
at a time gave **43/48**. Both policies asked two questions. The list
policy showed one additional claim.

The [predeclared test](PROTOCOL.md) passed. All five gains came from
**one simulated no** in pair A. They are repeated observations of the
same clarification. No list received a yes.

[Results](results.json) · [Every decision](details.json) · [Offline replay](REPLAY.md) · [Roadmap](../ROADMAP.md#current-experiment)

## What can a maintainer reuse?

A regression test checks the **second** of two columns named `tag`.
We need to move a new assertion to the upgraded export and cite that
export when justified. The three pasted CSVs have lost their run labels.

| Export | First row | Second row |
| --- | --- | --- |
| Paste 1 | mango, slate | slate, mango |
| Paste 2 | mango, slate | slate, mango |
| Paste 3 | slate, mango | mango, slate |

Exactly one paste came from the old importer, one from the upgraded
importer on the same ordered rows, and one from an unrelated job.
The [eight pairs](pairing.json) are alternative versions of the thread.
Each has three stages. First we have the two comments. Then a supplied
label identifies Paste 3 as upgraded. Finally a correction retracts an
old label on Paste 3 and confirms the upgrade.

The [writer](comments.json) saw only [shuffled individual facts](facts.txt)
and a short brief. The wording stayed very close to those facts.
Frozen Qwen read each comment once. Both policies used the same
[16 replies](replies.jsonl), [phrase checks](audit.json) and
[marker observations](profiles.txt). Neither received the new assertion
until both sets of surviving histories were [saved](groups.rzk).

## A single reply rules out two claims

In A, comments P and D independently say Paste 2 was unrelated.
Qwen also assigned Paste 2 to the upgrade in **both** comments.
Only the unrelated roles had matching phrases. That leaves two
source-specific proposals to check, with four possible combinations.

| Question | Displayed assignment | Simulated reply | Histories left |
| --- | --- | --- | --- |
| Single | P calls 2 upgraded | No | Neither proposal, or D alone |
| List | P calls 2 upgraded, or D calls 2 upgraded | No | Neither proposal |

Keeping D's proposal would make Paste 2 both upgraded and unrelated.
That invalid history blocks a unanimous move. Asking whether **any**
listed comment explicitly supports the assignment rules out both
errors with one no. The two remaining run orders, 1 to 3 and 3 to 1,
both swap the columns. They disagree on the upgraded paste.

| Stage in A | Single | List |
| --- | --- | --- |
| Before the label | Hold both | Move left, hold citation |
| After the label | Hold both | Move left, cite Paste 3 |
| After the correction | Hold both | Move left, cite Paste 3 |

This accounts for all three recovered moves and both recovered citations.
The [proof](laws.rzk) works for either starting column and any payload.
The [actual run](answers.txt) moved `JuniperR4` intact. The payload
was chosen after the histories were frozen. No model read it.

## What the scores leave open

In E, one comment identifies Paste 3 as old and 2 as unrelated.
Another calls 3 upgraded. Neither policy asks until the correction.
Both then ask whether comment F identifies 2 as upgraded. The list
would have included a second claim, that F identifies 2 as unrelated.
It tied the best single on potential gains. The [tie rule](../grouped/PROTOCOL.md)
kept the single. Both get a no.

After correction, the histories agree on moving left and citing 3.
One permits only the old run 1. The other also permits old run 2.
The [key](expected.json) rules out 2. The [proof](laws.rzk) uses
that run to distinguish the two histories, then proves that their
answers agree for every attachment. A correct transfer can coexist
with an incomplete reading.

The remaining six pairs needed no questions. C's dispute about Paste 1
persisted, and H had no compatible run pair after the new label.
Both conditions withheld both fields.

| Across 8 pairs and 3 stages | Single | List allowed |
| --- | ---: | ---: |
| Correct field decisions | 43/48 | 48/48 |
| Justified column moves made | 12/15 | 15/15 |
| Justified citations made | 11/13 | 13/13 |
| Correct holds | 20/20 | 20/20 |
| Missed justified releases | 5 | 0 |
| Premature or wrong releases | 0 | 0 |
| Repeated-evidence moves in A and F | 3/6 | 6/6 |
| Questions asked | 2 | 2 |
| Claims displayed in total | 2 | 3 |
| Most claims shown together | 1 | 2 |
| Surviving histories summed across stages | 34 | 31 |

The extension preserved every correct single decision. In all 24
pair and stage combinations at least one complete history matched
the key under each policy. Requiring **every** survivor to match
gives a stricter measure.

| Stages where all survivors matched | Single | List allowed |
| --- | ---: | ---: |
| Dispute target or status | 19/24 | 22/24 |
| Independent run pairs | 18/24 | 21/24 |
| Eligible run pairs | 20/24 | 23/24 |
| All three in the same history | 18/24 | 21/24 |

The [details](details.json) record the assignments, differences and
field decisions at each stage. The [questions](questions.json) include
the unchosen offers. [Simulated replies](replies.json) are separate
from [Qwen's original readings](replies.jsonl).

## Limits

This replicates the [earlier result](../grouped/README.md) on one
new synthetic issue. We deliberately included repeated evidence.
The reader and the two field rules were already tailored to CSV
imports. Updates were supplied and replies came from the key. The
run gives no estimate of how often a real maintainer would encounter
this mistake, answer a list correctly or benefit from the extra claim.
No training or tuning occurred. The [old citation study](../old-citation/README.md)
then used these same saved histories to identify the original failing
export. The [roadmap](../ROADMAP.md#current-experiment) tracks the next test.
