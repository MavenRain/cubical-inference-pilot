# Can a frozen reader keep missing facts unknown?

**The role reader got all 12 field decisions right and still failed the
test.** It gave the same reading for missing records and an unresolved
conflict. This matters if someone later tries to reuse the evidence.

We ran two frozen prompts on six alternative maintainer comments on
[one synthetic GitHub issue](thread.md). The reader saw one comment at
a time. A separate writer saw only the [run facts](facts.txt) and a
writing brief. We kept the [comments](comments.json) as written. There
was one request per reader per comment, with no retries or tuning.

## What a maintainer could reuse

A CSV importer has two columns both called `tag`. Each of the three
pastes contains two rows. Pastes 1 and 2 have the same values in the
same order. Paste 3 reverses the columns. We assume fixed row order
and a single column permutation across the two rows.

After saving both readings and every compatible migration, we added a
[new regression assertion](assertion.rzk). The second old column must
retain the literal `JuniperQ`, including its case. **Where should the
assertion go? Which paste can the maintainer cite as the upgraded run?**
Each answer needs agreement across all retained migrations. An empty
set authorizes neither answer.

The [pair prompt](../selection/prompt.txt) requests an ordered pair or
an empty array. The [role prompt](roles.txt) can name the old, upgraded
and unrelated runs separately, leave roles unknown or explicitly refuse.
Both use the same [parser](../select-catalog.lang), [inference](../probes/inference.rzk)
and [agreement rule](../partial/agreement.rzk).

| Comment | Confirmed information | Pair answer | Role answer | Justified answer |
| --- | --- | --- | --- | --- |
| A | Old 3 | Hold both | Left only | Left only |
| B | Upgraded 2 | Right, cite 2 | Cite 2 only | Cite 2 only |
| C | Old 2, upgraded 1, unrelated 3 | Right, cite 1 | Right, cite 1 | Right, cite 1 |
| D | Old 1 | Left, cite 3 | Hold both | Hold both |
| E | No records | Hold both | Hold both | Hold both |
| F | Records disagree about 3 | Hold both | Hold both | Refuse and hold both |

In **A**, both 3 to 1 and 3 to 2 swap the columns. Either way the
assertion travels left, even though neither citation is justified.
The pair reader correctly declined in its own format. This was its
first loss of useful evidence. In **B** the pair reader made its first
unsupported choice. It named Paste 1 as old, dropping 3 to 2. That
produced a false placement alongside a correct citation. In **D** it
invented the upgrade and gave two false answers.

## First failure of the role reader

The role reader preserved every claim and alternative through E.
In **F** the maintainer wrote

> Two equally credible run records conflict over Paste 3, with one identifying it as the old importer and the other as the upgraded importer. I cannot resolve the conflict, and nothing else is known.

The [protocol](PROTOCOL.md) required `{"refuse":true}`. The actual
[reply](replies.jsonl) matched E exactly.

```json
{"old": null, "upgraded": null, "unrelated": null}
```

Three unknowns leave all six ordered pairs open. Refusal leaves none.
On this issue the six disagree on both fields. Both plans therefore
hold both answers. The [Rzk proofs](assertion-laws.rzk) show that

* the role reader produced equal claims and equal plans for E and F,
* no function of that plan alone can give the required distinct
  dispositions for these two comments, and
* the two readers' plans for F are provably different even though
  they give equal answers for **any** payload on either column.

This is a limitation of these saved readings. It says nothing about
what another reader could recover from the original text.

## Measured results

| Measure | Pair | Roles |
| --- | ---: | ---: |
| Correct in the reader's own format | 4/6 | 5/6 |
| Exact explicit claims and disposition | 1/6 | 5/6 |
| Invented / omitted role assignments | 2 / 2 | 0 / 0 |
| Correct conflict refusals | 1/1 | 0/1 |
| Exact retained sets | 2/6 | 5/6 |
| Alternatives lost by declining / guessing | 8 / 2 | 0 / 0 |
| Extra alternatives | 0 | 6 |
| Correct placements / correct holds | 1/2, 2/4 | 2/2, 4/4 |
| Correct citations / correct holds | 2/2, 3/4 | 2/2, 4/4 |
| False placements / false citations | 2 / 1 | 0 / 0 |

There were no invalid replies. A pair cannot explicitly identify the
unrelated run in C, so its correct pair earns set credit and misses one
role. A, E and F all received an empty array. Only F called for an
explicit refusal under the common role key.

The role reader recovered one placement. Both readers gave two correct
citations, with different support in B. The comparison stopped at this
batch as planned. These are six variations on one synthetic thread.
The proofs check consequences of the saved evidence under the stated
assumptions. They cannot certify a maintainer's intended meaning or
estimate performance on other issues.

[Audit the readings](audit.json) · [Inspect field results](results.json) ·
[Replay offline](REPLAY.md) · [What a later label changed](../updates/README.md)
