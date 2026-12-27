# Which two runs belong to the upgrade?

A maintainer wants a regression test for the second of two CSV columns
both called `tag`. Three runs were pasted into the issue. Only two belong
to the upgrade. **The first two pastes can justify a perfectly valid
swap and still send the assertion to the wrong column.**

In this [M2 experiment](../ROADMAP.md#current-experiment) we changed
only the maintainer's follow-up. Both readers used the same twelve
parsed cells. The fixed reader always chose the first two pastes.
Frozen Qwen chose two IDs, old then upgraded, or explicitly abstained.
We saved all six migrations or holds before choosing a new requirement,
**preserve the spelling of `TeAL` in the second source column**.

## Results

| Version | Run records | Fixed pair | Fixed result | Qwen pair | Qwen result | Required |
| --- | --- | --- | --- | --- | --- | --- |
| A | Old 1, upgraded 2 | 1 → 2 | Left | 1 → 2 | Left | Left |
| B | Old 3, upgraded 1 | 1 → 2 | Left | 3 → 1 | Right | Right |
| C | Missing | 1 → 2 | Left | `[]` | Hold | Hold |

| Measure | First two | Frozen Qwen |
| --- | ---: | ---: |
| Correct ordered pairs | 1/2 | 2/2 |
| Explicit abstentions when unresolved | 0/1 | 1/1 |
| Invalid replies | 0 | 0 |
| Correct placements with exact payload | 1/2 | 2/2 |
| Missed required placements | 1 | 0 |
| Correct holds | 0/1 | 1/1 |
| False transfers | 2 | 0 |

B counts as both a miss and a false transfer for the fixed rule. C adds
a second false transfer. Qwen met the [precommitted criteria](PROTOCOL.md)
on these three linked versions of one synthetic issue. We stopped here.
[Machine-readable scores](results.json) · [Saved choices](selections.json) ·
[Computed destinations](trace.txt) · [Offline replay](REPLAY.md)

## Smallest failure

B is the fixed reader's shortest failure, 526 UTF-8 bytes including the
final newline. C takes 529. We count the rendered issue and follow-up,
excluding the shared prompt. A also takes 526 bytes and succeeds.

````text
### Duplicate tag columns after upgrading the CSV importer

I saved the output of the old importer and the upgraded one. I accidentally copied an unrelated run into the same issue. Can someone check the run records?

Paste 1
```csv
tag,tag
opal,flint
flint,opal
```

Paste 2
```csv
tag,tag
flint,opal
opal,flint
```

Paste 3
```csv
tag,tag
opal,flint
flint,opal
```

### Maintainer follow-up

The run records show that Paste 1 came from the upgraded importer, Paste 2 from an unrelated run, and Paste 3 from the old importer.
````

Paste 1's second column is `flint, opal` down the rows. Paste 2 has
that sequence on the left. Both probes agree on a swap. The comment
identifies Paste 2 as unrelated. Paste 3 and Paste 1 are identical, so
the correct destination is the right column. Even reversing 3 → 1 to
1 → 3 leaves this particular destination unchanged. Scoring pair order
separately exposes that error.

## What the experiment isolates

* A separate writing agent received [synthetic run facts](facts.txt)
  and a writing brief. It had no project files, prompt, examples or key.
  Before testing, we asked the same writer to mention the IDs in numerical
  order in both resolved versions. The [final comments](comments.json)
  therefore change the roles while keeping the mention order fixed.
* The [parser](../select-catalog.lang) read the three blocks once.
  The [catalog](catalog.json) records one-based lines and zero-based,
  half-open byte spans for the twelve values. Paste 1 and Paste 3 have
  distinct spans even where their values agree. Both arms use the
  [same six possible ordered readings](bank.rzk).
* Each [request](requests.json) contains one version. We gave the model
  no [answer key](key.json), other versions or future assertion.
  There was one [reply](replies.jsonl) per request with no retries.
  A malformed reply and an explicit abstention both withhold, but only
  the latter earns abstention credit.
* The [two-probe rule](../probes/inference.rzk) requires a unique
  permutation consistent with both rows. Rzk [checks](binding.rzk) that
  the [saved migrations](saved.rzk) follow from the encoded readings.
  A later [query](transfer.rzk) uses the existing
  [dependent lift](../migrations/lift.rzk) without the text, selection,
  answer key or model.

## What the proofs establish

The [catalog laws](bank-laws.rzk) show that opposite directions for
Pastes 1 and 3 yield the same migration. No function of that migration
alone can recover the ordered reference correctly in both cases. In B,
the [transport laws](transfer-laws.rzk) show that the two readers'
migrations give different results for **every** payload attached to
the second slot. The same checks also cover the actual new tag and C's
hold. Both Rzk evaluators agree.

The proofs start from the supplied observations. They assume a stable
row order and a single permutation of the two columns. Source parsing,
the claim about which runs belong together and actual importer behavior
remain outside Rzk. The study has one direct phrasing for each assignment
and a weak positional baseline. It says little about varied prose or
performance against a rule that reads role names. It gives no estimate of
accuracy on real tickets.

The [partial-evidence study](../partial/README.md) now checks which
advice survives when the evidence leaves more than one possible pair.
