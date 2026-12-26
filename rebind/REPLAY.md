# Replay the sender and courier comparison

Use a clean checkout with [the pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`. SQLite must support JSON, math functions and ordered aggregates. The recorded study replays offline.

```text
shasum -a 256 -c rebind/inputs.sha256
langc run rebind-verify.lang replayAll
```

Check that every manifest entry passes and that the second command prints `{"verified":53}`. The [manifest](inputs.sha256) pins the code, historical inputs, individual reports, exchanges, reference documents, vector response and scoring inputs. The [replay driver](../rebind-verify.lang) compares each regenerated output byte for byte.

| Records | What the check covers |
| ---: | --- |
| 21 | Assignment, matched wording, 16 question and answer files, label reconstruction, reuse and eight reference documents |
| 10 | Initial readings, role schedule and votes, vector plan and request, binding, cosines, guarded decisions, evidence schedule and votes |
| 9 | Symbolic agreement and Errand and Rzk proofs for every issued transfer |
| 9 | Proofs again before comparison with the answer keys |
| 4 | Transfers, report observations, coverage and the frozen decision |

## Trace one pair

Start with the [first four questions](na-questions.json). The partner saying Kara sent the metronome through Ivan recurs four times. Its [copy reply](na-copy-pool.json) is reused.

1. Look up `NA01/source` and `NA01/target` in the [initial readings](initial.json). These incorporate the shared dispatch check. The [role schedule](role-requests.json) gives first occurrences. Each entry in [role replies](role-replies.json) records the original text and the two candidates in mention order. A repeated report uses the same reply.
2. The [role decisions](role-votes.json) list every occurrence, including skips. Only `reverse` changes a roster. Changes are applied before [masking](plan.json). Changed planned readings get an additional row prefixed by `swap/`. Completed receipts can change roles without becoming vector queries.
3. Each plan row points to the first use of that original with its assigned roles in its own panel. Look up that request in [guarded.json](guarded.json) to see the scores and vetoes. The [evidence schedule](requests.json) includes only proposed completions. An unchanged report and roster share one [Named reply](named.json). A different roster gets its own question if promoted.
4. In [named-votes.json](named-votes.json), `quoted` is the existing field name for accepted promotions. The [update](../rebind-update.lang) looks up the original ID for Named and the additional ID for each reversed assignment in Rebound. The [driver](../rebind-study.lang) computes both circuit actions and checks both sets of proofs before grading.
5. Compare the [proofs](na-proofs.json) and [readings](na-results.json) against [the key](na-answers.json). The [transfer report](transfers.json) lists cases won and lost. The [observations](observations.json) and [coverage report](coverage.json) include refusals. The [decision](summary.json) requires improvements in each fresh sample and checks losses, new errors and controls.

```text
langc run rebind-verify.lang inputsOnly
langc run rebind-verify.lang rolesOnly
langc run rebind-verify.lang changedOnly
langc run rebind-verify.lang guardedOnly
langc run rebind-verify.lang evidenceOnly
langc run rebind-study.lang certificates na
langc run rebind-study.lang score na
```

The first five commands check 21, 2, 3, 9 and 10 records respectively. Both panel commands rebuild all ten evidence records. The aggregate decision alone cannot verify the model archives.

## Check the laws

```text
langc check --json rebind-audit.lang
langc check --json rebind-author.lang
langc check --json rebind-bank.lang
langc check --json rebind-capture.lang
langc check --json rebind-collect.lang
langc check --json rebind-compare.lang
langc check --json rebind-cosine.lang
langc check --json rebind-coverage.lang
langc check --json rebind-data.lang
langc check --json rebind-decision.lang
langc check --json rebind-files.lang
langc check --json rebind-history.lang
langc check --json rebind-initial.lang
langc check --json rebind-input.lang
langc check --json rebind-matched.lang
langc check --json rebind-plan.lang
langc check --json rebind-prompt.lang
langc check --json rebind-review.lang
langc check --json rebind-roles.lang
langc check --json rebind-rule.lang
langc check --json rebind-study.lang
langc check --json rebind-update.lang
langc check --json rebind-verify.lang
langc check --json rebind-views.lang
langc check --json rebind-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run rebind-capture.lang capture na
```

Save the exact output as `rebind/na-copy-pool.json` in that checkout. Repeat once each for `nb`, `nc`, `nd`, `oa`, `ob`, `oc`, `od` and `regression` in order, using matching filenames. The [capture code](../rebind-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel. It reserves each panel with an exclusive directory under `rebind/.attempt-na`. Success creates an `ok` directory for the next panel. A duplicate, a missing predecessor or a failed reservation stops before any request.

Keep skipped reports. Log interruptions. If a panel starts and fails or its output is lost, invalidate the entire run. Do not remove reservations, retry the panel, combine partial runs or reuse its answers in a new run. Deferring before the collector starts consumes no reservation.

Recheck the service before the role batch. Save each subsequent command's standard output before starting the next. All output files in this table belong under `rebind/`.

| Command | File |
| --- | --- |
| `langc run rebind-initial.lang prepare` | `initial.json` |
| `langc run rebind-roles.lang prepare` | `role-requests.json` |
| `langc run rebind-collect.lang collectRoles` | `role-replies.json` |
| `langc run rebind-roles.lang decide` | `role-votes.json` |
| `langc run rebind-plan.lang prepare` | `plan.json` |
| `langc run rebind-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan has eligible queries, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @rebind/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `rebind/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run rebind-cosine.lang seal` | `binding.json` |
| `langc run rebind-cosine.lang cosines` | `cosines.json` |
| `langc run rebind-votes.lang decide` | `guarded.json` |
| `langc run rebind-review.lang prepare` | `requests.json` |

Wait for the embedding worker to exit and check the service again. [The collector](../rebind-collect.lang) rebuilds the first two outputs before the role check and the first nine evidence records before Named. It requires the completed copy reservations and then a successful role reservation. Empty queues make no calls. An interrupted collection invalidates the run.

| Command | File |
| --- | --- |
| `langc run rebind-collect.lang collectNamed` | `named.json` |
| `langc run rebind-review.lang verify` | `named-votes.json` |
| `langc run rebind-study.lang certificates na` for each panel | `na-proofs.json` and peers |
| `langc run rebind-study.lang score na` for each panel | `na-results.json` and peers |
| `langc run rebind-compare.lang summarize` | `transfers.json` |
| `langc run rebind-audit.lang report` | `observations.json` |
| `langc run rebind-coverage.lang measure` | `coverage.json` |
| `langc run rebind-decision.lang report` | `summary.json` |

Run `langc run rebind-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
