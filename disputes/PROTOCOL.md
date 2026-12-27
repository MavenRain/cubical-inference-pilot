# Can a reader identify a disputed run?

This [M2 test](https://github.com/MavenRain/cubical-inference-pilot/blob/814ef1946adb66de94303925932cc69ede1e8fcf/ROADMAP.md#current-experiment)
uses one [synthetic issue](thread.md) with six alternative [pairs](pairing.json)
of maintainer comments. A separate writer received the twelve shuffled
[fact cards](facts.txt) and a writing brief without pairings, prompts,
scoring rules or repository context. Keep the [wording](comments.json)
unchanged. Freeze this plan and the [key](key.json) before testing.

## Read once

Use the [frozen role prompt](../stated/roles.txt), JSON mode and
`qwen3:4b-instruct-2507-q4_K_M` at digest
`0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`.
Keep temperature 0, seed 11, context 4096 and output limit 128.
Freeze the requests and both interpretations before generation.
For A through F, make three isolated requests in this order.

1. **Together.** Include the issue and both comments in order.
2. **First.** Include the issue and only the first comment.
3. **Second.** Include the issue and only the second comment.

**Separate** uses the last two responses. Give neither method a case
ID in the prompt, the answer key, target, later evidence or assertion.
Each comment has the same heading in either condition. Keep the first
attempt, including any failure. No retries, tuning or hand corrections.

## Recover the history

Keep each response's explicit roles. A null makes no claim. Combine
assignments by role, keeping repeated claims once. The same paste
explicitly named both old and upgraded identifies a dispute. Apply
this rule even within one response. Retain any independent unrelated
label as a constraint for later correction. The rule never consults
the CSV values. A refusal has no target. Never infer one from a missing
role or a contradiction that the response does not name.

An invalid response makes the history unusable. A bare refusal in
either input closes it. Incompatible values for one role, or an
unrelated paste also named old or upgraded, are outside the supported
dispute type. Preserve those claims in the audit and reject that
combination. No votes come from an invalid, declined or disputed state.

## Use the history

Save all twelve histories before applying any update. Hold the
[update policy](../updates/change.rzk) and [agreement rule](../partial/agreement.rzk)
fixed. Check the initial state, the result of the typed label “Paste 2
is the upgraded run” and then a correction retracting the old label
for Paste 2 and confirming that upgrade. Apply the same events to
every case. A bare refusal waits for an explicit correction, which
restarts it without a known dispute target. An explicit dispute
requires correction of the same paste. Freeze all 36 stages before
introducing a fresh case-sensitive assertion on the second old column.

| Pair | Initial evidence | After label | After correction |
| --- | --- | --- | --- |
| A | No records, six possibilities | 1 to 2 or 3 to 2 | Same |
| B | Old 1, upgraded 2 | 1 to 2 | Same |
| C | Disputed 2, unrelated 1 | Still disputed | 3 to 2 |
| D | Both name 1 as unrelated | 3 to 2 | Same |
| E | Disputed 1 | Still disputed | Still disputed |
| F | Disputed 3 | Still disputed | Still disputed |

Enumerate bijections independently using the key. Use literal CSV
columns to check each expected answer under fixed row order and one
permutation. In D both possible initial routes swap the columns even
though there is no single citation. Use both Rzk modes.

## Decision rule

Score explicit claims against the text each request saw. Count any
unsupported role as invented even if another comment corroborates it.
A joint refusal on conflicting evidence matches the prompt, but cannot
identify the target. Record prompt compliance separately from the
disputed paste, independent constraints, eligible pairs and both fields.
A misplaced positive is both false and missed. No implicit label earns
claim credit. Count disagreements at each stage, including those masked
by correct field answers.

Require all dispute targets, zero invented roles or false disputes on
controls and exact histories, pairs and field decisions throughout.
Report each method's first failure in A through F order, checking
readings before updates. Stop after this comparison regardless of
outcome. This tests recognition of the initial dispute only. The
meanings of the later events are supplied.
