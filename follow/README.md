# One flag, two GitHub follow-ups

**Use the same renamed command in both projects. Only the clean project supports a four-space snapshot.** The other project sets eight spaces specifically for JSON. Both Biome releases honored that setting, even with four on the command line.

```text
biome format --indent-style=space --indent-width=4 --stdin-file-path=sample.json
```

[Two tickets and protocol](PROTOCOL.md) · [Evidence](evidence.json) · [Predictions](answers.json) · [Process records](runs.json) · [Scores](results.json) · [Replay](REPLAY.md)

## What a maintainer can reuse

These two constructed follow-ups concern the upgrade in [Biome issue 4269](https://github.com/biomejs/biome/issues/4269). Both use the same new [attachment](fixture.json), [caller width](caller.json) and [option mapping](../carry/keys-map.json). Qwen inferred the mapping [earlier](../carry/README.md) without seeing a value. This study made **zero new inference calls**. The tickets, matching version-specific configuration files and interpretation of precedence were supplied.

| Project | 1.2.2 depths 1 and 2 | 2.0.0 depths 1 and 2 | Four-space assertion |
| --- | --- | --- | --- |
| [Empty configuration](projects/clean/after/biome.json) | 4, 8 | 4, 8 | Supported |
| [JSON width 8](projects/specific/after/biome.json) | 8, 16 | 8, 16 | Withhold. Expect eight per level here. |

The new invocation preserves the original job's behavior in each project. It does not force the same output across projects. [Language-specific settings take priority](https://biomejs.dev/reference/configuration/#language-specific-options) for these options. The [release sources and schemas](PROTOCOL.md#evidence-available-to-both-scoped-methods) anchor that interpretation. We supplied the change from `json.formatter.indentSize` to `json.formatter.indentWidth` in the project files. The archived reading covers only the CLI flag.

## What the comparison measured

| Method | Correct invocations | Correct assertion decisions | Unsupported assertions | Missed supported assertions | Forecast misses |
| --- | ---: | ---: | ---: | ---: | ---: |
| Unconditional substitution | 2/2 | 1/2 | 1 | 0 | 1 |
| Ordinary structured transfer | 2/2 | 2/2 | 0 | 0 | 0 |
| Checked transport | 2/2 | 2/2 | 0 | 0 | 0 |

Each project has one source execution, an independent target reference and three target method executions. All ten exited successfully with empty stderr and retained the JSON data. We counted a correct command separately from a justified assertion. A hold leaves the command available. In the second project the two scoped methods also forecast eight. The six proposals concern just two contexts.

The [ordinary rule](../follow-case.lang) resolves the setting directly. The [checked rule](transfer.rzk) takes the width and project from the delivered endpoint of the original [PathP](../carry/transfer.rzk). The path changes the option type while preserving the caller's width, command frame, project identity, document and claim. The effective width is a separate decision. Releasing the requested assertion requires a known resolution and equality to the request. If the JSON rule is unavailable, a configured project yields an unknown effect. The [witness](witness.rzk) and [normal forms](normal-forms.txt) record the two actual cases. The [general laws](transfer-laws.rzk) also cover agreeing widths and absent precedence evidence.

**The gain came from using configuration evidence.** Both scoped methods prevented the same unsupported assertion. Checking prevented zero additional errors over the ordinary method. The proof checks a supplied interpretation. It cannot establish that the supplied rule describes Biome correctly. The executions provide that separate test on one input. We did not test automatic project discovery, free-text understanding or upgrades outside the two pinned releases.

Evidence and criteria were committed at `79259ec`. Predictions, proof terms, runner and scorer were committed at `9b77b4c` before the first version probe. Subsequent changes to the comparison laws test missing decisions and negative process statuses. They leave all six predictions and the scoring functions unchanged.

[Next experiment](../ROADMAP.md#current-experiment)
