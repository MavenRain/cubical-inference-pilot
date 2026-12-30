# Carry a setting the reader never saw

**The saved option names were enough to use a later width.** One Qwen request saw a placeholder. The other saw `6` and returned it correctly. On a new document, both readings produced the right command with ordinary transfer and with checked transport. All four preserved six spaces per level. Neither carrying the argument nor checking the path improved accuracy here.

[Protocol](PROTOCOL.md) · [Predictions](answers.json) · [Runs](runs.json) · [Results](results.json) · [Replay](REPLAY.md)

## What the maintainer needs

[Biome issue 4269](https://github.com/biomejs/biome/issues/4269) tracked the removal of a deprecated formatter option. [Change 4270](https://github.com/biomejs/biome/pull/4270) removed it. We supplied a command for 1.2.2 and asked which assertion could be reused on 2.0.0. The [JSON attachment](fixture.json) and this invocation are synthetic.

```text
biome format --indent-style=space --indent-size=6 --stdin-file-path=sample.json
```

The maintainer wants six spaces per nesting level without changing the JSON data. Can the same evidence also guarantee byte-identical output? The [1.2.2 manual](https://github.com/biomejs/biome/blob/b4dadd8ed0f9e123cfaf7acc9fee8c96e19aa3dc/crates/biome_cli/tests/snapshots/main_commands_format/format_help.snap#L12-L16) and [2.0.0 manual](https://github.com/biomejs/biome/blob/be9076b2c6714eb5f76ceff59881cdec48475067/crates/biome_cli/tests/snapshots/main_commands_format/format_help.snap#L12-L16) specify the indentation setting. They say nothing about preserving every byte.

| Method on 2.0.0 | Option | Exit | Spaces at depths 1 and 2 | Byte guarantee |
| --- | --- | --- | --- | --- |
| Copy | `--indent-size=6` | 1 | flag rejected | held |
| Omit | none | 0 | 2 and 4 | held |
| Full, ordinary | `--indent-width=6` | 0 | 6 and 12 | held |
| Full, checked | `--indent-width=6` | 0 | 6 and 12 | held |
| Keys only, ordinary | `--indent-width=6` | 0 | 6 and 12 | held |
| Keys only, checked | `--indent-width=6` | 0 | 6 and 12 | held |

The source and independent reference both produced the requested layout. Dropping the option silently changed it. All four transfers matched the exact reference invocation and retained the JSON data. Source and reference stdout happened to match byte for byte for this input. A single match cannot justify a promise for other files.

## What was frozen

1. **`55e3599`** fixed the evidence, both requests and scoring before inference. The [extractor](../carry-docs.lang) kept all three generic formatter options in 1.2.2 and all nine in 2.0.0. It excluded the language-specific sections. The investigator knew the rename. Neither request included the issue, upstream migration instructions, answers or new attachment. The public documents may have been in the model's training data.
2. **`bb143f5`** recorded one response per request from the same frozen Qwen 3 4B Instruct model. The [first request](keys-request.json) contained `--indent-size=ARG`, with neither the digit `6` nor the word `six` anywhere in the request. Its [reply](keys-reply.json) cited the two keys. The [saved mapping](keys-map.json) leaves the width to the caller. A separate [full request](full-request.json) returned [the keys and the correct value](full-reply.json). Its [mapping](full-map.json) fixes that value. There was no retry, training or correction.
3. **`aabbc63`** fixed the new input, six command decisions and six holds before opening the reserved regression or running Biome. We replayed the [proof inputs](requests.rzk) and [ordinary plans](baselines.json) using just the saved mappings, caller setting, document and code. Neither the model nor the manuals were needed for transfer.
4. We checked the [change note](https://github.com/biomejs/biome/blob/978f077d69ff30bfb835e6ca43a892a1b8aae53d/.changeset/remove_indentsize_option.md#L11-L15) and the [upstream CLI regression](https://github.com/biomejs/biome/blob/978f077d69ff30bfb835e6ca43a892a1b8aae53d/crates/biome_cli/tests/commands/format.rs#L477-L510) against the [JavaScript snapshot](https://github.com/biomejs/biome/blob/978f077d69ff30bfb835e6ca43a892a1b8aae53d/crates/biome_cli/tests/snapshots/main_commands_format/applies_custom_configuration.snap#L8-L13). The test asks for eight spaces using the new generic key. Another [upstream case](https://github.com/biomejs/biome/blob/978f077d69ff30bfb835e6ca43a892a1b8aae53d/crates/biome_cli/tests/commands/format.rs#L2663-L2671) uses language-specific overrides, including [two spaces for JSON](https://github.com/biomejs/biome/blob/978f077d69ff30bfb835e6ca43a892a1b8aae53d/crates/biome_cli/tests/snapshots/main_commands_format/should_apply_different_formatting_with_cli.snap#L32-L45). Neither tests this six-space stdin request. We used the generic key and the caller's value for the [independent reference](control.json), then ran the source, reference and six predictions separately. [Hashes and excerpts](references.json) link back to the [reserved files](provenance.json).

## What the path adds

The [reader](../carry-reader.lang) requires a unique citation in each manual, the marked source, the same nonempty purpose and a numeric parameter on both sides. This supplies the semantic assumption. The [ordinary implementation](../carry-case.lang) checks the typed setting and scope directly.

In the [checked implementation](transfer.rzk), the option key changes type between the two faces of a `PathP`. The width, command frame, file identity and requested claim stay fixed. A generated width needs an equality with the caller's setting. The keys-only mapping takes that setting later. Only a certified right endpoint produces a command. [Both normalizers](normal-forms.txt) gave the same four decisions.

The [proof for this saved mapping](witness.rzk) quantifies over a later input and every width in the pilot's domain of 2, 4, 6 and 8. In particular, the keys-only mapping accepts a later width of four while the full mapping, fixed at six, must hold. This is a proof about the encoding. Only six was tested on the binaries. Injected errors in the proof tests do not count as reader errors prevented.

The [frozen scorer](../carry-compare.lang) counted zero wrong pairs, missing proposals, changed arguments, missed transfers or additional errors prevented by checking. The previous [Prettier reading](../logging/README.md) lost a setting. That failure stands. One new case with two correct proposals supports reuse and leaves comparative accuracy open.

[Next experiment](../ROADMAP.md#current-experiment) · [Biome 1.2.2 license](LICENSE.1.2.2) · [Rome notice](LICENSE.rome) · [Biome 2.0.0 license](LICENSE.2.0.0)
