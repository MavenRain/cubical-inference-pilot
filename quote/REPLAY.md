# Replay the completion evidence study

Run from a clean repository root. Put the [pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`, with `sqlite3` supporting JSON, math functions and ordered aggregates. No model service is needed to check the saved study.

## Complete comparison

```text
shasum -a 256 -c quote/inputs.sha256
langc run quote-verify.lang replayAll
```

Expect 346 successful input checks and `{"verified":51}`. The [manifest](inputs.sha256) binds the implementation, writing, model exchanges, raw vectors, reference sentences, circuit, SQL and historical inputs. The [replay](../quote-verify.lang) rebuilds these records and compares their bytes with the archive.

| Stage | Records | Check |
| --- | ---: | --- |
| Assignments and matched reports | 2 | Reconstruct the designs |
| Questions and answers | 16 | Join all tickets and derive the eight fresh panels |
| Validation, historical reuse and anchors | 3 | Check facts, repetitions and the eight document strings |
| Shared evidence | 7 | Recompute the plan, vector request, binding, scores, Guarded decisions, quote schedule and revised decisions |
| Proofs | 9 | Check the symbolic result and both sources for every issued action |
| Grading | 9 | Check the actions again before reading the labels |
| Reports | 5 | Compare transfers, status, wording groups, claims and the adoption decision |

The ninth panel holds the [five controls](../clauses/regression-questions.json). The [summary](summary.json) reads aggregate records. Run the full replay to verify the evidence behind it.

## Trace a comparison

Open the [first panel](ja-questions.json). JA01 through JA04 vary Evan's dispatch of the kite. The partner report has Inez already on the road with delivery to Ruth still ahead. It appears four times and uses one [initial reply](ja-copy-pool.json).

1. For each eligible report, [plan.json](plan.json) carries the original sentence and bound roles in `subjects`. Its `embedding.rows` are in that same order. Each `request` identifies the first use of that original within its panel. Different sentences can mask alike and still have separate requests.
2. The [Guarded record](guarded.json) uses the [sender scorer](../sender-votes.lang). Look up the request ID in `rows` for all eight signed cosines. The `guarded` array lists report occurrences the scorer would promote after both vetoes. The selector and its document strings are unchanged.
3. [requests.json](requests.json) lists all proposed promotions and one request per distinct promoted sentence. Repeated originals must agree on roles and decision. [quotes.json](quotes.json) binds the ordered prompts to raw answers. It includes system instructions, output schema and model settings. No labels are sent.
4. Each [review](votes.json) names its request. The two count tables distinguish additional calls from all occurrences. `quoted` and `removed` partition `guarded` in order. Each accepted quotation includes its character offsets. [audit.json](audit.json) pairs all reviewed occurrences with independent labels, actor and event checks, and the original context. A claim can be grounded and still be wrong. A null `claimCorrect` means there was no event and actor to compare.
5. Compare [proof sources](ja-proofs.json), [graded cases](ja-results.json) and [paired changes](transfers.json). In a contrast, `beforeOnly` refers to the first method alone and `afterOnly` to the second. [Coverage](coverage.json) tracks refusals and skips as well as approvals. [Wording groups](breakdown.json) distinguish each side's reading from its pair's outcome.

```text
langc run quote-verify.lang guardedOnly
langc run quote-verify.lang evidenceOnly
langc run quote-study.lang certificates ja
langc run quote-study.lang score ja
```

The first two commands check six and seven records respectively. Grading checks the seven shared records and every issued action before consulting the panel's labels. The audit of claim meanings is separate from the [decision criteria](PROTOCOL.md#decision).

## Check the laws

```text
langc check --json quote-audit.lang
langc check --json quote-author.lang
langc check --json quote-bank.lang
langc check --json quote-breakdown.lang
langc check --json quote-capture.lang
langc check --json quote-collect.lang
langc check --json quote-compare.lang
langc check --json quote-cosine.lang
langc check --json quote-coverage.lang
langc check --json quote-data.lang
langc check --json quote-decision.lang
langc check --json quote-files.lang
langc check --json quote-groups.lang
langc check --json quote-history.lang
langc check --json quote-matched.lang
langc check --json quote-plan.lang
langc check --json quote-prompt.lang
langc check --json quote-review.lang
langc check --json quote-rule.lang
langc check --json quote-schedule.lang
langc check --json quote-study.lang
langc check --json quote-update.lang
langc check --json quote-verify.lang
langc check --json quote-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run quote-capture.lang capture ja
```

Save the exact output as `quote/ja-copy-pool.json` in that checkout. Repeat once each for `jb`, `jc`, `jd`, `ka`, `kb`, `kc`, `kd` and `regression` in order, using matching filenames. The [capture code](../quote-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel. It reserves each panel with an exclusive directory under `quote/.attempt-ja`. Success creates an `ok` directory for the next panel. A duplicate, a missing predecessor or a failed reservation stops before any request.

Keep skipped reports. Log interruptions. If a panel starts and fails or its output is lost, invalidate the entire run. Do not remove reservations, retry the panel, combine partial runs or reuse its answers in a new run. Deferring before the collector starts consumes no reservation.

Save each subsequent command's standard output before starting the next. All output files in this table belong under `quote/`.

| Command | File |
| --- | --- |
| `langc run quote-plan.lang prepare` | `plan.json` |
| `langc run quote-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan has eligible queries, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @quote/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `quote/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run quote-cosine.lang seal` | `binding.json` |
| `langc run quote-cosine.lang cosines` | `cosines.json` |
| `langc run quote-votes.lang decide` | `guarded.json` |
| `langc run quote-review.lang prepare` | `requests.json` |

Let the embedding worker release and check the shared service again. The [collector](../quote-collect.lang) verifies all six records, requires the ordered copy reservations and creates a single evidence reservation. It returns an empty exchange list without any model call when no report qualifies. For an interrupted or lost evidence collection, invalidate the run. Keep the raw output unchanged.

| Command | File |
| --- | --- |
| `langc run quote-collect.lang capture` | `quotes.json` |
| `langc run quote-review.lang decide` | `votes.json` |
| `langc run quote-study.lang certificates ja` for each panel | `ja-proofs.json` and peers |
| `langc run quote-study.lang score ja` for each panel | `ja-results.json` and peers |
| `langc run quote-compare.lang summarize` | `transfers.json` |
| `langc run quote-coverage.lang measure` | `coverage.json` |
| `langc run quote-breakdown.lang report` | `breakdown.json` |
| `langc run quote-audit.lang report` | `audit.json` |
| `langc run quote-decision.lang report` | `summary.json` |

Run `langc run quote-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
