# Replay the intention study

Run the commands from a clean repository root. Put [the pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`, with `sqlite3` supporting JSON, math functions and ordered aggregates. The archived study runs offline. No model service is needed.

## Check the complete comparison

```text
shasum -a 256 -c intent/inputs.sha256
langc run intent-verify.lang replayAll
```

Expect 248 successful hash checks and `{"verified":41}`. The [manifest](inputs.sha256) binds the implementation, design, wording, keys, shared references, prompts and replies, vector response, fixed circuit, SQL and historical inputs. The [replay](../intent-verify.lang) requires byte equality for every generated record, including the actual sources of issued proofs.

| Stage | Outputs | Check |
| --- | ---: | --- |
| Independent assignments and controlled reports | 2 | Rebuild both frozen designs |
| Questions and keys | 14 | Rejoin the 72 sentences and construct all seven fresh panels |
| Validation and reuse | 2 | Compare all 84 pairs with their facts and check overlap with earlier studies |
| Shared evidence | 5 | Regenerate the plan, vector request, binding, scores and votes |
| Certificates | 8 | Require symbolic agreement and both proofs for every issued action in every condition |
| Grading | 8 | Recompute and check proofs before opening the answers |
| Comparison and coverage | 2 | Reconcile the three sets of changes and account for all 178 report occurrences |

The five [historical controls](../clauses/regression-questions.json) form the eighth panel. The [validation record](validation.json) retains departures separately from dispatches even though both map to the same completed status. The checked proofs are conditional on the proposed readings. The synthetic event assignments supply the independent semantic check.

## Trace a decision

Start with an ID such as `DA03`. In [the matched groups](matched.json), find its variable report. Compare its [question](da-questions.json) with [the raw copy exchange](da-copy-pool.json). Match by original text. The same fixed partner occurs four times and has one reply.

In [the plan](plan.json) look for the side ID, such as `DA03/source`. An absent ID means the baseline was ineligible. The `request` field names the first eligible occurrence of this original sentence in this panel. Use that ID to locate the winner in [the votes](votes.json). Different original texts keep distinct requests even if their masked texts coincide. The `embedding`, `guarded`, `blocked` and `matchedWithoutPromotion` arrays refer to all side occurrences.

```text
langc run intent-verify.lang evidenceOnly
langc run intent-study.lang certificates da
langc run intent-study.lang score da
langc run intent-compare.lang summarize
langc run intent-coverage.lang measure
```

The first command checks five records. The next two read the same [pool](da-copy-pool.json) and check all three methods. Compare against [the proof sources](da-proofs.json) and [the scored cases](da-results.json). The [summary](summary.json) compares paired outcomes by ID. In each comparison, `beforeOnly` refers to the first method and `afterOnly` to the second. The [coverage report](coverage.json) lists every side and counts errors on admitted reports, including those on refused pairs. Its `variableReports` counts only the side that changes in each matched group. Use the complete replay to verify the saved sources and all dependencies.

## Check the laws

```text
langc check --json intent-author.lang
langc check --json intent-bank.lang
langc check --json intent-capture.lang
langc check --json intent-cases.lang
langc check --json intent-compare.lang
langc check --json intent-cosine.lang
langc check --json intent-coverage.lang
langc check --json intent-design.lang
langc check --json intent-files.lang
langc check --json intent-matched.lang
langc check --json intent-plan.lang
langc check --json intent-prepare.lang
langc check --json intent-rule-laws.lang
langc check --json intent-rule.lang
langc check --json intent-study.lang
langc check --json intent-update.lang
langc check --json intent-verify.lang
langc check --json intent-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run intent-capture.lang capture da
```

Save the exact output as `intent/da-copy-pool.json` in that checkout. Repeat once each for `db`, `dc`, `dd`, `ea`, `eb`, `ec` and `regression` in order, using matching filenames. Keep skipped reports and record any interruptions. The [capture code](../intent-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel.

Save each subsequent command's standard output before starting the next. All output files in this table belong under `intent/`.

| Command | File |
| --- | --- |
| `langc run intent-plan.lang prepare` | `plan.json` |
| `langc run intent-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan is nonempty, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @intent/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `intent/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run intent-cosine.lang seal` | `binding.json` |
| `langc run intent-cosine.lang cosines` | `cosines.json` |
| `langc run intent-votes.lang decide` | `votes.json` |
| `langc run intent-study.lang certificates da` for each panel | `da-proofs.json` and peers |
| `langc run intent-study.lang score da` for each panel | `da-results.json` and peers |
| `langc run intent-compare.lang summarize` | `summary.json` |
| `langc run intent-coverage.lang measure` | `coverage.json` |

Run `langc run intent-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
