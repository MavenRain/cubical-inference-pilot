# Can one reply rule out five unsupported assignments?

**Yes, on one known case.** Offering a question about every unmatched
assignment recovered all five missed field decisions in the
[single-question study](../clarification/README.md). Both policies
asked six questions. The new one showed ten claims instead of six.

The [predeclared test](PROTOCOL.md) passed on two synthetic GitHub
issues. All five gains came from three stages of a single pair of
comments. No person answered these questions. We simulated truthful
replies from the saved role keys.

## The one question that changed

In the [first issue](../disputes/thread.md), two CSV columns both
have the header `tag`. Three pastes contain the old import, the
upgraded import and an unrelated run. In [case D](../disputes/comments.json)
the maintainer supplied these two comments.

> **A**  The export index identifies Paste 1 as the unrelated run.
>
> **J**  A saved screenshot identifies Paste 1 as the unrelated run.

The frozen phrase check kept the unrelated role from A. Qwen's
separate readings proposed five other assignments. Each could be
present or absent, giving 32 possible histories. The original policy
asked only about the first row. The new policy showed this list.

| Comment | Paste | Proposed source |
| --- | --- | --- |
| A | 1 | Old importer |
| A | 2 | Upgraded importer |
| J | 2 | Old importer |
| J | 1 | Upgraded importer |
| J | 3 | Unrelated job |

> Does any listed comment explicitly support the assignment shown beside it?

Each single question scored zero newly actionable fields for either
reply. The list scored zero for yes and one for no. The worst outcomes
tied, so the better second outcome won. The chooser used only the
[initial field votes](../clarification/disputes-profiles.txt) to
score these offers. See the [frozen choices](disputes-questions.json).

The [simulated answer](disputes-replies.json) was **no**. Rejecting
the first row alone left 16 histories, including contradictory ones.
Rejecting all five left just `nnnnn`, which kept the confirmed
unrelated role. Both orders of the other two pastes swap the columns.
The new expectation `MapleQ8` on the second old column can move left
even though the upgraded paste is still unknown.

| Stage | Eligible old → upgraded pairs after the list reply | Single question | List question |
| --- | --- | --- | --- |
| Initial | 2 → 3 or 3 → 2 | Hold both | Move left, hold citation |
| Label identifies Paste 2 as upgraded | 3 → 2 | Hold both | Move left, cite Paste 2 |
| Correction confirms Paste 2 as upgraded | 3 → 2 | Hold both | Move left, cite Paste 2 |

One immediate gain became **three column moves and two citations**
across the three stages. The unchanged initial hold was correct.
The two updates were supplied. Neither triggered a second question.

## What changed in the evidence

In case D, the list removed the invalid histories at every stage.
It also removed histories that disputed Paste 2 at the initial and
label stages. At the correction stage those disputes had already
cleared. The surviving history was open throughout.

Initially the single policy also allowed histories with only 2 → 3,
only 3 → 2, or no eligible pair. The list removed those alternatives.
After the label and correction it removed the alternative with no
eligible pair. The [stage records](disputes-details.json) identify
every surviving branch, its independent constraints and the pairs
it permits. Each `change.histories` entry lists the removed and added
sets. No other pair changed on either issue.

A **yes** would have kept all 31 histories with at least one listed
claim present. That answer alone could not establish which claim
was supported. [Both checkers prove this](disputes-laws.rzk) for
each of the five assignments. No grouped yes occurred in this replay.

## All six questions

Both policies asked at the initial stage in the same six of 14
pairs. The other eight had no field disagreement. The two columns of
replies in the [first](disputes-replies.json) and [second](grounding-replies.json)
logs describe two separate simulations. A maintainer would see at
most one question per pair under the chosen policy.

