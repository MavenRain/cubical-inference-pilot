# Replay the one-request dispatch comparison

Use a clean checkout of the results commit with [the pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Start at the repository root. All checks through the law tests below work offline.

## Verify the archive

```text
shasum -a 256 -c dispatch/inputs.sha256
langc run dispatch-verify.lang replayAll
```

The [manifest](inputs.sha256) covers 165 files including both readers, their imported Errand sources, the [protocol](PROTOCOL.md), questions, keys, earlier questions, historical control keys and archived requests and replies. Some imports are shared with earlier studies. Git fixes the entire tree. [Replay](../dispatch-verify.lang) expects `{"verified":16}` after comparing all 16 regenerated outputs byte for byte. A failed command, a diagnostic on standard error or a changed output fails verification.

| Output | Files | Check |
| --- | ---: | --- |
| [Design](design.json) | 1 | Key validation, balance, exact non-overlap and historical control rows |
| Proofs | 7 | Both readers on T through Y and regression, without answer keys |
| Results | 7 | Both readers scored against the same key, after verification |
| [Summary](summary.json) | 1 | Fresh and regression decisions, changes by ID, status and role comparisons |

## Inspect one panel

```text
langc run dispatch-design.lang audit
langc run dispatch-study.lang certificates dispatch/t-questions.json dispatch/t-copy-pool.json dispatch/t-revised-pool.json
langc run dispatch-study.lang score dispatch/t-questions.json dispatch/t-copy-pool.json dispatch/t-revised-pool.json dispatch/t-answers.json
langc run dispatch-compare.lang summarize
```

Follow [T's questions](t-questions.json) from source to target. Compare the two `settings.system` values in the [joint](t-copy-pool.json) and [revised](t-revised-pool.json) request archives. The ordered prompts must match. In [the results](t-results.json), `operation` records the circuit output before the completion policy, and `decision` records the final action. Check the names and statuses against the [answer key](t-answers.json). Look up each approval by ID under its own method in [the proofs](t-proofs.json).

The [comparison](../dispatch-compare.lang) reconstructs readings from both pools, checks the scored records and verifies proof coverage and ordering. Use `replayAll` to regenerate and compare the proof texts themselves. The [decision rule](PROTOCOL.md#decision-rule) uses the fresh pairs for the comparison and the [regression cases](regression-results.json) for two separate requirements.

## Check the laws

```text
langc check --json dispatch-capture.lang
langc check --json dispatch-compare.lang
langc check --json dispatch-design.lang
langc check --json dispatch-metrics-laws.lang
langc check --json dispatch-reader-laws.lang
langc check --json dispatch-study.lang
langc check --json dispatch-verify.lang
langc run neural-check-laws.lang selfTest
```

The entries include laws directly where the compiler's 64-source limit constrains imports. Guest definitions with outer `Path` types contribute to `counts.typed`. The last command tests a correct field transfer and deliberately changed movements and fields against both checkers. See the [finite circuit sweep](../neural/REPLAY.md#exhaust-the-finite-domain) for the unchanged network.

## Collect a separate run

This step calls a model. Keep new observations separate from this archive. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers before each capture. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared service and the [frozen order](PROTOCOL.md#one-change).

```text
langc run mention-session.lang capture copy dispatch/t-questions.json
langc run dispatch-capture.lang capture dispatch/t-questions.json
```

Each command writes a single pool to standard output. The instructions and inputs were fixed in [the freeze commit](https://github.com/MavenRain/cubical-inference-pilot/commit/2fe17780d824d9238183907af88ce828288ad43f). Even with temperature zero and a fixed seed, new model responses can vary.
