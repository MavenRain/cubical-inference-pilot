# Which issue attachment should a maintainer open first?

**Try tickets with a frozen Qwen proposal first. Let the trace decide
what to reuse.** On this known synthetic bank, that order recovered
every justified regression check in four fewer attachment reads
than cosine. It worked even when the proposal supplied the wrong
setting or no setting at all.

[Protocol](PROTOCOL.md) · [Orders](orders.json) · [One read](one.json) · [Up to two](two.json) · [Scores](results.json) · [Per-request grades](details.json) · [Replay](REPLAY.md)

## Results

Each row covers the same 16 requests. Thirteen have at least one
source with a justified answer. For the other three, withholding the
check is correct. A reuse counts only when both the flag and the
expectation match the [manual key](../reuse/expected.json) for the
selected source and profile.

| Order | Read limit | Correct reuses | Correct holds | Misses | False releases | Reads |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Cosine | 1 | 7 | 3 | 6 | 0 | 16 |
| Model | 1 | 11 | 3 | 2 | 0 | 16 |
| Cosine | 2 | 11 | 3 | 2 | 0 | 25 |
| Model | 2 | 13 | 3 | 0 | 0 | 21 |

The one-read choices reproduce the [previous trace-only
decisions](../ci/trace.json) byte for byte when written in that
study's format. At the higher limit, cosine opened nine more files
and gained four answers. The model order opened five more and gained
two. Both retained every previously correct request. Each correctly
held `u4-local`, `u4-remote` and `u6-remote`.

**Where the lead came from.** Both orders found `u5-local` and
`u8-local` on the second read. Cosine also recovered `u1-local` and
`u2-local`. The remaining difference came from two remote profiles.

| Request | Cosine inspections | Model inspections | Supported result |
| --- | --- | --- | --- |
| `u2-remote` | `b`, then `d`, both held | [`c`](../ci/attachments/u2-c.json) | On, rebuild |
| `u5-remote` | `e`, then `f`, both held | [`h`](../ci/attachments/u5-h.json) | Off, rebuild |

Cosine placed both supported tickets third. We know that from
grading. Neither cosine search inspected its third attachment.

## Follow one check

The [later request](../reuse/requests.json) for `u5-local` asks to
reproduce the old preview with the flag on and to verify that a
second preview reuses the cached result. [Qwen's saved readings](../notes/checked.json)
supported no proposed answer for this profile. Both orders therefore
used the same ranking, `e`, `f`, `h`.

1. In [`e`](../ci/attachments/u5-e.json) one local history reverses the
   flag and the other preserves it. The reader holds. At a limit of one,
   the search ends here.
2. That checked hold allows inspecting [`f`](../ci/attachments/u5-f.json).
   All local histories reverse the flag. In the first run, old on and
   new off both produce `V3`. Compare preview tokens only
   within the same run and history. The result is **off, reuse**.
3. Stop. The trace from `e` contributes no rows to the result from `f`.
   The local search never opens `h`, even though the model order uses
   it for the remote request.

The settings also illustrate why a proposal has no authority to
release an answer. On `u1-local`, the [original proposal](../notes/predictions.json)
picked `b` and said off. The [trace](../ci/attachments/u1-b.json)
supported **on**. The search kept the source, checked the transfer
and returned on with the rebuild expectation.

## What was checked

The [ordering code](../scan-order.lang) ranks within each original
three-ticket pool. Cosine uses the saved similarities. The model order
puts candidates with an assertion for that profile first, then uses
the same similarity and pool position. Only the presence of a proposal
matters. There is no reranking after a hold.

The [reader](../scan-open.lang) keeps the requested profile and all
its histories. [Rzk and ordinary lookup](../scan-check.lang) agreed
on all 46 visits across the two orders. The [general laws](laws.rzk)
preserve the first supported source and payload, require a first hold
for any second visit, and establish that changing unseen answers
cannot affect either receipt. The [32 concrete equalities](cases.rzk)
connect the one-read and two-read receipts to the checked transfers.
An early stop quantifies over every possible unseen second answer.
The [individual replay](../scan-single.lang) also matched every search
with only its inspected attachments available.

## Limits

A read is one attachment opened for one request under one order.
Repeated opens count again. The two-read totals include the first
read once. They exclude generating the embeddings and Qwen proposals,
proof replay and scoring. Four fewer opens alone cannot establish
a saving in total time or compute.

The [traces](../ci/README.md) and the expected answers share supplied
run facts. We already knew which requests were difficult. The proofs
assume the observed preview IDs correspond within each run and the
relevant histories were recorded. They establish properties of the
declared evidence and search rule. They cannot certify the source of
the logs or the interpretation of unfamiliar prose. Ordinary lookup
gave the same answers. The [fresh comparison](../fresh/README.md)
repeated this test on independently worded issues with an executable
reference. The [roadmap](../ROADMAP.md#current-experiment) records the
decision and the next test.
