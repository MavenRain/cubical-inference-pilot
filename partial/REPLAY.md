# Replay the partial evidence study

Use the [pinned Errand compiler](../README.md#try-it-offline) at commit
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
Run from the root of a clean checkout. No Ollama service, network
or model weights are needed.

```text
langc run partial-verify.lang verify
```

A successful replay prints

```json
{"comparisons":15,"corruptionsRejected":12,"proofRuns":2}
```

## Reproduce the measurements

The [driver](../partial-verify.lang) compares regenerated output byte
for byte, stopping at the first mismatch. To inspect any stage run
`langc run` followed by the source and entry in the table. Each checker
entry runs separately. The first two rows verify the shared inputs
from the [previous study](../selection/README.md).

| Source | Entry | Artifact |
| --- | --- | --- |
| `select-catalog.lang` | `save` | [source spans](../selection/catalog.json) |
| `select-evidence.lang` | `bank` | [pair readings](../selection/bank.rzk) |
| `partial-facts.lang` | `enumerate` | [ordered pairs per input](alternatives.json) |
| `partial-reference.lang` | `reference` | [independent answers](expected.json) |
| `partial-freeze.lang` | `readings` | [reading names](readings.rzk) |
| `partial-freeze.lang` | `masks` | [membership of each pair](sets.rzk) |
| `partial-freeze.lang` | `plan` | [order queries](plan.rzk) |
| `partial-freeze.lang` | `nbe`, `classic` | [computed orders](orders.txt) |
| `partial-freeze.lang` | `save` | [materialized migrations](saved.rzk) |
| `partial-freeze.lang` | `certify` | [bindings](binding.rzk) |
| `partial-transfer.lang` | `plan` | [128 queries](queries.rzk) |
| `partial-transfer.lang` | `nbe`, `classic` | [128 answers](trace.txt) |
| `partial-score.lang` | `score` | [case results and totals](results.json) |

The [scorer](../partial-score.lang) compares the independently completed
assignments against each saved pair list. It checks all 64 distinct
input IDs and verifies that the new tag is absent from the issue even
without case distinctions. [Metrics](../partial-metrics.lang) count
the two fields separately. Citation `null` and column `"hold"` denote
withholding. See the [hand calculation](reference.md) for denominators.

## Run only the new assertion

The following commands work in a directory containing just the ten
named files in the same relative paths. They use the [frozen sets
and migrations](https://github.com/MavenRain/cubical-inference-pilot/commit/cedc6cc1900fec0c285a4b91ce7ff091f36cd295)
and the new assertion. The issue, source readings, facts interpreter
and comparison key are absent.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk partial/saved.rzk partial/sets.rzk partial/agreement.rzk partial/transport.rzk partial/assertion.rzk partial/queries.rzk
rzk typecheck --checker classic migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk partial/saved.rzk partial/sets.rzk partial/agreement.rzk partial/transport.rzk partial/assertion.rzk partial/queries.rzk
```

Each run computes 64 answers requiring a unique pair and then 64
checking agreement. Look for `ask agreement set-200`. Its answer has
`leftSlot, retain CoBaLt` and `held Paste`. On `set-010` the column
is withheld and the answer includes `ready Paste paste1`.

## Check the proofs and the failure cases

The full replay additionally checks the [role laws](roles-laws.rzk),
[bindings](binding.rzk), [agreement laws](agreement-laws.rzk),
[transport laws](transport-laws.rzk) and [new assertion](assertion-laws.rzk)
together under both modes.

Each mode must reject all six false claims. They [drop a possible
pair](lost-pair.rzk.fail), [guess a citation](guessed-citation.rzk.fail),
[guess a column](guessed-column.rzk.fail), [cite from an empty
set](empty-vote.rzk.fail), [ignore a retained failure](skipped-failure.rzk.fail)
or [change the tag](wrong-tag.rzk.fail). The driver requires exit code 1,
a type error at the named file and definition, and the expected conflicting
terms. A checker panic fails the replay.
