# Replay the sender check

Run from a clean repository root. Put the [pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`, with `sqlite3` supporting JSON, math functions and ordered aggregates. No model service is needed to check the saved study.

## Complete comparison

```text
shasum -a 256 -c sender/inputs.sha256
langc run sender-verify.lang replayAll
```

Expect 311 successful input checks and `{"verified":48}`. The [manifest](inputs.sha256) binds the implementation, writing, model exchanges, raw vectors, reference sentences, circuit, SQL and historical inputs. The [replay](../sender-verify.lang) rebuilds these records and compares their bytes with the archive.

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

Start with [HA02](ha-questions.json). Bina will send the violin. In the partner report Lars has already set out and will deliver it. HA01 through HA04 share that partner and reuse its [reply](ha-copy-pool.json). Each eligible side appears in the [plan](plan.json). The `request` field identifies the first use of the original text within that panel. Two different originals still have separate requests if masking produces identical strings.

Use that ID in the [votes](votes.json). Each row contains all eight signed scores. Both methods use the same row. The eighth column is labeled `future` and maps to the planned event. Each `winner` gives the event. The `reference` field distinguishes the two planned documents. Both fields are null on a tie.

- `eight` lists promotions after the intention check. `vetoEight` lists proposals that check stopped.
- `matches` lists eligible occurrences whose proposed sender and verb match. Each match has a `commitment` in the plan. A match alone cannot change a status.
- `removed` contains matches that would otherwise have been promoted. `guarded` contains the remaining promotions.

```text
langc run sender-verify.lang evidenceOnly
langc run sender-study.lang certificates ha
langc run sender-study.lang score ha
```

The first command checks the five shared records. Compare the next outputs with the [archived proof sources](ha-proofs.json) and [graded cases](ha-results.json). A certificate checks the field movement for a proposed reading. The [key](ha-answers.json) tests the meaning.

In the [paired changes](transfers.json), `beforeOnly` means the first method alone, `afterOnly` the second. The [coverage records](coverage.json) contain every side, including skips and refusals. The [wording groups](breakdown.json) distinguish completion on that side from approval of the pair. A side can occur in several groups. The assigned forms come from the design. The eligible match split comes from the proposed roles and the sentence. A missing match can also mean the side was ineligible. The [predeclared decision](PROTOCOL.md#decision) uses 48 future dispatches exactly once each.

## Check the laws

```text
langc check --json sender-author.lang
langc check --json sender-bank.lang
langc check --json sender-breakdown.lang
langc check --json sender-capture.lang
langc check --json sender-compare.lang
langc check --json sender-cosine.lang
langc check --json sender-coverage.lang
langc check --json sender-data.lang
langc check --json sender-decision.lang
langc check --json sender-files.lang
langc check --json sender-groups.lang
langc check --json sender-history.lang
langc check --json sender-matched.lang
langc check --json sender-plan.lang
langc check --json sender-rule.lang
langc check --json sender-study.lang
langc check --json sender-update.lang
langc check --json sender-verify.lang
langc check --json sender-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run sender-capture.lang capture ha
```

Save the exact output as `sender/ha-copy-pool.json` in that checkout. Repeat once each for `hb`, `hc`, `hd`, `ia`, `ib`, `ic`, `id` and `regression` in order, using matching filenames. The [capture code](../sender-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel. It reserves each panel with an exclusive directory under `sender/.attempt-ha`. Success creates an `ok` directory for the next panel. A duplicate, a missing predecessor or a failed reservation stops before any request.

Keep skipped reports. Log interruptions. If a panel starts and fails or its output is lost, invalidate the entire run. Do not remove reservations, retry the panel, combine partial runs or reuse its answers in a new run. Deferring before the collector starts consumes no reservation.

Save each subsequent command's standard output before starting the next. All output files in this table belong under `sender/`.

| Command | File |
| --- | --- |
| `langc run sender-plan.lang prepare` | `plan.json` |
| `langc run sender-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan is nonempty, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @sender/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `sender/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run sender-cosine.lang seal` | `binding.json` |
| `langc run sender-cosine.lang cosines` | `cosines.json` |
| `langc run sender-votes.lang decide` | `votes.json` |
| `langc run sender-study.lang certificates ha` for each panel | `ha-proofs.json` and peers |
| `langc run sender-study.lang score ha` for each panel | `ha-results.json` and peers |
| `langc run sender-compare.lang summarize` | `transfers.json` |
| `langc run sender-coverage.lang measure` | `coverage.json` |
| `langc run sender-breakdown.lang report` | `breakdown.json` |
| `langc run sender-decision.lang report` | `summary.json` |

Run `langc run sender-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
