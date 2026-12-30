# Replay the Biome comparison

Run these commands at the repository root with [Errand](../README.md#try-it-offline) at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`. Both modes use the two recorded replies. Neither calls a model or fetches evidence.

## Offline

```text
langc run carry-verify.lang verify
```

The [verifier](../carry-verify.lang) checks 39 file digests and reruns 12 steps, from rebuilding both requests through extracting the independent control. It compares each output with the committed bytes. Both Rzk checkers must accept the [witness](witness.rzk) and reject all 11 false claims for the expected reasons, including the definition name, file, unification diagnostic and exit status. A parse error, missing output or crash fails verification. The [scorer](../carry-result.lang) checks the stored execution schedule and reproduces [the results](results.json).

```json
{"falseClaimsRejected":22,"frozenFiles":39,"liveReleases":0,"proofModes":2,"replaySteps":12,"scoresReproduced":true}
```

## With Biome installed

Use a clean checkout outside other Biome or EditorConfig projects. The trial used macOS arm64, Node.js 23.10.0 and npm 11.11.0. Install the [locked aliases](runtime/package-lock.json) with optional platform binaries enabled and lifecycle scripts disabled. The installation can contact the npm registry.

```text
npm ci --prefix carry/runtime --ignore-scripts --no-audit --no-fund
langc run carry-verify.lang live
```

The live receipt changes `liveReleases` to 2. The [runner](../carry-run.lang) checks the caller file, fixture and predictions by digest and requires the independently extracted control. For `--version` we observed exit 1 and one final newline from 1.2.2, exit 0 and two final newlines from 2.0.0, and empty stderr in both cases. The packaged launchers and native binaries agreed. The runner checks these exact responses separately from the formatting commands.

Each formatting process receives the same [fixture](fixture.json) bytes on stdin. `sample.json` is a virtual filename. The source, reference, two shortcuts and four transfers run independently. Both versions must preserve the source effect for reference success. Exact replay also compares the eight [process records](runs.json) byte for byte, including diagnostic wording. If the machine or packaging changes a diagnostic, inspect the live output separately from the frozen score.

## Rebuild the two stages independently

The table gives each standalone command and its expected stdout. Compare emitted bytes directly. To reconstruct a stage from minimal inputs, use an isolated export and place each output under `carry/` by the indicated name before running the next step. Preserve the original files elsewhere. The verifier does these comparisons without overwriting the evidence.

* **Keys only.** At `55e3599` start with the Errand sources and the pinned raw [old help](https://raw.githubusercontent.com/biomejs/biome/b4dadd8ed0f9e123cfaf7acc9fee8c96e19aa3dc/crates/biome_cli/tests/snapshots/main_commands_format/format_help.snap) and [new help](https://raw.githubusercontent.com/biomejs/biome/be9076b2c6714eb5f76ceff59881cdec48475067/crates/biome_cli/tests/snapshots/main_commands_format/format_help.snap) in `carry/materials/1.2.2.txt` and `carry/materials/2.0.0.txt`. The [extractor](../carry-docs.lang) checks both hashes. Rebuild the evidence and keys-only request. Add [just the keys-only reply](keys-reply.json) from `bb143f5` and run `keyReading`. We reproduced all three artifacts with no protocol, caller file, full reply or fixture. The full request separately reads [source.json](source.json).
* **Transfer.** At `aabbc63` start with the Errand sources, [view.rzk](../tickets/view.rzk), the two saved maps, `source.json`, `fixture.json`, `transfer.rzk` and `transfer-laws.rzk`. Run the seven rows from `carry-case.lang freeze` through `carry-proof.lang compare`. Both normalizers must give the same file. These seven outputs reproduced without reader requests, model replies, manuals, reference or process results.
* **Scoring.** The [reserved excerpts](references.json) are separate inputs to the final stage. To check their origins, use the revisions, paths, full file hashes and inclusive line ranges in that manifest. The last command also requires the raw replies to count proposal errors.

| Command | Expected stdout |
| --- | --- |
| `langc run carry-docs.lang extract` | [evidence.json](evidence.json) |
| `langc run carry-reader.lang keyRequest` | [keys-request.json](keys-request.json) |
| `langc run carry-reader.lang fullRequest` | [full-request.json](full-request.json) |
| `langc run carry-reader.lang keyReading` | [keys-map.json](keys-map.json) |
| `langc run carry-reader.lang fullReading` | [full-map.json](full-map.json) |
| `langc run carry-case.lang freeze` | [baselines.json](baselines.json) |
| `langc run carry-proof.lang alphabet` | [terms.rzk](terms.rzk) |
| `langc run carry-proof.lang save` | [mapping.rzk](mapping.rzk) |
| `langc run carry-proof.lang freeze` | [requests.rzk](requests.rzk) |
| `langc run carry-proof.lang nbe` | [normal-forms.txt](normal-forms.txt) |
| `langc run carry-proof.lang classic` | [normal-forms.txt](normal-forms.txt) |
| `langc run carry-proof.lang compare` | [answers.json](answers.json) |
| `langc run carry-reference.lang extract` | [control.json](control.json) |
| `langc run carry-run.lang observe` | [runs.json](runs.json) |
| `langc run carry-result.lang score` | [results.json](results.json) |
