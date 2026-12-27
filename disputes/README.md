# Can a frozen reader identify the disputed run?

**Reading each comment separately recovered all three disputed pastes.
Reading each pair together recovered none.** Neither method passed
the [precommitted test](PROTOCOL.md). Each invented five run roles.
Separate readings gave no false field answers, but missed five
justified answers on a single control.

## The same label can have different consequences

A [synthetic GitHub issue](thread.md) shows three CSV exports. Two
belong to the old and upgraded importers. One is unrelated. Both
columns are called `tag`. A maintainer wants to move a regression
assertion on the second old column and cite the upgraded output.

In case C, the maintainer left two [comments](comments.json).

> The archive notes identify Paste 2 as coming from the old importer and Paste 1 as unrelated. They identify nothing else.

> The release log shows that Paste 2 was produced by the upgraded importer.

The two separate readings identified Paste 2 as both old and upgraded.
The [composition rule](compose.rzk) kept the dispute and the independent
fact about Paste 1. A later label confirming the upgrade left the
dispute open. An explicit correction retracting the old label for
Paste 2 resolved it. That left one possible comparison, **3 to 2**.

We [saved the results](states.rzk) before asking where the new literal
`AlderV9` belongs. Both fields stayed on hold until the correction.
Then the assertion moved **left** and the citation became **Paste 2**.
The [field computation](assertion.rzk) used the saved states and
migrations without a second look at the issue or a new model call.

The joint reading instead supplied a complete assignment. It called
Paste 1 old, Paste 2 upgraded and Paste 3 unrelated. It released both
answers too early. After correction its answers happened to be right
because **1 to 2** and **3 to 2** both swap columns. It still had the
wrong old run.

## Six pairs of comments, one issue

A separate writer saw individual shuffled [facts](facts.txt) without
the [pairings](pairing.json), prompts or [answer key](key.json).
We kept the same [role prompt](../stated/roles.txt) and frozen Qwen
model. The joint condition used six calls. The separate condition
used twelve. No retries or hand corrections were made. The model got
no conflict flag, later event or assertion.

Each row below covers three stages, before any update, after the
supplied label and after the supplied correction. Both events refer
to Paste 2. Each score counts stages where **both** the column and
citation decisions were right, including justified holds.

| Case | Evidence in the comments | Together | Separate |
| --- | --- | ---: | ---: |
| A | No records | 3/3 | 3/3 |
| B | Old 1 and upgraded 2 | 3/3 | 3/3 |
| C | Disputed 2 and unrelated 1 | 1/3 | 3/3 |
| D | Both say 1 is unrelated | 0/3 | 0/3 |
| E | Disputed 1 | 2/3 | 3/3 |
| F | Disputed 3 | 2/3 | 3/3 |

**First joint failure, C.** The joint reading saved exactly the same
history for B and C. A label should permit both answers in B and
neither in C. The [collision proof](assertion-laws.rzk) shows why
a deterministic function of that history alone cannot satisfy both
requirements. The separate histories kept the distinction. They also
held E and F through a correction that addressed a different paste.

**First separate failure, D.** Both comments only identify Paste 1
as unrelated. Either 2 to 3 or 3 to 2 fits. Both swap columns, so the
assertion can move left immediately. A citation must wait for a
label. The joint reading chose 2 to 3 and cited Paste 3 too soon.
The separate readings invented five roles and omitted one. Their
[claims](audit.json) were incompatible, leaving an unusable history.
That lost three placements and two citations. The [proof for D](assertion-laws.rzk)
checks the justified move for either starting column and any payload.

## What the checks measure

| Measure | Together | Separate |
| --- | ---: | ---: |
| Cases matching the prompt | 2/6 | 5/6 |
| Disputed pastes identified exactly | 0/3 | 3/3 |
| False disputes on controls | 0/3 | 0/3 |
| Invented / omitted roles | 5 / 4 | 5 / 1 |
| Exact initial histories | 2/6 | 5/6 |
| Exact eligible sets | 10/18 | 15/18 |
| Both fields correct | 11/18 | 15/18 |
| All evidence, eligible pairs and fields correct | 6/18 | 15/18 |
| Individual field decisions correct | 24/36 | 31/36 |
| False placements / false citations | 3 / 5 | 0 / 0 |
| Missed placements / missed citations | 2 / 2 | 3 / 2 |

The prompt requests a refusal for unresolved conflict. A refusal
would follow that instruction but would leave the target unknown.
We score each claim against the comment or comments that request
actually saw. A correct guess unsupported by that input still counts
as invented. The [reference](../dispute-grade.lang) enumerates
assignments from the key and compares literal CSV columns. A stage
must retain its independent constraints even while a dispute blocks
every eligible pair.

This is one synthetic issue with related observations, fixed row
order and a single column permutation. The [update meanings](events.rzk)
and [policy](../updates/change.rzk) were supplied. Both Rzk modes
checked the computations under the recorded claims. We evaluated semantic
accuracy separately against the independent key. We stopped after the planned comparison.

[Measured results](results.json) · [Frozen replies](replies.jsonl) ·
[Offline replay](REPLAY.md) · [Checking role support](../grounding/README.md) ·
[Current experiment](../ROADMAP.md#current-experiment)
