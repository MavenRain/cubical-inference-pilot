# Replay M5 offline

Use a clean checkout of the measured commit. Run from its root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. The Errand build must include the native runtime archive `build/rt/librt.a`. The commands below use only saved data, even when a local model is installed. The [protocol](PROTOCOL.md) defines the decision rule and the [results](README.md) explain what passed.

## Check the sidecar

```text
langc check --json neural-agreement-laws.lang
langc check --json neural-routing-laws.lang
langc check --json neural-routing-first-laws.lang
langc check --json neural-routing-last-laws.lang
langc check --json neural-field-laws.lang
langc check --json neural-study-laws.lang
langc run neural-weights.lang exportWeights
langc run neural-check-laws.lang selfTest
```

The first command checks one `Path` over all 36 ordered pairs with a distinguishing payload. The extra routing and field checks cover every assignment pair before decoding and every payload at all seven routing states. Four groups keep each check within the compiler's evaluation limit. In guest programs the compiler counts proofs declared with `def` under `counts.typed`. The proof controls require a positive check and two specific rejections from each checker. An unavailable checker is a failure.

## Exhaust the finite domain

Build the two commands in the checkout using the same compiler. Choose a clean checkout so the two local binary names are unused.

```text
langc build neural-sweep.lang lane -o .neural-lane
langc build neural-exhaustive.lang exhaustive -o .neural-exhaustive
./.neural-lane abc
./.neural-exhaustive
```

A single interpreted sweep exceeds the pinned runtime's evaluation limit. Each native worker runs one source assignment through all 64 target assignments and 27 payloads. The driver requires a valid response for each of the 64 sources. The example worker above uses sender, courier and recipient in that order. Use `___` for three missing roles. The results include all refusals. [Inspect the full sweep](sweep.json).

## Rebuild a text report

```text
langc run neural-study.lang preflight neural/a-questions.json neural/a-answers.json
langc run neural-study.lang certificates neural/a-questions.json neural/a-pool.json
langc run neural-study.lang score neural/a-questions.json neural/a-pool.json neural/a-answers.json
langc run neural-summary.lang summarize
```

Replace `a` in the paths with `b`, `c` or `control` to inspect another set. The certificate command uses no labels. Each entry in the proof bundle is the case-specific suffix. The runner combines it with the same shared definitions on each replay. Errand uses [positive](../positive.lang), [permutation](../permutation.lang), [delivery](../delivery.lang) and [disclosure](../disclosure.lang) with imports flattened. Rzk uses [presentation.rzk](../presentation.rzk). The score command repeats the checks before reading the labels. The summary adds the three saved held-out reports.

## Verify the archive

After building both native commands above, run the following from the same directory.

```text
shasum -a 256 -c neural/inputs.sha256
langc run neural-verify.lang replayAll
```

The [verifier](../neural-verify.lang) repeats the manifest, proof controls, sweep, four scores, four proof bundles and combined summary. It requires a successful exit, empty standard error and nonempty byte-identical output for each job. A successful run prints `{"verified":12}`. The checksum list covers the frozen study files, model inputs and recorded pools.

## Live capture

Live inference is optional and separate from replay. The original study used the shared Ollama instance at `127.0.0.1:11434`. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for `llama-server` processes before running. Defer if another model is loaded, a worker is stopping or the host state is unclear. The [existing runner](../local-model.lang) checks the service again before each request.

```text
langc run synthesis-isolated.lang capture frames/delivery.json neural/a-questions.json
```

This prints a new pool. Save it separately for a new comparison. A fresh model run can vary even at temperature zero. Never overwrite the measured pools with new replies.
