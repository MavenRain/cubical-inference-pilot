# Can an issue supply the missing column correspondence?

**Yes for these structured pastes. The direct parser passed. Frozen Qwen
failed the reading test.** Both used the same checked migration action.
There was no training. [Replay offline](REPLAY.md) or inspect the
[frozen protocol](PROTOCOL.md) and [per-report scores](results.json).

Two CSV columns have the header `tag,tag`. A maintainer has a regression
assertion on the second column. After an upgrade, which column should
inherit it? The headers alone cannot say. In P01 the maintainer pasted
two rows before and after the upgrade.

| Probe | Before | After |
| --- | --- | --- |
| 1 | `pear,plum` | `plum,pear` |
| 2 | `plum,pear` | `pear,plum` |

Assume a single fixed column permutation and unchanged row order. Only
exchange fits both observations. We saved that migration **before** we
introduced a new assertion, “retain the exact value `KiWi`”. Its new
home is the left column. P03 has the same headers but preserves the
rows, so its assertion stays on the right. A different algorithm could
imitate either permutation on two rows and behave differently on `KiWi`.
We tested the placement of the assertion. We did not run an importer.

## Results

Each reader saw the same [eight synthetic comments](reports.json).
The report writer received the [reproduction facts](assignments.txt)
and layout instructions, with no access to the comparison, prompt or key.
The prose and spacing vary. The headings, fences, header and two-row
format are controlled. These are eight linked cases about one issue.

| Reader | Exact literals | Exact spans | Grounded reports | Correct placements | Missed | Controls held | False transfers |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Direct parser | 64/64 | 64/64 | 8/8 | 4/4 | 0 | 4/4 | 0 |
| Frozen Qwen | 8/64 | 8/64 | 1/8 | 1/4 | 3 | 4/4 | 0 |

A malformed or unavailable reading scores zero for its eight cells
under the [precommitted rule](PROTOCOL.md). This is strict extraction
credit. Some malformed replies contain correct words. Only P01 was
well formed and grounded for Qwen. All four of its control refusals
came from failed readings. They provide no evidence that Qwen recognized
ambiguity. The parser supplied complete readings on all four controls,
including an explicit empty field. The Rzk rule then withheld each one.

| Report | Evidence | Required | Parser | Qwen | Qwen reading |
| --- | --- | --- | --- | --- | --- |
| P01 | Both rows exchanged | Left | Left | Left | Exact |
| P02 | Identical values | Hold | Hold | Hold | Incomplete generation |
| P03 | Both rows preserved | Right | Right | Hold | Included headers and fences |
| P04 | First row exchanged, second preserved | Hold | Hold | Hold | Request timed out |
| P05 | Empty final cell | Hold | Hold | Hold | Included headers, changed a word |
| P06 | Both rows exchanged | Left | Left | Hold | Included a header |
| P07 | Changed value | Hold | Hold | Hold | Included headers and fences |
| P08 | Both rows preserved | Right | Right | Hold | Included headers and extra rows |

We attempted each frozen request once. Five of six completed replies
included a header. The two interrupted requests both occurred on
controls. Even excluding them, three of four justified placements were
missed. See [the capture record](REPLAY.md#capture-record) for the lost
partial response and timeout. We stopped here without changing the
prompt, correcting output or running another comparison.

## Smallest failure

P05 is the shortest failing report at 144 UTF-8 bytes. Its full text follows.

````text
Before
```csv
tag,tag
sun,fog
fog,sun
```

I used this CSV to try the import before and after upgrading.


After
```csv
tag,tag
sun,fog
fog,
```
````

The second after-row is line 15. The expected triple is
`[15,"fog",""]`. Qwen produced `[15,"f_og",""]` and included the
`tag,tag` rows. The [reply](replies.jsonl) fails the two-row shape check.
Even a reader allowing those extra rows would have to reject the
changed word. The parser grounds the empty right field at byte range
`[4,4)` on line 15. Both outcomes withhold, for different reasons.

## What was checked

1. [Errand](../probe-source.lang) finds the two pastes in either order.
   The parser splits rows. Qwen supplies line numbers and pairs of
   literals. The shared gate checks block role, row ordinal, line,
   permitted characters and exact reconstruction with one comma. Those
   checks uniquely locate the two field spans in this restricted format.
   [Observations](observations.json) list spans before then after, in
   row order, left then right. A null span list means no reading passed.
2. The [encoder](../probe-encode.lang) gives each nonempty literal the
   number of its first occurrence within these eight cells. The
   [input to Rzk](evidence.rzk) preserves equality of values, gaps and
   refusals. It contains no reader-supplied column identities. Rzk's
   internal stamps `ivy` and `ash` are names for positions. Any occurrence
   of those words in a paste is ordinary data.
3. [Rzk](inference.rzk) requires distinct, reversed source probes and
   checks every cell under both possible permutations. A `Witness r`
   contains a migration, a passing test and a failing alternative, and
   an equality linking the migration to that choice. For any fixed
   reading, [the laws](laws.rzk) give valid charts for every witness and
   equal migrations for any two witnesses. The witness uses the existing
   [two incident Dedekind edges](../migrations/view.rzk) with the same
   bare endpoints. A single straight path does not supply this evidence.
4. Both checkers computed the same [orders](orders.txt). Each
   [saved migration or refusal](saved.rzk) checks [equal to the result
   of inference](binding.rzk). With only that archive, the original
   [action](../migrations/lift.rzk) and the [later assertion](transfer.rzk),
   both modes produced the same [trace](trace.txt). The key is read
   separately during [scoring](../probe-score.lang).

The proofs start at the finite reading. Parsing, interning, the
[reference cells](reference.json), the [key](key.json) and the importer
assumption are outside that proof. The comparison changes the reader
and keeps the action fixed. It does not establish an accuracy advantage
for cubical transport over ordinary matching, or a general embedding of
unfamiliar text.

In the [follow-up study](../selection/README.md) we kept the parser for
literal cells and asked Qwen which pastes the maintainer meant to compare.
The selected pair changed the destination of a new assertion.
