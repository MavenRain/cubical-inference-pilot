# Does a list question help on a fresh issue?

This [M2 experiment](https://github.com/MavenRain/cubical-inference-pilot/blob/55939b45b4b196b95d446719e221a00daf834f75/ROADMAP.md#current-experiment)
tests the [two policies](../grouped/PROTOCOL.md) on one new synthetic
[GitHub issue](thread.md). Here Paste 3 swaps the two columns relative
to both other exports. The old check refers to the second column.

## Freeze before writing

Fix the [individual facts](facts.txt), [pairings](pairing.json),
[role and dispute key](key.json), [updates](events.rzk) and
[field answers](expected.json) before sending the shuffled individual
facts and a writing brief to a new writer. Give the writer no examples,
pairings, prompts, code or scoring key. Keep the first wording, including
any ambiguities. Each row describes an alternative thread.

| Pair | Evidence | Before | Label | Correction |
| --- | --- | --- | --- | --- |
| A | Both exclude 2 | Left only | Left, 3 | Left, 3 |
| B | Old 2, exclude 1 | Left, 3 | Left, 3 | Left, 3 |
| C | Dispute about 1 | Hold | Hold | Hold |
| D | Neither identifies a run | Hold | Left, 3 | Left, 3 |
| E | Dispute about 3, exclude 2 | Hold | Hold | Left, 3 |
| F | Both exclude 1 | Left only | Left, 3 | Left, 3 |
| G | One identifies old 1 | Hold | Left, 3 | Left, 3 |
| H | Old 1, upgraded 2 | Right, 2 | Hold | Hold |

A number is the paste to cite. Hold withholds both fields. The supplied
label names Paste 3 as upgraded. The subsequent correction retracts an
old label on 3 and confirms upgraded 3. It leaves a dispute on 1 in
place. In H the new label leaves no eligible run pair.

## One reading per comment

Use the [unchanged reader and phrase check](../grounding/PROTOCOL.md).
Freeze all 16 requests with the issue, [role prompt](../stated/roles.txt)
and one comment each. Run A through H in pair order, first then second.
Use the shared `qwen3:4b-instruct-2507-q4_K_M` in JSON mode, digest
`0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`,
temperature 0, seed 11, context 4096 and output limit 128. Preserve
every first attempt, including failures. No retries, training, changes
to the prompt or rule, or calls to repair claims.

Share the proposals and evidence spans. Keep matched roles fixed.
For each unmatched proposal retain both possibilities independently
by source, even for repeated roles. Derive the complete histories and
marker profiles with both Rzk checkers.

## One question per policy

At the first disagreement follow the original [single](../clarification/PROTOCOL.md)
and [extended](../grouped/PROTOCOL.md) rules. Only the extension can
offer a list of every unmatched proposal if there are at least two.
Maximize the smaller gain in actionable fields, then the larger gain.
Keep the best single on ties. Freeze all offers, choices and displayed
claims before simulating replies from the individual comment key.
A list yes means at least one displayed assignment has explicit support.

Filter by that one bit from the question stage onward. Save both
nonempty families before introducing a fresh case-sensitive assertion.
Require agreement across complete surviving histories and check both
the transported column and the citation in both Rzk modes.

## Decision rule

Score the 48 field decisions per policy against the frozen answers.
Report correct moves, citations and holds, missed justified releases,
wrong or premature releases, all gains and losses, surviving histories,
claims displayed and list replies. Count each displayed source separately.
A mistaken release cannot be offset by a gain elsewhere.

If no list is selected, report **inconclusive**. Otherwise count a
replication only if the extension recovers at least one missed justified
release, preserves every correct single decision including holds,
keeps all six required column moves in A and F and makes zero false
releases. Report a failed replication for any other selected-list outcome.
Retain every pair and stop after this issue, whatever the outcome.
Replies are simulated. No result estimates real maintainer behavior.
