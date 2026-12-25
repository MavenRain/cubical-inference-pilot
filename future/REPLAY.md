# Replay the future shipment study

Run from a clean repository root. Put the [pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`, with `sqlite3` supporting JSON, math functions and ordered aggregates. No model service is needed to check the saved study.

## Complete comparison

```text
shasum -a 256 -c future/inputs.sha256
langc run future-verify.lang replayAll
```

Expect 282 successful input checks and `{"verified":48}`. The [manifest](inputs.sha256) binds the implementation, writing, model exchanges, raw vectors, reference sentences, circuit, SQL and historical inputs. The [replay](../future-verify.lang) rebuilds these records and compares their bytes with the archive.

| Stage | Records | Check |
| --- | ---: | --- |
| Assignments and matched reports | 2 | Reconstruct the designs |
| Questions and answers | 16 | Join all tickets and derive the eight fresh panels |
| Validation, historical reuse and anchors | 3 | Check facts, repetitions and the eight document strings |
| Shared evidence | 5 | Recompute the plan, request, vector binding, scores and decisions |
| Proofs | 9 | Check the symbolic result and both sources for every issued action |
| Grading | 9 | Check the actions again before reading the labels |
| Reports | 4 | Compare transfers, status, wording groups and the adoption decision |

The ninth panel holds the [five controls](../clauses/regression-questions.json). The [summary](summary.json) reads aggregate records. Run the full replay to verify the evidence behind it.

## Trace a comparison

Start with [FA04](fa-questions.json), which says “Keira will send the lantern to Elsa through Jon.” Find its original text in the [copy pool](fa-copy-pool.json). FA01 through FA04 share the same partner and reuse its reply. Eligible sides appear in the [plan](plan.json). The `request` field identifies the first use of the original text in this panel. Two different originals still have separate requests if masking produces identical strings.

Use that ID in the [votes](votes.json). Each row contains all eight signed scores. Both methods use the same first seven. The eighth column is labeled `future` and maps to the planned event. Each `winner` gives the event. The `reference` field identifies the winning document, distinguishing `future` from `planned`. Both fields are null on a tie. The `seven` and `eight` lists at the top of the file give promotions after the common intention check. The `removed` list gives promotions prevented by the new document. The `vetoSeven` and `vetoEight` lists give promotions stopped by the intention check in each condition.

```text
langc run future-verify.lang evidenceOnly
langc run future-study.lang certificates fa
langc run future-study.lang score fa
```

The first command checks the five shared records. Compare the next outputs with the [archived proof sources](fa-proofs.json) and [graded cases](fa-results.json). A certificate checks the field movement for a proposed reading. The [key](fa-answers.json) tests the meaning.

In the [paired changes](transfers.json), `beforeOnly` means the first method alone, `afterOnly` the second. The [coverage records](coverage.json) contain every side, including skips and refusals. The [wording groups](breakdown.json) distinguish completion on that side from approval of the pair. A side can occur in several groups. The [predeclared decision](PROTOCOL.md#decision) uses 24 future dispatches exactly once each.

## Check the laws

```text
langc check --json future-author.lang
langc check --json future-bank.lang
langc check --json future-breakdown.lang
langc check --json future-capture.lang
langc check --json future-compare.lang
langc check --json future-cosine.lang
langc check --json future-coverage.lang
langc check --json future-data.lang
langc check --json future-decision.lang
langc check --json future-files.lang
langc check --json future-groups.lang
langc check --json future-history.lang
langc check --json future-matched.lang
langc check --json future-plan.lang
langc check --json future-prompt.lang
langc check --json future-rule.lang
langc check --json future-study.lang
langc check --json future-update.lang
langc check --json future-verify.lang
langc check --json future-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run future-capture.lang capture fa
```

Save the exact output as `future/fa-copy-pool.json` in that checkout. Repeat once each for `fb`, `fc`, `fd`, `ga`, `gb`, `gc`, `gd` and `regression` in order, using matching filenames. The [capture code](../future-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel. It reserves each panel with an exclusive directory under `future/.attempt-fa`. Success creates an `ok` directory for the next panel. A duplicate, a missing predecessor or a failed reservation stops before any request.

Keep skipped reports. Log interruptions. If a panel starts and fails or its output is lost, invalidate the entire run. Do not remove reservations, retry the panel, combine partial runs or reuse its answers in a new run. Deferring before the collector starts consumes no reservation.

Save each subsequent command's standard output before starting the next. All output files in this table belong under `future/`.

| Command | File |
| --- | --- |
| `langc run future-plan.lang prepare` | `plan.json` |
| `langc run future-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan is nonempty, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @future/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `future/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run future-cosine.lang seal` | `binding.json` |
| `langc run future-cosine.lang cosines` | `cosines.json` |
| `langc run future-votes.lang decide` | `votes.json` |
| `langc run future-study.lang certificates fa` for each panel | `fa-proofs.json` and peers |
| `langc run future-study.lang score fa` for each panel | `fa-results.json` and peers |
| `langc run future-compare.lang summarize` | `transfers.json` |
| `langc run future-coverage.lang measure` | `coverage.json` |
| `langc run future-breakdown.lang report` | `breakdown.json` |
| `langc run future-decision.lang report` | `summary.json` |

Run `langc run future-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
