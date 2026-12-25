# Replaying the event-status experiment

Work from the root of a clean checkout of the results commit. Put the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. The following checks use only files and local proof checkers. See the [frozen protocol](PROTOCOL.md) and [results](README.md).

## Verify the archive

```text
shasum -a 256 -c status/inputs.sha256
langc run status-verify.lang replayAll
```

Expect `{"verified":14}`. The [verifier](../status-verify.lang) checks the [design audit](design.json), six paired result files, six paired proof files and the [combined report](summary.json). All 14 regenerated outputs must match byte for byte with a clean exit and no diagnostics. The manifest pins the experiment sources, questions, keys, prompts with replies and selected shared dependencies. The Git revision fixes the full tree.

## Inspect a panel

```text
langc run status-design.lang audit
langc run status-study.lang certificates status/h-questions.json status/h-copy-pool.json status/h-status-pool.json
langc run status-study.lang score status/h-questions.json status/h-copy-pool.json status/h-status-pool.json status/h-answers.json
langc run status-summary.lang summarize
```

Both study commands derive the copy and status-only prompts from the questions, validate the settings, skips and ordered replies, and check the issued transfers. Only `score` takes a key, which it opens after checking both arms. In [the proof file](h-proofs.json), each arm lists the issued IDs with their Errand and Rzk sources. Follow those IDs into the [result file](h-results.json) to see whether the readings were correct.

The summary command rechecks the saved readings, reference actions, proof IDs, event labels, extraction and totals. Use `replayAll` to verify the derivation from the reply pools and the actual proof text.

## Check the laws

```text
langc check --json status-reader-laws.lang
langc check --json status-input-laws.lang
langc check --json status-capture-laws.lang
langc check --json status-study.lang
langc check --json status-design.lang
langc check --json status-metrics-laws.lang
langc check --json status-summary.lang
langc check --json status-verify-laws.lang
langc run neural-check-laws.lang selfTest
```

The study, design and summary entries include their laws directly to stay within the compiler's 64-file limit. The guest `def` declarations with outer `Path` types contribute to `counts.typed`. The final control requires both checkers to accept the valid example and reject changes to its map and field. The [original M5 sweep](../neural/REPLAY.md#exhaust-the-finite-domain) covers the unchanged finite circuit.

## Collect a new run

Live collection is separate from replay. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for any `llama-server` workers. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the existing shared Ollama service. Follow the [panel order](PROTOCOL.md#collection-and-scoring).

```text
langc run mention-session.lang capture copy status/h-questions.json
langc run status-capture.lang capture status/h-questions.json
```

Each command prints one new pool. Keep new observations separate from the frozen archive. No capture takes an answer key or another model's replies. Live output may vary even at temperature zero.
