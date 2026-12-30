# Replay both follow-ups

Use the repository root with [Errand](../README.md#try-it-offline) at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`. The [study](README.md) uses the previous [frozen key mapping](../carry/keys-map.json). Neither mode needs Qwen, Ollama, a network connection during replay or the original model responses.

## Saved executions

```text
langc run follow-verify.lang verify
```

The [verifier](../follow-verify.lang) checks 47 digests for the inputs, selected dependencies, implementation, predictions, false claims, runs and results. It reconstructs [the proof request](requests.rzk), compares both normalizers to the same [transcript](normal-forms.txt) and rebuilds [both sets of answers](answers.json). Both checkers must accept the [witness](witness.rzk) and reject nine specific false claims each. A missing file, crash, parse error or unrelated type error fails verification. The [scorer](../follow-result.lang) checks that every saved record belongs to the expected project, release, command and attachment before rebuilding [the scores](results.json).

```json
{"falseClaimsRejected":18,"frozenFiles":47,"liveReleases":0,"proofModes":2,"replaySteps":4,"scoresReproduced":true}
```

## Live Biome executions

Use a clean checkout away from unrelated Biome or EditorConfig files. The trial used macOS arm64, Node.js 23.10.0, npm 11.11.0 and an `env` supporting `-C`. Install the existing [locked packages](../carry/runtime/package-lock.json) with their optional platform binaries. This installation may contact npm.

```text
npm ci --prefix carry/runtime --ignore-scripts --no-audit --no-fund
langc run follow-verify.lang live
```

The live receipt changes `liveReleases` to 2. This mode also checks the packaged version probes and reproduces [the ten captures](runs.json) byte for byte. The [earlier version check](../carry-run.lang) accepts exactly the original responses, including exit 1 for the 1.2.2 version probe and 0 for 2.0.0. A formatting measurement always requires exit 0. On another platform a changed diagnostic can prevent exact replay even when the layout matches.

The [runner](../follow-run.lang) switches to each project directory with `env -C`. It uses the [fixture](fixture.json) as stdin with the virtual path `sample.json`. It invokes the original and reference commands and each proposed target independently. It validates the entire prediction before running anything. A held effect never cancels an approved command. The commands do not write files. The [measurement](../follow-compare.lang) recognizes the four widths of the pilot, 2, 4, 6 and 8, on this nested array. It checks decoded data, line structure, and spacing at both depths. Invalid or unrecognized output has no measured width.

## Audit the separation

The [protocol](PROTOCOL.md) and evidence are in commit `79259ec`. Commit `9b77b4c` contains all decisions and the scoring implementation, with no follow-up process records. At that revision the following commands reproduce predictions without Biome, the earlier six-space fixture or either Qwen reply.

```text
langc run follow-proof.lang freeze
langc run follow-proof.lang nbe
langc run follow-proof.lang classic
langc run follow-plan.lang predict
```

The first command reconstructs the proof request from the frozen key pair, the new caller width, the attachment, the configuration files and the citation. Both proof runs check the generated request against the saved file before evaluating. The last command combines the decoded checked endpoints with the two ordinary decisions. Compare stdout with the corresponding committed file. No command in this group updates a snapshot.

The measured outcomes can be inspected separately.

```text
langc run follow-run.lang observe
langc run follow-result.lang grade
```

The first command requires Biome. The second consumes the saved executions. The score reports zero new inference calls by construction. The execution path contains no model invocation. The count covers the study only.

The two projects are the unit of comparison. Counts for commands, assertion decisions and forecasts are separate. An additional fix is a ticket whose invocation and assertion together become correct relative to the frozen evidence key. The reverse count reports regressions. Forecast errors and proof faults do not add to those counts.