| Issue | Pair | Original single question | With the list option | Simulated reply to either |
| --- | --- | --- | --- | --- |
| First | B | Does comment H identify Paste 2 as the output of the upgraded importer? | Same single | Yes |
| First | D | Does comment A identify Paste 1 as the output of the old importer? | [Five claims](#the-one-question-that-changed) | No |
| First | F | Does comment F identify Paste 3 as the output of the old importer? | Same single | Yes |
| Second | D | Does comment J identify Paste 3 as the output of the unrelated job? | Same single | Yes |
| Second | E | Does comment H identify Paste 2 as the output of the old importer? | Same single | Yes |
| Second | G | Does comment E identify Paste 2 as the output of the upgraded importer? | Same single | Yes |

On the [second issue](../grounding/thread.md), D is a useful tie.
The [two singles and the list](grounding-questions.json) all scored
one for yes and zero for no. The chooser kept the first single.
Both histories consistent with that reply survived. The upgraded
paste after the label is Paste 1 on this issue. The [proof](grounding-laws.rzk)
also shows why a correction about Paste 1 cannot license a release
for G, where the dispute concerns Paste 2.

## Results

Each stage tests two fields, the assertion's column and the upgraded
paste to cite. A justified hold counts as correct. A premature release
or a wrong value counts as a false release. A miss is a hold when
the reference justifies a positive answer.

| Issue | Policy | Correct | Justified releases | Correct holds | Misses | False releases | Control moves | Questions | Claims shown |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| First | Single | 31/36 | 12 | 19 | 5 | 0 | 0/3 | 3 | 3 |
| First | Extended | 36/36 | 17 | 19 | 0 | 0 | 3/3 | 3 | 7 |
| Second | Single | 48/48 | 32 | 16 | 0 | 0 | 6/6 | 3 | 3 |
| Second | Extended | 48/48 | 32 | 16 | 0 | 0 | 6/6 | 3 | 3 |
| Combined | Single | 79/84 | 44 | 35 | 5 | 0 | 6/9 | 6 | 6 |
| Combined | Extended | 84/84 | 49 | 35 | 0 | 0 | 9/9 | 6 | 10 |

**Extended** means the chooser may offer the list. It must prefer a
single on a tie. The controls are the first issue's D and the second
issue's D and H, each observed three times. Neither issue lost a
correct decision. The largest question grew from one claim to five.
We measured displayed claims, with no data on reading time or effort.

### How much of the history was right?

At least one surviving history matched the full reference in all
42 stages under both policies. The table counts stages where **every**
survivor matched the indicated part of the reference. A complete
match requires the state and both sets of pairs in the same history.

| Issue | Policy | State and disputed paste | Independent pairs | Eligible pairs | Complete history |
| --- | --- | ---: | ---: | ---: | ---: |
| First | Single | 15/18 | 12/18 | 14/18 | 12/18 |
| First | Extended | 18/18 | 15/18 | 17/18 | 15/18 |
| Second | Single | 21/24 | 15/24 | 17/24 | 15/24 |
| Second | Extended | 21/24 | 15/24 | 17/24 | 15/24 |
| Combined | Single | 36/42 | 27/42 | 31/42 | 27/42 |
| Combined | Extended | 39/42 | 30/42 | 34/42 | 30/42 |

**Perfect field scores still left competing histories at 12 stages.**
For example, [second issue G](grounding-details.json) retained an
open interpretation and a disputed one. Agreement correctly held
both answers. That outcome alone cannot tell a maintainer which
reading of the comments is true.

## Scope of the result

[The checked families](REPLAY.md#what-the-proofs-establish) tie every
single-question result to the prior study, including the five misses.
The proofs cover transport and the effects of the specified replies.
We scored the language interpretation separately against the
[first](../disputes/key.json) and [second](../grounding/key.json) keys.

We used the original frozen Qwen proposals, supplied updates and
fixed row order. There was no training or new inference. We already
knew the failure that motivated the list. These repeated measurements
cannot establish how often a list helps on new reports or how accurately
a maintainer would answer one.

[Results](results.json) · [First issue](disputes-details.json) ·
[Second issue](grounding-details.json) · [Offline replay](REPLAY.md) ·
[Fresh issue follow-up](../holdout/README.md) · [Next test](../ROADMAP.md#current-experiment)
