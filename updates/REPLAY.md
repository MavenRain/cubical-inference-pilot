# Replay the later evidence study

Use the [pinned Errand compiler](../README.md#try-it-offline) at commit
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
Run from the root of a clean checkout. The replay needs no network,
Ollama service, model weights, issue text, prompts or replies.

```text
langc run update-verify.lang verify
```

Expected output

```json
{"comparisons":10,"corruptionsRejected":16,"proofRuns":2}
```

## What was frozen

1. [6a2b270](https://github.com/MavenRain/cubical-inference-pilot/commit/6a2b2702b96f653126d8502981e8f5841131ce72) records the [protocol](PROTOCOL.md), [answer key](key.json)
   and [initial states](frozen.rzk) before either update. The two
   automatic readings are references to the [earlier plans](../stated/plans.rzk).
   The control receives a disputed paste or no known roles.
2. [c125ba2](https://github.com/MavenRain/cubical-inference-pilot/commit/c125ba2e664e6bda221cf9d773a762fa776d31f3) saves both [events](events.rzk), the [transition](change.rzk)
   and all 18 [resulting histories](states.rzk) with [equalities](binding.rzk)
   linking them to the inputs. Each correction acts on the result of
   the ordinary label.
3. We then chose `MapleX7` and introduced the [assertion](assertion.rzk).
   The [scorer](../update-score.lang) checks its absence from the
   relevant frozen inputs even ignoring case. The [decoder](../update-transfer.lang)
   accepts a delivered assertion only with the exact spelling.

Git history establishes the freeze order. The [driver](../update-verify.lang)
recomputes each artifact and checks it byte for byte. To inspect
individual outputs run `langc run` with one source and entry below.

| Source | Entry | Artifact |
| --- | --- | --- |
| `stated-source.lang` | `save` | [six migrations](../stated/saved.rzk) from the [order trace](../stated/orders.txt) |
| `update-freeze.lang` | `plan` | [state queries](steps.rzk) |
| `update-freeze.lang` | `nbe`, `classic` | [state trace](steps.txt) |
| `update-freeze.lang` | `save` | [histories](states.rzk) |
| `update-freeze.lang` | `certify` | [bindings](binding.rzk) |
| `update-transfer.lang` | `plan` | [field queries](queries.rzk) |
| `update-transfer.lang` | `nbe`, `classic` | [field trace](trace.txt) |
| `update-score.lang` | `score` | [step results and totals](results.json) |

The [reference check](../update-reference.lang) enumerates role
assignments independently of the Rzk masks and checks the complete
precommitted key. The [grader](../update-grade.lang) joins states and
field answers by source, history and stage. It checks the status and
dispute target separately from the active pairs and both answers.
Lost and extra pairs count once per checkpoint where they occur.

## Two isolated computations

The first command updates the histories without migrations or the future
payload. The second transports that payload using the frozen histories
and migrations without the update code. Neither command needs a key.
Each can run in a directory containing only its twelve named files.
Run each again with `--checker classic` to compare normal forms.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk stated/plan.rzk updates/history.rzk partial/roles.rzk stated/plans.rzk updates/frozen.rzk updates/change.rzk updates/events.rzk updates/steps.rzk
rzk typecheck --checker nbe migrations/view.rzk migrations/chart.rzk migrations/lift.rzk partial/family.rzk stated/plan.rzk updates/history.rzk updates/states.rzk stated/saved.rzk partial/agreement.rzk partial/transport.rzk updates/assertion.rzk updates/queries.rzk
```

The full verifier also checks the earlier [claims and plans](../stated/binding.rzk)
and the new [transition](change-laws.rzk) and [transfer](assertion-laws.rzk)
proofs in both modes. Eight false equalities must fail for their own
specific reasons in each mode. They try to [erase a dispute](erase-dispute.rzk.fail),
[cite prematurely](premature-citation.rzk.fail), [correct a different paste](wrong-correction.rzk.fail),
[drop a route](discarded-option.rzk.fail), [ignore a correction](stale-dispute.rzk.fail),
[restore an excluded route](restored-option.rzk.fail), [use the wrong column](wrong-column.rzk.fail)
or [change the tag](wrong-literal.rzk.fail).

For a consistency check in a disposable copy, change only
`saved-control-F-label` in `updates/states.rzk` to `declinedRuns`.
Both field traces stay identical. The driver rejects `updates/states.rzk`
and both checkers reject `bound-control-F-label` in `updates/binding.rzk`.
