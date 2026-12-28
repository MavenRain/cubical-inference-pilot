# Can two descriptions catch a wrong migration?

**Three of the four original errors survived agreement.** Qwen
inferred the same wrong local histories from both writers' comments. Requiring agreement kept every correct reuse and introduced
no new assertion. It blocked one wrong flag across all three methods. The
[decision rule](PROTOCOL.md#single-decision) failed.

[First comments](../notes/comments.json) · [Second comments](../wording/comments.json) ·
[Reading pairs](evidence.json) · [Decisions](decisions.json) ·
[Scores](results.json) · [Replay](REPLAY.md)

## One source, two outcomes

The earlier regression for source **h** in upgrade **u8** starts with
`preview.flag` on. The late request asks which `render.flag` setting
should still produce a reused preview. The execution profile matters.

| Profile | Supplied evidence | First reading H | Second reading 01 | Require agreement |
| --- | --- | --- | --- | --- |
| Local | One history reversed the flag. The other preserved it twice. | On | On | **On, wrong.** The histories disagree, so hold. |
| Remote | Both histories reversed the flag. | On | Off | **Hold.** The second reading alone gave the right flag. |

[The paired histories](evidence.json) show what happened. Both local
readings turn the reversal into preservation. The two model answers then
support exactly the same incorrect check, including its cache expectation.
The remote disagreement catches a mistake without choosing a replacement.

## All 16 requests

Each method keeps its [original first choice](../notes/predictions.json).
The second row for each method shows what that nominee would provide
using the new reading alone. Agreement can only keep an original assertion
or withhold it. It compares the setting and expectation together. An
original hold stays held. Thirteen requests have a justified reuse
somewhere in the pool and three require a hold.

| Method | Reading | Correct reuses | False releases | Misses | Correct holds |
| --- | --- | ---: | ---: | ---: | ---: |
| Cosine | First | 4 | 2 | 7 | 3 |
| Cosine | Second | 6 | 2 | 5 | 3 |
| Cosine | Agreement | 4 | 1 | 8 | 3 |
| Ordinary lookup | First | 8 | 4 | 2 | 2 |
| Ordinary lookup | Second | 10 | 3 | 1 | 2 |
| Ordinary lookup | Agreement | 8 | 3 | 3 | 2 |
| Checked transport | First | 8 | 4 | 2 | 2 |
| Checked transport | Second | 10 | 3 | 1 | 2 |
| Checked transport | Agreement | 8 | 3 | 3 | 2 |

A false release is an assertion that the [manual key](../reuse/expected.json)
does not support for the nominated source. A miss is a hold when some
candidate could have answered. [Detailed grades](details.json) separate
these from holding correctly. Ordinary and checked results tie on this bank.

| Method | Same assertion | Both held | First only | Second only | Different assertions | Repeated wrong | Correct reuses lost |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Cosine | 5 | 8 | 0 | 2 | 1 | 1 | 0 |
| Ordinary lookup | 11 | 3 | 0 | 1 | 1 | 3 | 0 |
| Checked transport | 11 | 3 | 0 | 1 | 1 | 3 | 0 |

The first five counts partition the requests. The last two measure
errors and losses. Each evidence method had **two disagreements**,
on `u3-remote/c` and `u8-remote/h`. In both cases the second reading
alone was correct. Cosine had those and **one more**, on `u7-local/g`.
Its second reading alone would have released a new wrong assertion
there. The original hold prevented that release.

## Which errors repeated?

Count a shared failure once per request and source. The last two
rows below concern conflicting histories. Correcting just the proposed flag
would still release an unsupported assertion.

| Request and source | Comments | Both released | Manual key |
| --- | --- | --- | --- |
| `u1-local/b` | T and 20 | Off, rebuilt | On, rebuilt |
| `u4-local/g` | D and 24 | Off, rebuilt | Hold |
| `u8-local/h` | H and 01 | On, reused | Hold |

For all three, **even the full decoded local histories were identical**
across writers. Requiring equality of the entire decoded histories
would still have passed those three mistakes.

## What was frozen

The [protocol](PROTOCOL.md) fixed the comparison before inference. We
used the existing [independent wording](../wording/README.md), with no
new writing, training, embeddings, lexical check, prompt change or reranking.
Slot numbers never enter the model prompt. Even 12 and 15, which have
identical text, received separate attempts.

| Local commit | First material fixed at this stage |
| --- | --- |
| `6b28e95` | [Requests](requests.json) and [agreement rule](../agreement-gate.lang) |
| `5500afc` | All [24 first attempts](replies.jsonl) and [anonymous readings](readings.json) |
| `f56ee3c` | [48 histories by source and profile](frozen.rzk) before attaching late requests |
| `9f5f5dd` | [Second candidate answers](checked.json) and [general agreement proofs](exact.rzk) |
| `29152eb` | [Second alone](second.json), [agreement](predictions.json) and [48 comparison proofs](cases.rzk) before grading |

The first capture had one timeout. The second had 24 replies. Across
48 profiles the first reading matched 27 reference histories exactly,
differed on 14 and had 7 invalid profiles. The second matched 24,
differed on 16 and had 8 invalid profiles. Neither recording included
explicit uncertainty. History fidelity and the correctness of a
particular reuse measure different things.

## What the proofs establish

For any complete assertion, [the two directions](exact.rzk) show that
the gate supports it exactly when both input decisions support it.
[Concrete comparisons](cases.rzk) use both original and second terms
for the same profile and source. The ordinary lookup and both Rzk
evaluators produced the same 48 second candidate answers.

The proofs concern interpreted evidence. The two writers used the same
synthetic facts and the same model read both descriptions. The comments
and first results were already known. This is one paired diagnostic,
with no estimate of a real-world failure rate or evidence of a
path-specific retrieval advantage. Stop here under the protocol.
The [CI comparison](../ci/README.md) then tested proposals against
separate run observations. The [roadmap](../ROADMAP.md#current-experiment)
records the current test.
