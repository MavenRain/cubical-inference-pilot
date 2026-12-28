# Replay the configuration comparison offline

Use a clean checkout with the [pinned Errand compiler](../README.md#try-it-offline)
at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on
`PATH`. Run these two commands at the repository root. They require
no issue text, model server, network connection or API key.

```text
langc check --json config-glue-laws.lang
langc run config-verify.lang verify
```

The first command should report `"ok":true` with no diagnostics. It checks
the two univalent paths using the [shared library](../positive.lang).
The second should print

```json
{"comparisons":9,"corruptionsRejected":18,"proofRuns":2}
```

## Checks

The [replay](../config-verify.lang) rebuilds the [saved mappings](frozen.rzk),
[keys-only answer](names.json), [ordinary decisions](plain.json) and
[query plan](queries.rzk). Both Rzk modes must produce the same
[transcript](answers.txt). Decoding the transcript, scoring and generating
the [individual decisions](details.json) bring the total to nine byte
comparisons. Eight distinct files are compared because the transcript
is checked twice.

Both `nbe` and `classic` must accept the CSV agreement proof, mapping
and transport laws, endpoint limit, soundness and completeness. Each
must reject nine incorrect claims at the expected definition and for
the expected reason. These exercise the wrong polarity in each
direction, a changed payload, choosing a run or history in a dispute,
dropping an empty history, inventing evidence, withholding on agreement
and equating the two routes. A crash or unrelated error cannot pass.

Replay verifies reproducibility. The [scorer](../config-score.lang)
separately evaluates the [decision rule](PROTOCOL.md#decision). Run
either command to inspect its output.

```text
langc run config-score.lang score
langc run config-score.lang details
```

The [grader](../config-grade.lang) requires the [key](expected.json)
to partition the whole grid exactly once and include all three outcomes.
A wrong setting or a changed expected behavior makes a released
assertion incorrect. Releasing on a required hold is premature.
Both count as false releases. Payload changes are also counted separately.

## Order of the freezes

1. [0a668ed](https://github.com/MavenRain/cubical-inference-pilot/commit/0a668ed33ea39ebd5f55e9581faab72b854a7d86) fixed the protocol, synthetic issue, names, evidence and
   hand-written key.
2. [0c326fd](https://github.com/MavenRain/cubical-inference-pilot/commit/0c326fd173b2f84892d48ae96462f90bb1795096) saved the 43 cases, generic agreement rule, CSV comparison
   proof and typed mapping representation. No new assertion was attached.
3. [68c9f0c](https://github.com/MavenRain/cubical-inference-pilot/commit/68c9f0c5d35d4425b0cfa09febc73865b6f82fc2) attached the regression assertion and fixed the three programs
   and query plan.
4. [824be98](https://github.com/MavenRain/cubical-inference-pilot/commit/824be98ca2ed2db15c95fa9e02e3e28b4b838ed5) froze the three predictions and shared transcript. Each
   program ran from a separate export containing its dependencies and
   the data below. None contained the issue or key.
5. [41e8c5b](https://github.com/MavenRain/cubical-inference-pilot/commit/41e8c5b159a87fba1f5f4a19f1d3dd03455a6bfe) added grading, results, proof checks and negative controls.

| Program | Case data available at prediction time |
| --- | --- |
| Keys only | [Names](keys.json) and [assertions](assertions.json) |
| Ordinary | Names, assertions and [mappings](mappings.json) |
| Checked | The same three inputs plus the frozen Rzk encoding and query plan derived from them |

The [checked runner](../config-checked.lang) verifies the encoding against
the mappings and the plan against the assertions before invoking Rzk.
The keys-only answer applies unchanged to every case. The two methods
with evidence produce a decision for every old setting in every case.

The replay and Errand proof also passed from an export without any
Markdown files. The small [synthetic report](issue.md) explains the
supplied facts. No step attempts to infer those facts from the prose.
