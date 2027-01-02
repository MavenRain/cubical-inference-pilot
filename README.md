# Cubical inference pilot

**Can a GitHub issue tell us which regression check to reuse?** This pilot turns a frozen reading of one real report into a dependent path (`PathP`) and applies it to a file the reader never saw.

[Run the example](#try-it-offline) · [See the witness](pilot/real-issue/witness.rzk) · [Project assessment](ROADMAP.md) · [Research archive](ARCHIVE.md)

## One issue, two decisions

[Prettier #15650](https://github.com/prettier/prettier/issues/15650) reports a syntax error in an Angular template. We saved the reading of that report before obtaining a different [template](pilot/real-issue/basic-plural-02.html) from the maintainers' regression suite. We asked what should carry from Prettier 3.0.3 to 3.2.0.

| Requested check on the new file | Ordinary code | Checked transport | What the executables did |
| --- | --- | --- | --- |
| Accept the template with the Angular parser | Transfer | Transfer | 3.0.3 and 3.2.0 accepted it. The reported version, 3.1.0, failed. |
| Produce the same bytes as 3.0.3 | Withhold | Withhold | The outputs differed. The report supplied no byte-preservation requirement. |

The [saved decisions](pilot/real-issue/answers.json) predate the [execution results](pilot/real-issue/runs.json). The [study](pilot/real-issue/README.md) records what people supplied and what the model inferred.

## Try it offline

Use [Errand `langc` at `2d780b6`](https://github.com/MavenRain/errand-lang/blob/2d780b6979a82f694330d180a5b9863e51c69ec1/README.md#building-the-compiler) and Rzk 0.11.5 on `PATH`. From a checkout of this branch, run

```text
cd pilot
langc run issue-verify.lang verify
```

Expect `scoresReproduced` to be true and `falseClaimsRejected` to be 12. The verifier checks the archived inputs, regenerates the predictions, and tests six false claims in each of two checker modes. It uses a saved model reply. No model service, network or package installation is needed for this replay once the two tools are available.

To see the typed reading and the computed answers separately, stay in `pilot/` and run

```text
langc run issue-proof.lang save
langc run issue-proof.lang nbe
```

See [replay instructions](pilot/real-issue/REPLAY.md) for the optional run against all three Prettier versions.

## What the path proves

1. Frozen Qwen selected labels for an [excerpt](pilot/real-issue/report.txt). The [reader](pilot/issue-reading.lang) validates the reply against a fixed vocabulary. The report presents input, observation, then expectation.
2. The [encoder](pilot/issue-proof.lang) emits a [typed record](pilot/real-issue/reading.rzk) containing `sweep toe teo`. That [path](pilot/tickets/view.rzk) takes the reported layout to input, expectation, observation. Its endpoints describe **presentations of the fields**.
3. A [dependent lift](pilot/tickets/lift.rzk) carries a new request along that path. The [transfer rule](pilot/real-issue/transfer.rzk) checks the release, parser, construct and requested property. The [witness](pilot/real-issue/witness.rzk) checks preservation of the request and the two concrete decisions.

The proof checks the consequences of a reading. A mistaken reading can typecheck. People chose the vocabulary, release mapping and rules for reuse. This checkout reproduces one case. A general encoder for unfamiliar issue text and an accuracy advantage over ordinary structured transfer remain open.
