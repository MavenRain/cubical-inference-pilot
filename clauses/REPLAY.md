# Replay the dispatch evidence experiment

Start in a clean checkout of the results commit with [the pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Run the following commands from the repository root. Only the final section calls a model.

## Verify the archive

```text
shasum -a 256 -c clauses/inputs.sha256
langc run clause-verify.lang replayAll
```

The [manifest](inputs.sha256) covers 177 inputs. These include the [protocol](PROTOCOL.md), source dependencies, questions, keys, model exchanges, circuit weights, prior questions and the previous study's original reply pools. Git fixes the whole tree. [Replay](../clause-verify.lang) should print `{"verified":17}`. It fails if a job fails, emits diagnostics on standard error or produces different bytes.

| Regenerated output | Files | What to check |
| --- | ---: | --- |
| [Design](design.json) | 1 | Distinct sentences, event and movement counts, historical rows |
| Proofs | 7 | Every changed side with evidence, and both proof sources for each issued action in each condition |
| Results | 7 | Extraction, labels and both grades after proof checking |
| [Retrospective](retrospective.json) | 1 | Status coverage on the 18 earlier misses, separately from scoring |
| [Comparison](summary.json) | 1 | One original reply per admitted side, paired results, regression requirements and decision |

## Inspect one panel

```text
langc run clause-design.lang audit
langc run clause-study.lang certificates clauses/aa-questions.json clauses/aa-copy-pool.json
langc run clause-study.lang score clauses/aa-questions.json clauses/aa-copy-pool.json clauses/aa-answers.json
langc run clause-prior.lang retrospective
langc run clause-compare.lang summarize
```

For each [question](aa-questions.json), locate the source and target in the [ordered exchanges](aa-copy-pool.json). The [proof file](aa-proofs.json) contains a `changes` row per ID. A null side means no change. For a changed side, slice its original sentence from `start` up to but excluding `end` for each of `verb`, `sender`, `courier` and `recipient`. See [all changed sentences](EVIDENCE.md).

In the [results](aa-results.json), compare `joint` and `checked`. The raw `operation` and role bindings must stay fixed. The two statuses determine whether a pair of matching triples can use that operation. The final `decision` includes the policy and the proof ID identifies a record in the corresponding proof array. The reference is `exact`. The `unchanged` column is a diagnostic baseline.

The comparison command validates the reconstructed score, evidence and proof IDs. Use the full replay to run both checkers and compare every byte of the proof sources. Proofs are conditional on the readings.

## Run the laws

```text
langc check --json clause-rule-laws.lang
langc check --json clause-input-laws.lang
langc check --json clause-run-laws.lang
langc check --json clause-metrics-laws.lang
langc check --json clause-design.lang
langc check --json clause-study.lang
langc check --json clause-compare.lang
langc check --json clause-prior.lang
langc check --json clause-verify.lang
langc run neural-check-laws.lang selfTest
```

Some entries include laws directly where the compiler's 64-source limit constrains imports. Guest definitions with outer `Path` types contribute to `counts.typed`. The last command tests a correct field transfer and deliberately changed movements and fields against both checkers. See the [finite circuit sweep](../neural/REPLAY.md#exhaust-the-finite-domain) for the unchanged network.

## Collect a separate run

Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for every `llama-server` worker before each batch. Defer if another model is loaded, any worker is stopping or ownership is unclear. Use the shared service and the [frozen order](PROTOCOL.md#reader-and-collection).

```text
langc run mention-session.lang capture copy clauses/aa-questions.json
```

This writes one pool to standard output. Both conditions must use that same pool. Keep new observations separate from the archived data. The [freeze commit](https://github.com/MavenRain/cubical-inference-pilot/commit/cb3ad81b77f42908f108c271827b29c7f60ab42e) pins the original task and settings. Model responses can vary even at temperature zero with the same seed.
