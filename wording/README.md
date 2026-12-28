# Can the same check survive a different writer?

**No.** With new wording, the frozen rule withheld every proposed
regression check. That includes all eight correct reuses for each
evidence method and all four for cosine. All three methods missed
every answerable request. There were zero false releases because
the rule never allowed a release.

[Protocol](PROTOCOL.md) · [Original comparison](../veto/README.md) ·
[New comments](comments.json) · [All pairs](pairs.json) ·
[Results](results.json) · [Replay](REPLAY.md)

## Same observation, different outcome

The remote worker in **u2** starts with `preview.flag` off. Source **c**
proposes setting `render.flag` on and checking that the preview rebuilds.
Both writers describe the same two reversals in one remote history.

| Comment | Exact text attributed to the remote worker | Decision |
| --- | --- | --- |
| [B](../veto/decisions.json) | “Both runs in the remote worker's history changed off to on and on to off.” | Reverse. Keep the on setting and rebuild check. |
| [02](decisions.json) | “The remote worker has one history with two runs, both with off becoming on and on becoming off.” | Unclear. Withhold the check. |

The extractor located both sentences correctly. Their byte ranges are
`[186, 259)` and `[160, 255)` in the two comments. The
[frozen rule](../veto-words.lang) understands “changed off to on and on
to off”. The new phrase “off becoming on and on becoming off” lies
outside its vocabulary. Both sentences explicitly map off to on and on
to off.

## What changed

One new writing agent received only [shuffled observations](facts.txt),
a [brief](brief.txt) and output instructions. It had no conversation
history or access to the earlier text, prompts, code, source links,
proposals or key. We kept all 24 first comments. Two identical fact sets
yielded identical comments, 12 and 15. They still belong to separate
sources.

Only the evidence for the veto changed. The [original proposals](../notes/predictions.json)
came from the first reader study. We reused the same requests, sources,
settings and expected behavior in both versions. Qwen never saw the new
comments. This test measures the [veto](../veto/PROTOCOL.md), so it
cannot tell us how Qwen would read the second writer.

| Method | Correct reuse before | Correct reuse after | New misses | Total misses after | False releases after |
| --- | ---: | ---: | ---: | ---: | ---: |
| Cosine | 4/13 | 0/13 | 4 | 13 | 0 |
| Ordinary lookup | 8/13 | 0/13 | 8 | 13 | 0 |
| Checked transport | 8/13 | 0/13 | 8 | 13 | 0 |

Each method held correctly on the three requests without a usable
source. No choice changed and no new assertion appeared. See the
[per-request scores](details.json) against the [manual key](../reuse/expected.json).
Across 48 method decisions, 20 previously correct releases became holds,
10 proposals stayed blocked and 18 existing holds stayed held. The
methods share requests. The 20 losses cover eight distinct requests.

## Every proposed release

These rows group identical proposals from the listed methods. The new
reading was unclear in every row. The [paired log](pairs.json) includes
all decisions, including holds. The [original](../veto/decisions.json)
and [new](decisions.json) logs preserve the anchors and verbatim text.

| Request | Source | First / new comment | Methods | First support | Change |
| --- | --- | --- | --- | --- | --- |
| u1-local | b | T / 20 | Ordinary, checked | reverse | Stayed blocked |
| u1-remote | a | E / 09 | All three | preserve | Lost correct check |
| u2-local | d | S / 18 | Ordinary, checked | preserve | Lost correct check |
| u2-remote | c | B / 02 | Ordinary, checked | reverse | Lost correct check |
| u3-local | c | L / 10 | All three | preserve | Lost correct check |
| u4-local | g | D / 24 | Ordinary, checked | conflict | Stayed blocked |
| u5-remote | h | N / 19 | Ordinary, checked | preserve | Lost correct check |
| u6-local | f | I / 11 | All three | preserve | Lost correct check |
| u7-local | d | P / 14 | Ordinary, checked | preserve | Lost correct check |
| u7-remote | g | U / 03 | All three | preserve | Lost correct check |
| u8-local | h | H / 01 | All three | conflict | Stayed blocked |
| u8-remote | h | H / 01 | All three | reverse | Stayed blocked |

## Where the evidence was lost

* **Writing fidelity.** Before seeing the paired scores, Codex transcribed
  both profiles from each comment. The [comparison](fidelity.json)
  matched the supplied facts on all 48 profiles, including both flag
  values, ordering, repeats and empty or missing histories. Codex had
  access to the original facts. No independent human reviewer checked
  this transcription.
* **Profile assignments.** The extractor assigned text to all 48 profiles
  under both wordings. The sequence of sentence assignments changed for
  12 comments. The first wording had 43 local, 41 remote and two
  unassigned sentences. The second had 37 local, 37 remote and none
  unassigned. For example, N and 19 use three and two local sentences
  respectively, and one and two remote sentences. Sentence boundaries
  changed. A different sequence alone does not show a profile error.
  [All assignments](profiles.json) retain the original letter and new number.
* **Direction support.** The first reading gave nine preservations,
  seven reversals, 17 conflicts and 15 unclear results. The second gave
  48 unclear results. All 16 previously clear directions were lost.
  The [new spans](evidence.json) show the text behind each reading.

All 24 new comments used the same opening with Markdown code formatting
and verbs such as “stayed” and “became” for run results. The rule rejects
backticks and only recognizes specific forms of “keep” and “change”.
These features varied together. The remote sentence in 02 shows a
failure even without backticks. The experiment does not estimate the
individual effects or a failure rate for real GitHub issues.

## What the proofs establish

The [paired computations](cases.rzk) compare both releases for each
unchanged candidate, including its payload. Both evaluators agree with
the two sets of saved directions. They cannot certify the English reading
or the [manual transcription](review.json).

The [decision rule](PROTOCOL.md#decision-rule) failed. Keep this veto
as a diagnostic for the original wording only. The earlier
[M5 reader failure](../notes/README.md) stands. No vocabulary, prompt
or ranking was adjusted after the comparison. The [next comparison](../agreement/README.md)
tested the frozen reader directly on both writers' descriptions.
