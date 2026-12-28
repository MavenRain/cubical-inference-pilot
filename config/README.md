# Can a saved migration move a new regression assertion?

**Yes, on this synthetic GitHub issue with supplied mappings.** The
checked rule and direct table lookup each made all 24 required transfers
and all 62 required holds. Neither changed the expected behavior or made
a false release. The two keys alone could never safely select a setting.

[Issue](issue.md) · [Protocol](PROTOCOL.md) · [Replay](REPLAY.md) ·
[Results](results.json) · [All 86 decisions](details.json)

## What changes for a maintainer

The upgrade renames `preview.flag` to `render.flag`. In one build the
setting controls cache reuse. In another it controls bypass. The names
are identical in both migrations.

After freezing the mappings, we attached a [regression assertion](assertions.json)
about a second preview of the same unchanged file. The old flag being
off requires a rebuild. On requires reuse. The new test must keep the
expected behavior even when the setting changes.

| Supplied evidence | Old off, expect a rebuild | Old on, expect reuse |
| --- | --- | --- |
| All runs preserve, e.g. `p14` | New off, rebuild | New on, reuse |
| All runs reverse, e.g. `p25` | New on, rebuild | New off, reuse |
| One history has both polarities, e.g. `s3` | Hold | Hold |
| Two histories disagree, e.g. `p15` | Hold | Hold |
| One history lacks a run, e.g. `p10` | Hold | Hold |
| No histories survive, `empty` | Hold | Hold |

A history lists the runs that could explain the migration. In `p10`,
the first history supports preservation. The second has no usable
run. Pooling the logs would lose that second fact and permit a false
release.

## Results on one controlled grid

| Method | Transfers | Correct holds | Misses | False releases | Payload changes | Correct |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Checked transport](checked.json) | 24/24 | 62/62 | 0 | 0 | 0 | 86/86 |
| [Ordinary mapping](plain.json) | 24/24 | 62/62 | 0 | 0 | 0 | 86/86 |
| [Keys alone](names.json) | 0/24 | 62/62 | 24 | 0 | 0 | 62/86 |

The [six histories](mappings.json) are numbered in order. Each cell
below covers **both** old settings. P means preserve, R means reverse
and a dot means withhold. The single column is `sN`. The other columns
give the second history M in `pNM`. The separate empty family also
withholds.

| First history N | Runs | Single | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | none | . | . | . | . | . | . | . |
| 1 | ash | P | . | P | . | . | P | . |
| 2 | bay | R | . | . | R | . | . | R |
| 3 | ash, bay | . | . | . | . | . | . | . |
| 4 | ash, cedar | P | . | P | . | . | P | . |
| 5 | bay, dune | R | . | . | R | . | . | R |

These are 43 related cases on one issue. The [key](expected.json) was
written by hand before implementing the predictors. It was excluded
from their exports. This design tests the transfer rule given evidence.
It gives no estimate of extraction accuracy or success on real tickets.

## What was reused

- **Agreement.** The existing CSV [vote functions](../partial/agreement.rzk)
  already combine checked values and refuse an empty vote. The original
  [outer loop](../clarification/consensus.rzk) accepted only CSV histories.
  We generalized it once to [batches of any type](agreement.rzk) and
  proved [agreement with CSV](csv.rzk) for arbitrary fields, votes and
  nonempty alternatives. The column, upgraded citation and old citation
  are explicit instances. No earlier CSV code changed.
- **Configuration data and action.** The [reader](../config-bank.lang)
  preserves run identities and history boundaries. The [route](mapping.rzk)
  exposes the migration at the joint of two Dedekind edges. The endpoints
  expose only the key names. A new [field action](transport.rzk) uses that
  joint to select the target setting, carries the payload along two
  dependent paths and compares the settings in each history. The shared
  agreement rule has no configuration branch.
- **Ordinary comparison.** The [table program](../config-ordinary.lang)
  tests each possible target directly against every live row. It uses
  the same tables, histories and late assertion. It does not read an Rzk
  trace. The [keys-only rule](../config-assert.lang) receives no tables,
  history identifiers or case identifiers.

## What the proofs establish

The [mapping laws](mapping-laws.rzk) check both input settings of each
accepted table. The [endpoint theorem](keys-only.rzk) shows that any
rule using just the names and assertion must withhold to be safe for
both migrations.

[Soundness](soundness.rzk) and [completeness](completeness.rzk)
characterize the returned assertion for any payload and any finite
batch of histories. It is released exactly when the batch is nonempty,
every history has a run and every run supports the same new setting.
The payload remains equal to the original. These theorems concern
the Rzk definitions, given the encoded evidence.

An [Errand check](../config-glue-laws.lang) separately constructs
[univalent paths](../config-glue.lang) for the two permutations.
It checks their four transport results and a `PathP` carrying any
payload. The scored predictions came from Rzk. Agreement across the
two languages is checked on these actions, with no formal equivalence
between the compilers or proof of the JSON reader.

**M3 passed the [decision rule](PROTOCOL.md#decision).** The same
agreement rule worked in both domains. The exact tie leaves an
accuracy advantage for paths unestablished. The [retrieval
comparison](../reuse/README.md) then used these mappings to choose
among competing source tickets.
