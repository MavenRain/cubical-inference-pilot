# Does checking for a supporting phrase improve issue triage?

**The phrase filter made this issue harder to triage.** Frozen Qwen
got all 16 comments right. The filter kept six of the 15 correct
role assignments and dropped nine. The raw readings gave 48 correct
field decisions. Filtering gave 42 correct decisions, four false
releases and two missed answers.

Keep the evidence spans for inspection. A failed match is too weak
a reason to erase a proposal. The [previous issue](../disputes/README.md)
had five invented roles in separate readings. This one had none,
so it cannot tell us how many inventions this rule would remove.

## Two comments, one justified move

The [issue](thread.md) contains three pasted CSV exports. The two
columns have the same header. A maintainer wants to move a regression
assertion on the second old column and cite the upgraded output.
In case D, two comments agree.

> The backup catalog identifies Paste 3 as belonging to the unrelated job.

> The artifact index lists Paste 3 as an output of the unrelated job.

Qwen returned only `unrelated = 3` for each. That leaves two possible
comparisons, **1 to 2** and **2 to 1**. Both swap the columns. The
assertion can move **left** immediately, while the citation must wait.

The [fixed grammar](../ground-link.lang) missed both “as belonging to”
and “as an output of”. Removing both claims reopened all six possible
pairs. The filter lost the justified move. A later label identifying
Paste 1 as upgraded let both methods give the same answers, although
the filtered history still allowed an extra old run.

## A lost dispute can release a false answer

In G the two comments assigned incompatible roles to Paste 2.

> The deployment record places Paste 2 with the upgraded importer.

> The build worksheet ties Paste 2 to the old importer.

The raw history held both fields throughout. The filter missed both
phrases. Its history for G became identical to A, where records were
missing, and D, where records agreed. The later label released two
answers in G. The subsequent correction also released both because
the dispute had disappeared. The correction concerned **Paste 1**,
so it could not settle the dispute about **Paste 2**.

The [proofs](assertion-laws.rzk) show two consequences for any
deterministic function given only the filtered history. Before the
label, it cannot both move the assertion in D and withhold it in A.
After the common label, it cannot both answer in A and hold in G.
These statements apply to either starting column and any payload.

## All eight pairs

We froze the [rule and key](PROTOCOL.md) before a separate writer
saw the 16 shuffled [facts](facts.txt). Both conditions used the
same [first replies](replies.jsonl), one per [comment](comments.json).
For each comment, the filter could keep or drop each proposed role.
It had no access to the paired comment.

Each row covers the initial state, the supplied label and the targeted
correction. The last column counts filtered stages where both the
column and citation were right. The raw readings got 3/3 on every row.

| Case | Evidence | Correct claims dropped | Both fields right |
| --- | --- | ---: | ---: |
| A | Missing records | 0 | 3/3 |
| B | Old 3, upgraded 1 | 1 | 3/3 |
| C | Disputed 1, unrelated 3 | 0 | 3/3 |
| D | Both say 3 is unrelated | 2 | 2/3 |
| E | Old 2 and upgraded 1 in one comment, unrelated 3 in the other | 2 | 2/3 |
| F | Denial about 1, old 2 | 1 | 3/3 |
| G | Disputed 2 | 2 | 1/3 |
| H | Both say 2 is unrelated | 1 | 3/3 |

**The first filter failure was B.** Losing the old-run label allowed
2 to 1 as well as 3 to 1. Both swap columns and cite Paste 1, so the
field answers hid the error. D was the first wrong field decision.
E lost the initial citation. In H a second statement preserved the
same constraint after the first was dropped. The denial in F
confirmed no positive role.

| Measure | Raw | Filtered |
| --- | ---: | ---: |
| Exact comments | 16/16 | 8/16 |
| Invented / omitted roles | 0 / 0 | 0 / 9 |
| Exact dispute targets | 2/2 | 1/2 |
| False disputes on controls | 0/6 | 0/6 |
| Exact initial histories | 8/8 | 3/8 |
| Exact eligible sets | 24/24 | 11/24 |
| Exact state, constraints, eligible set and fields | 24/24 | 11/24 |
| Correct column decisions | 24/24 | 21/24 |
| Correct citation decisions | 24/24 | 21/24 |
| All individual field decisions | 48/48 | 42/48 |

The [audit](audit.json) records both proposals and retained spans.
For example, C keeps “Paste 1 came from the old importer” at bytes
31 through 64 of comment B. The [results](results.json) identify
every removed claim under `grounded.removed.byCase`.

## What this establishes

We froze the [histories](histories.rzk) before the [events](events.rzk)
and all [48 stages](states.rzk) before introducing the case-sensitive
literal `JuniperQ6`. Both Rzk modes computed the [field answers](answers.txt)
without the original comments or another model call. The [restriction
proof](restrict-laws.rzk) checks that each retained role has its
original paste number. The [byte checks](../ground-citations.lang) verify the quotes.
The [independent key](key.json) supplies the semantic standard.

This is one synthetic issue with related cases, fixed row order, one
column permutation and supplied update meanings. No training, retries
or changes to the rule followed the fresh wording. The raw reader
passed this test. The filter failed it. Neither result establishes
accuracy on other issues.

[Offline replay](REPLAY.md) · [Protocol](PROTOCOL.md) ·
[One clarification](../clarification/README.md) ·
[Current experiment](../ROADMAP.md#current-experiment)
