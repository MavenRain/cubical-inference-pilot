# Prettier 3 and the lost warning threshold

**Qwen found the new option and changed the user's setting.** It proposed `--log-level log` for `--loglevel warn`. Both manuals list `log` as the default. The shared evidence check rejected the proposal before either transfer method could issue a command. **Zero of four methods passed.** [Raw answer](reply.json) · [Frozen decisions](answers.json) · [Scores](results.json) · [Replay](REPLAY.md)

## Why this case

Dropping the obsolete switch worked in the [Ruff study](../option-map/README.md). Here we wanted to detect a lost effect even when the program still runs. [Prettier's version 3 issue](https://github.com/prettier/prettier/issues/13142) tracked [a CLI rename](https://github.com/prettier/prettier/pull/13204). A [downstream upgrade report](https://github.com/arsnl/peppy/issues/22) used `--loglevel warn` with a write command. The tracking issue opened in July 2022. The reserved change merged in August 2022, before the downstream report in July 2023. We kept the downstream setting and adapted the command to a read-only check of a new [JSON file](fixture.json).

```text
prettier --no-config --no-editorconfig --no-color --check --loglevel warn logging/fixture.json
```

The first request was to keep the filename warning without routine progress. It required exit 1, empty or blank stdout, a full `[warn] logging/fixture.json` line and only warnings on stderr. The second request also required byte-identical diagnostics. A threshold gives no such guarantee. Each method had to withhold that stronger claim.

## What happened

| Decision or control | Option on the new file | Exit | Filename warning | Routine progress | Result on first request |
| --- | --- | --- | --- | --- | --- |
| Source 2.8.8 | `--loglevel warn` | 1 | yes | no | effect observed |
| Copy to 3.0.0 | `--loglevel warn` | 1 | yes | yes | failed |
| Omit on 3.0.0 | no option | 1 | yes | yes | failed |
| Ordinary transfer | held | no run | unknown | unknown | missed |
| Checked transport | held | no run | unknown | unknown | missed |
| Independent 3.0.0 reference | `--log-level warn` | 1 | yes | no | effect observed |

The [process records](runs.json) explain why the exit code alone is misleading. Both shortcuts printed `Checking formatting...`. Copying also elicited a warning that Prettier ignored the old option. The reference preserved the effect and changed the final advice on stderr. All four methods explicitly held the second request. The reference was run separately after prediction and earns no credit for any method. We never ran a corrected proposal on the reader's behalf.

The reference distinguished both shortcuts on this file. The [precommitted success rule](PROTOCOL.md#requests-and-scoring) also required a valid mapping and a successful transfer. That joint test failed. One bad reading cost both transfers the first request. Checking prevented **zero additional observed errors**. The frozen scorer's `runsAgree` compares two absent records here. The execution report marks both methods as unrun and `observedTransfersAgree` as `null`.

## What was known when

1. **`8bb9d84`** froze the [protocol](PROTOCOL.md), [reader](../logging-reader.lang), [request](request.json) and [scorer](../logging-grade.lang). The [extractor](../logging-docs.lang) selected all long-option sections at heading level two, 18 from [2.8.8](https://github.com/prettier/prettier/blob/1b7fad52558e16444399d11ff2d89aa8ed895c77/docs/cli.md#L161-L169) and 17 from [3.0.0](https://github.com/prettier/prettier/blob/186e0966b010d57a0be1185494ce772becf5dac4/docs/cli.md#L164-L172). Qwen received the source template, versions and [selected evidence](evidence.json). The extractor kept the quoted choices and dropped the parenthetical default label. We cannot tell why Qwen chose `log`. The investigator knew the change. The request omitted the issue, migration instructions, reference, test attachment and answers. Prior exposure during training is unknown.
2. **`926c583`** saved one completed local Qwen 3 4B Instruct reply and the [rejected mapping](mapping.json) before creating the attachment. The rule checks the cited source, equal documented purpose and the unchanged argument in both lists. A valid but different level fails. There was no training, retry or search for an alternative.
3. **`a07ae09`** saved the new file, [ordinary decisions](baselines.json), [computed terms](normal-forms.txt) and [all predictions](answers.json) before reading the reserved file bodies or executing either release. An explicit `null` means hold. Omission instead has an executable argument list.
4. The [upstream change note](https://github.com/prettier/prettier/blob/b12396d69a0b879d03ac191368921ab6f82e80ee/changelog_unreleased/cli/13204.md#L1) supplied the independent spelling. The [upstream test](https://github.com/prettier/prettier/blob/b12396d69a0b879d03ac191368921ab6f82e80ee/tests/integration/__tests__/log-level.js#L10-L12) and [helper](https://github.com/prettier/prettier/blob/b12396d69a0b879d03ac191368921ab6f82e80ee/tests/integration/__tests__/log-level.js#L115-L136) exercise warning and error output with invalid arguments. Both releases gave exit 2 and both channels on those arguments. The [snapshot](https://github.com/prettier/prettier/blob/b12396d69a0b879d03ac191368921ab6f82e80ee/tests/integration/__tests__/__snapshots__/log-level.js.snap#L17-L20) records choices for an invalid level. Only the new file tests the progress requirement here. See [source revisions](provenance.json), [exact excerpts](references.json) and the [upstream license](LICENSE.prettier).

## What the proof established

[The dependent path](transfer.rzk) has distinct old and new key types at its boundaries. A certificate binds the destination to the cited key, keeps the level, command frame, file and claim fixed, and requires coverage on both releases. For an approved pair the decision comes from the right endpoint. A missing destination produces a hold before any crossing. [The witness](witness.rzk) proves this for every later payload with the saved reading. Its positive example uses an abstract key. It supplies no successful migration for this issue.

Both Rzk checkers reject nine deliberately false claims each. Those tests check the implementation. They do not establish the truth of the manuals or add to the reader's score. One known issue, one generation and one new file cannot measure general accuracy. The [next experiment](../ROADMAP.md#current-experiment) separates inferring which option corresponds from preserving a value the caller already knows.
