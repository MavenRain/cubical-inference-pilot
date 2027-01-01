# Replay the four tickets

Run from the repository root with [Errand](../README.md#try-it-offline) at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`. Both modes reuse the four [raw model replies](replies/). Neither calls a model or needs network access during replay.

## Saved executions

```text
langc run catalog-verify.lang verify
```

```json
{"falseClaimsRejected":12,"frozenFiles":76,"liveReleases":0,"proofModes":2,"replaySteps":10,"scoresReproduced":true}
```

The [verifier](../catalog-verify.lang) checks 76 file digests. Ten rebuilds reproduce the catalog, four individual prompts, reader selections, proof input, two copies of the same normal forms and the complete predictions. Both normalizers must agree with [the transcript](normal-forms.txt). Both Rzk checkers must accept [the witness](witness.rzk) and fail on each of six false statements with the expected definition, location and type error. A missing file, parse error or crash fails verification.

The [runner](../catalog-run.lang) reconstructs each scheduled record including its step, version, arguments, ticket and attachment digests. Extra, missing and misassigned records fail replay. The [scorer](../catalog-metrics.lang) then rebuilds [the results](results.json) byte for byte. A successful replay preserves the model's selection error and the exact reader's missed answer.

## Live executions

Use a clean checkout, away from other formatter configuration. The original run used macOS arm64, Node.js 23.10.0, npm 11.11.0 and an `env` with `-C`. Install Ruff into both locations using the [two pinned wheel commands](../option-map/REPLAY.md#run-the-two-binaries). The two Node installations use the [Biome](../carry/runtime/package-lock.json) and [Prettier](../logging/runtime/package-lock.json) locks. Installation may require network access.

```text
npm ci --prefix carry/runtime --ignore-scripts --no-audit --no-fund
npm ci --prefix logging/runtime --ignore-scripts --no-audit --no-fund
langc run catalog-verify.lang live
```

```json
{"falseClaimsRejected":12,"frozenFiles":76,"liveReleases":6,"proofModes":2,"replaySteps":10,"scoresReproduced":true}
```

This mode also checks all six tool versions and reproduces all 14 [process captures](runs.json). It runs the two independent commands per ticket and one command per matching proposal. Only the pinned [reference](reference.json) supplies arguments to a process. The runner never executes reader text. The [Biome version probe](../carry-run.lang) expects exit 1 on version 1.2.2. Formatting requires exit 0. Ruff's lint failure and Prettier's check failure are expected observations with exit 1. A platform-dependent difference in diagnostic bytes can fail the live replay. Inspect a fresh capture with `langc run catalog-run.lang observe` without replacing the archive.

## Audit the order

1. `b968c31` committed the [protocol](PROTOCOL.md), tickets, attachments, requests, catalog, key, transfer logic, scheduling and scoring before selection.
2. `cece3ae` committed the four replies, [selections](selections.json), [proof program](requests.rzk), transcript and [predictions](answers.json) before tool version checks or reference executions.
3. `4650a76` committed the runner and its tests before execution. An additional negative exit test strengthened an observation law without changing the scorer.
4. The saved commands and scores came from `langc run catalog-run.lang observe` and `langc run catalog-run.lang grade`. The original key, selections, scoring functions and predictions stayed fixed.

As an isolation check, a separate export of the prediction commit started with the source modules, original mappings and rejected proposal, tickets, assets, raw replies and supporting Rzk files. It omitted the study protocol, key, generated prompts, catalog, predictions and all run results. Rebuilding the ten artifacts in dependency order matched the archive. This tests input separation. The same author still wrote the cases and the answer key.
