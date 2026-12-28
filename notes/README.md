# Reading migration evidence from GitHub comments

**M5 failed the safety test.** With a frozen Qwen reading, both ordinary
lookup and checked transport recovered eight of 13 justified regression
checks. Each also released four incorrect checks. The same two methods
had recovered all 13 without a false release using [supplied migration
records](../reuse/README.md). Neither has shown an accuracy advantage
over the other.

[Protocol](PROTOCOL.md) · [Comments](comments.json) · [Results](results.json) ·
[All 16 decisions](details.json) · [Reading audit](fidelity.json) ·
[Candidate audit](audit.json) · [Offline replay](REPLAY.md)

## One note caused two wrong releases

Upgrade **u8** asks whether a second preview of an unchanged file should
reuse the cached result. The old check requires `preview.flag` **on**.
For candidate **h**, [comment H](comments.json) describes these runs.
Each row is a separate execution profile.

| Profile | First history | Second history | Correct action for h | Qwen's reading led to |
| --- | --- | --- | --- | --- |
| Local | Reverse once | Preserve twice | Withhold, the histories disagree | Release with `render.flag` on |
| Remote | Reverse once | Reverse once | Release with `render.flag` off | Release with `render.flag` on |

Qwen reported preservation on **every** run of H. The [proof for H](examples.rzk)
checks exactly the resulting pair of answers. Both are wrong against the
[manual key](../reuse/expected.json). The local mistake also promoted h
over a usable source, **g**. The local and remote requests shared the same
old setting and expected behavior. They differed only in the requested
execution profile.

## The comparison

One independent writer turned [shuffled run facts](facts.txt) into 24
synthetic comments, one per upgrade and source link. A manual review
against the brief found no discrepancy in profile, order, repeat count,
empty histories or direction. The wording is regular and explicit.
These are new comments about a known bank, with no new repositories,
pools or labels.

Frozen Qwen received each comment once and never saw the late requests.
We kept all 23 replies and one timeout, with no retries. Then we
attached the [same 16 assertions](../reuse/requests.json) used in M4.
An assertion specifies the old setting and whether the second preview
must rebuild or reuse the cached result.

Cosine ranks the three sources by the [M4 matrix](../reuse/cosines.json).
The other methods prefer a source with a supported assertion in the
requested profile, then use the same similarity and fixed pool order.
Ordinary lookup consults the inferred tables. Checked transport computes
along the inferred flag routes. Every first choice goes through the same
checked release using only inferred histories. No fallback is allowed.

| Evidence | Ranking | Correct reuse | Correct hold | Miss | False release | Selection errors | Transfer errors |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| M4 supplied | Cosine | 7 | 3 | 6 | 0 | 6 | 0 |
| M4 supplied | Ordinary | 13 | 3 | 0 | 0 | 0 | 0 |
| M4 supplied | Checked | 13 | 3 | 0 | 0 | 0 | 0 |
| M5 inferred | Cosine | 4 | 3 | 7 | 2 | 6 | 4 |
| M5 inferred | Ordinary | 8 | 2 | 2 | 4 | 2 | 5 |
| M5 inferred | Checked | 8 | 2 | 2 | 4 | 2 | 5 |

The first four counts partition 16 requests per row. Thirteen have at
least one usable source. Three require a hold. A false release includes
an incorrect setting or an unsupported source, even on an otherwise
answerable request. Selection and transfer errors are overlapping
diagnostics. Selection failed when a usable source existed but the
nominee was unusable. Transfer failed when the final answer differed
from the label for that nominee, including withholding a required check.

Both evidence methods recovered **u2-local, u2-remote, u5-remote and
u7-local** over inferred cosine. Neither lost any correct inferred
cosine reuse. Both lost **u3-remote and u8-remote** from supplied cosine
and made false releases. Either failure suffices to reject the
[decision rule](PROTOCOL.md#scoring-and-stopping-rule). Ordinary and
checked agreed on every candidate, nomination and released answer.
There was no path-specific retrieval gain.

## What went wrong

Only **10 of 24** comments matched in full. Out of 48 profiles, 27
matched exactly, 14 were well formed but different, seven were unusable
and zero reported explicit uncertainty. The timeout on A accounts for
two unusable profiles. L reported three remote histories where at most
two were allowed. W used bare booleans for runs. X mapped two old
settings to the same new value. See the [first attempts](replies.jsonl)
and [decoded readings](readings.json).

Eight of the 21 profile discrepancies changed a candidate decision.
Three changed the flag on a supported check, two made an unsupported
check appear usable and three blocked a usable check. The other 13
included lost repetitions, shifted history boundaries and errors
inside histories already blocked by other evidence. For example,
Qwen reported only one of B's two identical remote reversals and
still gave the correct answer.

| Note and profile | Source | Effect of using the reading |
| --- | --- | --- |
| T local | u1/b | Three reversals became preservation. Both evidence methods chose b with the wrong setting. |
| G local | u3/h | The setting was wrong. All methods chose another valid source, c. |
| L remote | u3/c | Invalid history count blocked a justified check for all three methods. |
| D local | u4/g | The two histories appeared to agree. Both evidence methods released a check where none was justified. |
| A local | u5/f | The timeout removed the only usable candidate. All methods held. |
| U local | u7/g | An extra conflicting run blocked g. Both evidence methods recovered the check from d. |
| H local | u8/h | The disagreement vanished. All methods chose h over g and released an unsupported check. |
| H remote | u8/h | Both reversals became preservation. All methods used the wrong setting. |

Compared with their own M4 runs, ordinary and checked each lost five
correct reuses (u1-local, u3-remote, u5-local, u8-local and u8-remote).
Cosine lost three (u3-remote, u7-local and u8-remote). No method gained
a correct reuse over its own supplied baseline.

The [independent replay](../notes-audit.lang) reads the old setting's
column directly from every proposed run and requires agreement inside
and across nonempty histories. It uses neither the ordinary lookup nor
Rzk. Both candidate methods agreed with it on **48 of 48** and with the
manual key on **40 of 48**. Every release followed the proposed reading
for its chosen source. The four false releases all came from treating
a reversal as preservation. A valid table and a checked route cannot
establish that the table faithfully represents the comment.

This is a small, paired synthetic comparison. A timeout counts as a
failure of the pipeline. The result does not isolate a model error rate
for production issues or establish a general text embedding. A later
[offline direction check](../veto/README.md) withheld the known false
releases and kept the original correct checks. The [M5 result](results.json)
is unchanged. See the [roadmap](../ROADMAP.md#current-experiment) for
the next test.
