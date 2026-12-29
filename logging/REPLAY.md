# Replay the Prettier logging study

In a disposable export we also changed one item at a time. Replacing the predicted copy option with `--write`, changing the input revision or changing the control level to `log` stopped the runner before execution. Inserting an `ordinary` record for a hold stopped grading. Restoring the original files reproduced all six captures.

Run from the repository root with [Errand](../README.md#try-it-offline) at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`. Each replay reuses [the saved reply](reply.json). Neither verifier contacts Ollama, GitHub or the npm registry.

## Offline

```text
langc run logging-verify.lang verify
```

[The verifier](../logging-verify.lang) checks 27 fixed file digests, rebuilds ten artifacts or comparisons and grades the archived [runs](runs.json). The two normalizers must reproduce the same [normal forms](normal-forms.txt). Each checker must accept the witness and reject each of nine false claims for the expected reason. It checks the failed definition, file, unification diagnostic and exit status. A parse error or a crash fails the replay.

```json
{"falseClaimsRejected":18,"frozenFiles":27,"liveReleases":0,"proofModes":2,"replaySteps":10,"scoresReproduced":true}
```

A successful replay reproduces the [failed experiment](results.json). `scoresReproduced` reports agreement with the record.

## With both releases

We used Node.js 23.10.0 and npm 11.11.0. In a clean checkout install the two aliases from the [integrity-locked packages](runtime/package-lock.json). The installation can use the registry. Lifecycle scripts are disabled.

```text
npm ci --prefix logging/runtime --ignore-scripts --no-audit --no-fund
langc run logging-verify.lang live
```

The [runner](../logging-run.lang) checks the saved input and answers, validates the [independent control](control.json) against the [reserved excerpts](references.json), and checks both executable versions. It launches Node directly on the installed CLI files. It uses the source and two control predictions on the file, the independent reference on that file and one upstream argument check per version. A hold launches nothing. The six captured results must match the archived records byte for byte. The receipt then has `liveReleases` equal to 2. Keep `not-found.js` absent, as required by the upstream test.

## Inspect the two information boundaries

We verified the following from separate Git exports using the pinned compiler. Each command emits its artifact to stdout. In an isolated reconstruction, put each emitted file at the indicated path under `logging/` before the next step. Use a separate checkout so the saved artifacts remain available for comparison.

* At `8bb9d84`, start with the Errand sources, [protocol](PROTOCOL.md) and [provenance](provenance.json). Save the raw [2.8.8](https://raw.githubusercontent.com/prettier/prettier/1b7fad52558e16444399d11ff2d89aa8ed895c77/docs/cli.md) and [3.0.0](https://raw.githubusercontent.com/prettier/prettier/186e0966b010d57a0be1185494ce772becf5dac4/docs/cli.md) manuals as `logging/materials/2.8.8.md` and `logging/materials/3.0.0.md`. The extractor checks their digests. Run the first two rows below. Then add only `reply.json` from `926c583` and run the third row.
* At `a07ae09`, start with the Errand sources, [view.rzk](../tickets/view.rzk), `mapping.json`, `fixture.json`, `transfer.rzk` and `transfer-laws.rzk`. Run the seven rows starting with the ordinary decisions. Compare the second normalizer's output to the first. This export has no request, reply, manuals, reference or recorded executions.

| Command | Expected output |
| --- | --- |
| `langc run logging-docs.lang extract` | [evidence.json](evidence.json) |
| `langc run logging-reader.lang prepare` | [request.json](request.json) |
| `langc run logging-reader.lang freeze` | [mapping.json](mapping.json) |
| `langc run logging-case.lang freeze` | [baselines.json](baselines.json) |
| `langc run logging-proof.lang alphabet` | [terms.rzk](terms.rzk) |
| `langc run logging-proof.lang save` | [mapping.rzk](mapping.rzk) |
| `langc run logging-proof.lang freeze` | [requests.rzk](requests.rzk) |
| `langc run logging-proof.lang nbe` | [normal-forms.txt](normal-forms.txt) |
| `langc run logging-proof.lang classic` | [normal-forms.txt](normal-forms.txt) |
| `langc run logging-proof.lang compare` | [answers.json](answers.json) |

All ten outputs matched byte for byte. The offline verifier starts at the saved evidence and adds `langc run logging-reference.lang extract` after prediction. The [result entry](../logging-result.lang) compares the original proposal with the reference, records whether transfers actually ran and invokes the [frozen scoring rules](../logging-grade.lang).
