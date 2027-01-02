# Can an old issue supply a new regression check?

**Yes for this input. Both methods carried the right check.** A single
reading of [Prettier issue 15650](https://github.com/prettier/prettier/issues/15650) supported a regression
test for a different Angular template. Both ordinary transfer and the
checked path required 3.2.0 to accept the input. Both withheld a demand
that it produce precisely the same bytes as 3.0.3. Keeping the old
bytes would have failed against the maintainer's own test.

[Protocol](PROTOCOL.md) · [Frozen decisions](answers.json) · [CLI runs](runs.json) · [Scores](results.json) · [Replay](REPLAY.md)

## What happened on the new file

The November 2023 [report excerpt](report.txt) contains a single
plural expression about minutes. A month later the maintainers added
[a regression suite](https://github.com/prettier/prettier/pull/15777). We chose its longest new basic
plural input by line count before reading it. The [selected file](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/tests/format/angular/icu-expression/basic-plural-02.html)
contains two plural expressions with nested select expressions.

| Prettier | Role | Exit | Observation |
| --- | --- | ---: | --- |
| 3.0.3 | Source | 0 | Accepted the template and produced a different layout from the target. |
| 3.1.0 | Reported regression | 2 | Rejected the template at line 3, column 34 with a closing-block syntax error. |
| 3.2.0 | Target | 0 | Accepted the template and matched the [maintainer snapshot](upstream/expected.snap) byte for byte. |

The [upstream harness](upstream/spec.txt) selects Angular. The snapshot
uses width 80. The candidate's output matches the selected output block
including its final line feed. No indentation, whitespace or line endings
were normalized. The older version also accepted the file, so the
distinction between acceptance and exact rendering mattered in practice.

## What traveled

The [single Qwen response](reply.json) identified Angular, ICU plurals,
a syntax error and a request for successful processing. It put the
sections in input, observation, expectation order. We saved that
[reading](reading.json) before downloading the input. The reader never
saw the later file or either answer.

| Request for the new input | Ordinary | Checked | Reference |
| --- | --- | --- | --- |
| Keep a successful exit with the Angular parser | Transfer to 3.2.0 | Transfer to 3.2.0 | Both source and target succeeded. |
| Require the target to reproduce the source's exact output | Hold | Hold | The issue gives no such guarantee. The bytes differ. |

The second decision follows from the wording. Even coincidental byte
equality on this file would not establish a formatting guarantee.
A [separate law](transfer-laws.rzk) checks that an explicit requirement
of output preservation can pass the same gate.

The [ordinary implementation](../issue-transfer.lang) matches the
request to the saved parser, construct, version and reported behavior.
The [checked implementation](transfer.rzk) instantiates the existing
[ticket lift](../tickets/lift.rzk) with a new document type. Its
`PathP` takes the issue's field order to the test's field order.
A certificate ties the destination to the version assignment and
preserves the parser, construct, attachment identity and requested
property. The [concrete witness](witness.rzk) also proves that this
view recovers an arbitrary input request unchanged.

Errand binds the document token to a SHA-256 digest of the exact
file. Rzk checks the token and the declared field action. The external
runs establish the behavior of the actual bytes on these releases.
The path itself does not establish compatibility between programs.

## What a person had to supply

* We selected the repository, dates, release roles and fixture rule.
  We extracted the relevant lines from the opening report. The model received
  neither a diff nor a maintainer comment.
* We supplied the [reader vocabulary](request.json), section roles,
  version correspondence, acceptance policy and both kinds of request.
  The test directory supplied the fixture's parser and construct. We
  checked for a plural marker and relied on Prettier to parse the file.
* The model chose among those labels once. No one repaired the
  reading or the transfers after seeing the new input. The scorer
  uses the [reserved test](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/tests/format/angular/icu-expression/__snapshots__/jsfmt.spec.js.snap#L24-L53)
  and independent executions. The [freeze record](REPLAY.md#freeze-order)
  separates those stages.

## Decision

Keep ordinary structured transfer as the practical baseline. Checked
transport prevented no additional error on this issue. It provides
an inspectable certificate for the assumptions and chosen field action.

The new information was a particular test input and its concrete
assertion. The predicate vocabulary was fixed in advance. This result
leaves open whether the same reading can support a later field outside
that vocabulary, and how to infer the version correspondence. The
issue is public and predates Qwen. We cannot rule out prior exposure
during model training. One example gives no estimate of general accuracy.

[Project assessment and next test](../../ROADMAP.md#current-experiment)
