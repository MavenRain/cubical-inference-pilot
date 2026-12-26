# Replay the named action comparison

Run from a clean repository root. Put the [pinned Errand compiler and Rzk](../README.md#try-it-offline) on `PATH`, with `sqlite3` supporting JSON, math functions and ordered aggregates. No model service is needed to check the saved study.

## Complete comparison

```text
shasum -a 256 -c named/inputs.sha256
langc run named-verify.lang replayAll
```

Expect 379 successful input checks and `{"verified":53}`. The [manifest](inputs.sha256) binds the implementation, writing, model exchanges, raw vectors, reference sentences, circuit, SQL and historical inputs. The [replay](../named-verify.lang) rebuilds these records and compares their bytes with the archive.

| Stage | Records | Check |
| --- | ---: | --- |
| Assignments and matched reports | 2 | Reconstruct the designs |
| Questions and answers | 16 | Join all tickets and derive the eight fresh panels |
| Validation, historical reuse and anchors | 3 | Check facts, repetitions and the eight document strings |
| Shared plan and evidence | 8 | Rebuild the embedding request, binding, scores, Guarded promotions, queue and two independent decisions |
| Proofs | 9 | Check the symbolic result and both sources for every issued action |
| Grading | 9 | Check the actions again before reading the labels |
| Reports | 6 | Compare transfers, status and wording groups, audit each set of claims and apply the decision rule |

The ninth panel holds the [five controls](../clauses/regression-questions.json). The [summary](summary.json) reads aggregate records. Run the full replay to verify the evidence behind it.

## Trace a comparison

Open the [first panel](la-questions.json). LA01 through LA04 vary Sally's dispatch of the sundial. The report about Alan leaving with delivery to Victor still ahead occurs four times. The [copy archive](la-copy-pool.json) stores one response per distinct admitted sentence.

1. For each eligible report, [plan.json](plan.json) carries the original sentence and bound roles in `subjects`. Its `embedding.rows` are in that same order. Each `request` identifies the first use of that original within its panel. Different sentences can mask alike and still have separate requests.
2. The [Guarded record](guarded.json) uses the [sender scorer](../sender-votes.lang). Look up the request ID in `rows` for all eight signed cosines. The `guarded` array lists report occurrences the scorer would promote after both vetoes. The selector and its document strings are unchanged.
3. [requests.json](requests.json) gives every promotion ID and the distinct reports to check. Compare [Quoted](quoted.json) and [Named](named.json) at the same index. Each arm must match the ordered requests rebuilt from its own prompt.
4. [Quoted votes](quoted-votes.json) and [Named votes](named-votes.json) use the same ledger format. Inside either file, `quoted` lists the promotions retained by that file's evidence check. See [the adapter](../named-review.lang). It verifies each request and then indexes reply text by the original report and proposed roles for the shared checker. Both raw archives are preserved.
5. Compare [proof sources](la-proofs.json), [grades](la-results.json), [per-side readings](coverage.json) and the independent [Quoted](quoted-audit.json) and [Named](named-audit.json) audits. The latter compare event and actor claims with reference facts. They cannot change the decisions.

```text
langc run named-verify.lang guardedOnly
langc run named-verify.lang quotedOnly
langc run named-verify.lang evidenceOnly
langc run named-study.lang certificates la
langc run named-study.lang score la
```

The preflight commands check six, seven and eight records respectively. Before a panel can be proved or scored, the study rebuilds all eight. Scores also require the proofs to pass again.

## Check the laws

```text
langc check --json named-audit.lang
langc check --json named-author.lang
langc check --json named-bank.lang
langc check --json named-breakdown.lang
langc check --json named-capture.lang
langc check --json named-collect.lang
langc check --json named-compare.lang
langc check --json named-cosine.lang
langc check --json named-coverage.lang
langc check --json named-data.lang
langc check --json named-decision.lang
langc check --json named-files.lang
langc check --json named-groups.lang
langc check --json named-history.lang
langc check --json named-matched.lang
langc check --json named-plan.lang
langc check --json named-prompt.lang
langc check --json named-review.lang
langc check --json named-study.lang
langc check --json named-update.lang
langc check --json named-verify.lang
langc check --json named-votes.lang
langc run neural-check-laws.lang selfTest
```

This compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command tests a correct transfer and altered proofs. The fixed circuit has its own [finite-domain check](../neural/REPLAY.md#exhaust-the-finite-domain).

## Collect a separate run

Use a separate checkout. Follow the [frozen protocol](PROTOCOL.md#collection-order), including both model digests. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each live batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service.

```text
langc run named-capture.lang capture la
```

Save the exact output as `named/la-copy-pool.json` in that checkout. Repeat once each for `lb`, `lc`, `ld`, `ma`, `mb`, `mc`, `md` and `regression` in order, using matching filenames. The [capture code](../named-capture.lang) reads the frame and questions only. It keeps each distinct admitted sentence once within a panel. It reserves each panel with an exclusive directory under `named/.attempt-la`. Success creates an `ok` directory for the next panel. A duplicate, a missing predecessor or a failed reservation stops before any request.

Keep skipped reports. Log interruptions. If a panel starts and fails or its output is lost, invalidate the entire run. Do not remove reservations, retry the panel, combine partial runs or reuse its answers in a new run. Deferring before the collector starts consumes no reservation.

Save each subsequent command's standard output before starting the next. All output files in this table belong under `named/`.

| Command | File |
| --- | --- |
| `langc run named-plan.lang prepare` | `plan.json` |
| `langc run named-votes.lang prepare` | `request.json` |

After Qwen releases the worker, check the service again. If the plan has eligible queries, collect one vector batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @named/request.json http://127.0.0.1:11434/api/embed
```

Preserve the response bytes in `named/nomic.json`. For zero queries skip the call and use JSON `null`. Continue in order.

| Command | File |
| --- | --- |
| `langc run named-cosine.lang seal` | `binding.json` |
| `langc run named-cosine.lang cosines` | `cosines.json` |
| `langc run named-votes.lang decide` | `guarded.json` |
| `langc run named-review.lang prepare` | `requests.json` |

Wait for the embedding worker to exit and check the shared service again. The [collector](../named-collect.lang) verifies six records and the ordered copy reservations before Quoted. Before Named, check the service again. Named verifies those same six records plus the Quoted decisions and requires a successful Quoted reservation. Both prompt lists derive from exactly the same Guarded schedule. An empty schedule makes no calls. An interrupted or lost collection invalidates the run.

| Command | File |
| --- | --- |
| `langc run named-collect.lang collectQuoted` | `quoted.json` |
| `langc run named-review.lang decideQuoted` | `quoted-votes.json` |
| `langc run named-collect.lang collectNamed` | `named.json` |
| `langc run named-review.lang decideNamed` | `named-votes.json` |
| `langc run named-study.lang certificates la` for each panel | `la-proofs.json` and peers |
| `langc run named-study.lang score la` for each panel | `la-results.json` and peers |
| `langc run named-compare.lang summarize` | `transfers.json` |
| `langc run named-coverage.lang measure` | `coverage.json` |
| `langc run named-breakdown.lang report` | `breakdown.json` |
| `langc run named-audit.lang auditQuoted` | `quoted-audit.json` |
| `langc run named-audit.lang auditNamed` | `named-audit.json` |
| `langc run named-decision.lang report` | `summary.json` |

Run `langc run named-verify.lang replayAll` on the new archive. Keep its input hashes separately. The published manifest pins the recorded run. Model outputs can differ even with a fixed seed.
