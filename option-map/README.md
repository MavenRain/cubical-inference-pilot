# One switch became an option and an argument

[Ruff issue 7350](https://github.com/astral-sh/ruff/issues/7350) proposed changing how lint diagnostics include source code. We built a command and a fresh F821 input for that real migration using the released spelling `--show-source`. The test asks which arguments preserve the offending line after the upgrade.

**One frozen Qwen response selected `--output-format full`.** Both ordinary substitution and checked transport produced the [documented replacement](https://github.com/astral-sh/ruff/blob/244b923f615c2c162278fc0e06051853614760f3/CHANGELOG.md#L86-L89) and reproduced the original diagnostic byte for byte. Ruff 0.5.0 rejected the copied switch. All three methods withheld a stronger request for exactly three preceding lines.

**Removing the switch also displayed the line.** That control rules out a stronger conclusion. We recovered the recommended explicit command, but the new default happened to give this input the same output. There was no accuracy gain from checking a path on this case.

[Protocol](PROTOCOL.md) · [Sealed predictions](answers.json) · [Runs](runs.json) · [Scores](results.json) · [Replay](REPLAY.md)

## What ran

The new [stdin fixture](input.txt) has an undefined name on line five. It is linted as data. No fixture is executed. All runs on this input used `ruff check --isolated --no-cache --select F821`, followed by the arguments below and `-` for stdin.

| Method or control | Ruff | Display arguments | Exit | Numbered line five | Held exact width |
| --- | --- | --- | ---: | --- | --- |
| Source | 0.1.15 | `--show-source` | 1 | Yes | |
| Literal copy | 0.5.0 | `--show-source` | 2 | No, invalid option | Yes |
| Ordinary transfer | 0.5.0 | `--output-format full` | 1 | Yes | Yes |
| Checked transport | 0.5.0 | `--output-format full` | 1 | Yes | Yes |
| Release guidance | 0.5.0 | `--output-format full` | 1 | Yes | |
| Source default | 0.1.15 | None | 1 | No | |
| Destination default | 0.5.0 | None | 1 | Yes | |

A lint finding is the expected outcome. The [scorer](../option-grade.lang) requires exit 1, empty stderr, the F821 header at 5:1 and the whole numbered source row. A name in the heading does not suffice. Both successful transfers showed lines three through seven. Neither manual promised an exact context width. A hold is an explicit JSON null and runs no command.

The [0.5.0 help](https://github.com/astral-sh/ruff/blob/244b923f615c2c162278fc0e06051853614760f3/docs/configuration.md#L595-L600) calls `concise` the default outside preview. The isolated 0.5.0 executable showed source without a format argument. The two default runs measure that discrepancy on this input. Neither is a fourth model proposal.

## What the reader inferred

We chose the issue, its [closing change](https://github.com/astral-sh/ruff/pull/9687), the two releases and the source switch. The investigator had seen the issue, its proposed default change and the release notes. The reader received only the [source command and documentation packet](request.json). We restricted the candidate list to all `--show-*` and `--output-*` entries of the check options in each release. The [extractor](../option-docs.lang) joins each entry to its own release's same-named schema property. Card IDs encode the edition and first help line. The packet has four old entries and three new ones.

The [only reply](reply.json) cited [A512](https://github.com/astral-sh/ruff/blob/a7755d7a8df9a4fdcf3ef1a819be374ecb2fd384/docs/configuration.md#L512-L513) and [B595](https://github.com/astral-sh/ruff/blob/244b923f615c2c162278fc0e06051853614760f3/docs/configuration.md#L595-L600) and supplied the argument `full`. The [destination schema](https://github.com/astral-sh/ruff/blob/244b923f615c2c162278fc0e06051853614760f3/ruff.schema.json) describes that particular value as showing source. The [grounding rule](../option-ground.lang) checked the cited source, argument membership and the value's own description. It never searched for a replacement after seeing the reply. The resulting [mapping](mapping.json) was saved before the test input. The model saw no regression test, fixture, issue title, migration instructions, example mapping or scoring question.

This was a deliberately narrow reading task. We chose the option families, recognized specific English documentation patterns and supplied the two possible requests. The model selected citations and an argument without a supplied pairing. Prior exposure to this public change is possible. One success cannot estimate general accuracy.

## What the path checks

The [ordinary method](../option-transfer.lang) substitutes the cited tokens when both sides warrant the observation. The [checked method](transfer.rzk) uses a dependent line. At the original end its spelling is one switch. At the other it has either a switch type or a pair of distinct key and argument types. The certificate constrains the target spelling to the saved choice, preserves the command frame, stdin and assertion, and requires permission from both sides. The result is read from the right endpoint. [Errand](../option-proof.lang) checks the returned names against the saved tokens and digests.

A line between spellings alone would allow arbitrary choices. The extra constraints check fidelity to the saved mapping. They cannot prove that a manual describes the binary correctly. Both Rzk checkers verified the [general laws](transfer-laws.rzk) and [this instance](witness.rzk). Both rejected ten deliberately false claims, including an altered path endpoint and permission for the stronger request. Those are injected faults. Checking prevented **zero additional observed errors** compared with ordinary transfer.

## Independent comparison

The reserved [deprecation tests](https://github.com/astral-sh/ruff/blob/b244178cd081fc87a45c3bbc70181e13b5533aaf/crates/ruff/tests/deprecation.rs#L12-L44) checked a transitional warning. Their [precedence cases](https://github.com/astral-sh/ruff/blob/b244178cd081fc87a45c3bbc70181e13b5533aaf/crates/ruff/tests/deprecation.rs#L88-L119) exercise explicit formats with old flags. The [integration snapshot](https://github.com/astral-sh/ruff/blob/b244178cd081fc87a45c3bbc70181e13b5533aaf/crates/ruff/tests/integration_test.rs#L758-L776) shows an E741 source line with `full`. We replayed its input on the two released binaries. The source switch and destination `full` both showed the numbered line. Destination `concise` omitted it. The [release guidance](https://github.com/astral-sh/ruff/blob/244b923f615c2c162278fc0e06051853614760f3/CHANGELOG.md#L86-L89) supplies the exact replacement. We tested F821 and the later removal of the switch directly.

Keep ordinary structured transfer as the practical baseline. [The next test](../ROADMAP.md#current-experiment) needs a case where omission fails too.
