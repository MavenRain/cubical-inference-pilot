# Checking a proposed flag change against the comment

**On these 24 saved comments, the direction check blocked every incorrect
release and kept every correct one.** Ordinary lookup and checked transport
each kept **8 of 13** justified regression checks. Cosine kept **4 of 13**.
Five requests still went unanswered by both evidence methods. The
[original M5 safety test](../notes/README.md) remains a failure.

[Protocol](PROTOCOL.md) · [All 48 decisions](decisions.json) ·
[Quoted evidence](evidence.json) · [Results](results.json) ·
[Per-request scores](details.json) · [Offline replay](REPLAY.md)

## What a veto can do

For upgrade **u8**, source **h**, the old test starts with
`preview.flag` on. The [reader](../notes/README.md#one-note-caused-two-wrong-releases)
proposed `render.flag` on for both machines. [Comment H](../notes/comments.json)
gives different reasons to withhold.

* **Local.** The first history reversed the flag and the second preserved
  it. The directions conflict. Another source, **g**, was usable, but the
  choice of **h** was frozen.
* **Remote.** Both histories reversed the flag. Keeping it on contradicts
  that text. The reference calls for **off**. The veto can only remove
  the proposal, so the answer stays empty.

The check starts with the [original first choice](../notes/predictions.json).
It compares the old and proposed settings to determine which direction the
proposal requires. It then asks whether the quoted evidence for that profile
supports exactly that direction. If so, it keeps the same source, flag and
expected cache behavior. Otherwise it keeps the source and withholds the
assertion. The 18 existing holds stayed held.

## All proposed releases

Each row groups identical decisions and citations across the listed methods.
“All three” includes cosine. The flag column runs from the old value to the
proposed value. Lowercase letters identify sources within an upgrade.
Uppercase letters identify comments. The [decision log](decisions.json)
includes the exact sentence that established each profile, the supporting
text, byte ranges and the full assertions before and after the check.

| Request | Methods | Source / note | Flag | Decision and evidence | Verbatim text |
| --- | --- | --- | --- | --- | --- |
| u1-local | Ordinary, checked | b / T | off to off | blocked, reverse | “All three changed off to on and on to off” |
| u1-remote | All three | a / E | on to on | retained, preserve | “The remote worker had one history containing one run that kept off as off and on as on.” |
| u2-local | Ordinary, checked | d / S | on to on | retained, preserve | “Every local run kept off as off and on as on” |
| u2-remote | Ordinary, checked | c / B | off to on | retained, reverse | “Both runs in the remote worker's history changed off to on and on to off.” |
| u3-local | All three | c / L | on to on | retained, preserve | “In the preview.flag to render.flag migration, the local machine had one history with two runs, each keeping off as off and on as on” |
| u4-local | Ordinary, checked | g / D | off to off | blocked, conflict | “The first changed off to on and on to off” <br> “The second kept off as off and on as on” |
| u5-remote | Ordinary, checked | h / N | off to off | retained, preserve | “The remote worker's first history had two runs and its second had one, all keeping off as off and on as on.” |
| u6-local | All three | f / I | off to off | retained, preserve | “The local machine's only history for preview.flag to render.flag contained one run that kept off as off and on as on” |
| u7-local | Ordinary, checked | d / P | off to off | retained, preserve | “All three kept off as off and on as on” |
| u7-remote | All three | g / U | off to off | retained, preserve | “The remote worker's history contained two runs, both keeping off as off and on as on.” |
| u8-local | All three | h / H | on to on | blocked, conflict | “The first contained one run that changed off to on and on to off” <br> “The second contained two runs that each kept off as off and on as on” |
| u8-remote | All three | h / H | on to on | blocked, reverse | “The remote worker had two histories of one run each, both changing off to on and on to off.” |

The 12 rows cover 30 proposed releases. They share sources, comments and
requests. Counting the ten blocks as independent observations would
overstate the evidence. Across all 48 comment profiles the rule recorded
9 preservations, 7 reversals, 17 conflicts and 15 unclear readings.
These are the extractor's categories, with no manual accuracy claim for
the 48 readings.

## Results against the original manual key

Each method faced 16 requests. Thirteen had a usable source and three
required a hold. A false release includes an unsupported source or a
wrong assertion. A miss means withholding when a usable source existed.
The first three numeric columns compare correct reuse counts. The remaining
columns show what changed under the veto.

| Method | M4 supplied | M5 before | M5 after | False releases before / after | Correct holds before / after | Misses before / after |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Cosine | 7 | 4 | 4 | 2 / 0 | 3 / 3 | 7 / 9 |
| Ordinary | 13 | 8 | 8 | 4 / 0 | 2 / 3 | 2 / 5 |
| Checked | 13 | 8 | 8 | 4 / 0 | 2 / 3 | 2 / 5 |

Blocking **u4-local** restored a required hold. The other three blocked
requests for each evidence method became misses. Compared with
[M4](../reuse/README.md), both methods still lost the same five reuses.

| Request | Remaining problem for ordinary and checked |
| --- | --- |
| u1-local | Source b was usable. The proposal had the wrong flag. |
| u3-remote | Source c was usable. The reader gave an invalid history count and the original decision was already a hold. |
| u5-local | The only usable source, f, timed out. The methods selected e. |
| u8-local | The methods chose h despite the conflict. Source g was usable. |
| u8-remote | Source h was usable. The proposal had the wrong flag. |

That leaves two selection errors and three transfer errors per evidence
method. Cosine missed nine reuses, including three it had recovered in M4
(**u3-remote**, **u7-local**, **u8-remote**). See the [full lists](results.json).
Both evidence methods still miss **u3-remote** and **u8-remote** from
supplied cosine, so even the original M5 coverage requirement remains unmet.
Ordinary and checked agree. There is no measured path-specific gain here.

## What was checked

The [reading rule](PROTOCOL.md#fixed-reading-rule) knows a small set of
phrases for both columns of the flag mapping. The failures and wording
were known when it was designed. It does not validate history structure,
repeat counts, the selected source or the cache expectation. A mistaken
reading that happens to imply the same direction can survive.

[The general Rzk proof](soundness.rzk) shows that a released value is the
entire incoming proposal and that its setting follows the recorded change
for the requested profile. [Paired computations](cases.rzk) check both
sides of all 48 decisions against the original M5 candidates. The proofs
take the recorded directions as inputs. Accuracy against the manual
[key](../reuse/expected.json) is a separate measurement.

This single offline diagnostic passed its [own rule](PROTOCOL.md).
It used no new model calls or tuning after the freeze. In the
[second writing test](../wording/README.md), the unchanged rule lost
all previously correct reuses. The [roadmap](../ROADMAP.md#current-experiment)
records the next test.
