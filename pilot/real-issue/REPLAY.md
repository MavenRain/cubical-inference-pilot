# Replay the real issue study

Use the [pinned Errand compiler](../../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. Run commands from the `pilot/` directory. Neither replay makes
a model call, reads GitHub or changes the saved evidence.

## Offline verification

```text
langc run issue-verify.lang verify
```

A successful run prints

```json
{"falseClaimsRejected":12,"frozenFiles":19,"liveReleases":0,"predictionSteps":8,"proofModes":2,"scoresReproduced":true}
```

This checks the frozen files, regenerates eight outputs, checks the
[positive witness](witness.rzk), rejects six false claims in each Rzk
mode and scores the original captures. Each rejection needs the
expected definition, file, checker-specific mismatch and exit code.
A crash, timeout or missing tool fails verification.

## Run the three releases

The live replay also requires Node and the three packages in the
[lockfile](runtime/package-lock.json). We used Node 23.10.0 and npm
11.11.0. In a fresh checkout install the packages once. This step
may contact npm if they are absent from the local cache.

```text
npm ci --ignore-scripts --no-audit --no-fund --prefix real-issue/runtime
langc run issue-verify.lang live
```

With a populated cache, add `--offline` to the install. The live
receipt has `"liveReleases":3`. The [runner](../issue-run.lang) checks
each CLI's version and passes the complete HTML on stdin. Flags disable
project configuration, editor settings and color. The [captures](runs.json)
include argv, version, stdin digest, exit code and both streams. Live
replay requires exact reproduction, including the error text. For
diagnosis, `langc run issue-run.lang observe` prints the new captures.

## Freeze order

The original commits provide an audit trail. Rebuilding the outputs
today verifies consistency. The release roles and protocol are human
decisions. Hashes alone cannot prove blindness.

1. `bf11acb` fixed the [protocol](PROTOCOL.md), [opening excerpt](report.txt),
   [request](request.json), version assignments and package lock.
2. `1d10df1` saved the [reply](reply.json), [reading](reading.json),
   [typed view](reading.rzk) and both methods before downloading the
   chosen HTML file. The single request used
   `qwen3:4b-instruct-2507-q4_K_M` (local ID `0edcdef34593`),
   temperature zero and seed 15650. It used 195 prompt tokens and
   produced 47 tokens. No other reply was sampled.
3. `06fbe12` bound the [two concrete requests](source.json) to the
   attachment and saved [both answers](answers.json). The input was
   known at this point. The assertion types had been declared up front.
4. Only then did we retrieve the harness and expected output and run
   the releases. After the first run we tightened error classification
   to require an explicit stdin syntax error. The original captures
   and the scores remained byte-identical. The reading and proposal
   code remained frozen.

## What each stage reads

| Arguments after `langc run` | Output |
| --- | --- |
| `issue-reading.lang freeze` | [Reading](reading.json) from saved excerpt, request, reply and provenance |
| `issue-proof.lang save` | [Desk and path](reading.rzk) from the reading alone |
| `issue-transfer.lang source` | [Requests](source.json) from the new HTML and predeclared checks |
| `issue-transfer.lang propose` | [Ordinary decisions](ordinary.json) from the reading and requests |
| `issue-proof.lang freeze` | [Rzk requests](requests.rzk) from the HTML and requests |
| `issue-proof.lang nbe` | [Computed decisions](normal-forms.txt) from the two Rzk files and proof library |
| `issue-proof.lang classic` | [Identical transcript](normal-forms.txt) under the other checker |
| `issue-proof.lang compare` | [Paired answers](answers.json) after validating the ordinary output and parsing the transcript |
| `issue-run.lang observe` | [Three executions](runs.json) from the HTML and pinned releases |
| `issue-grade.lang measure` | [Scores](results.json) from the answers, HTML, harness, snapshot and captures |

The grader constructs the expected version, parser, input digest and
property independently of the reader. It checks that the snapshot's
input matches the exact fixture. It removes the Jest wrapper and its
section separators, preserving the output's last line feed. A missing
answer cannot count as the explicit JSON null used for a hold.

## Upstream material

[Prettier PR 15777](https://github.com/prettier/prettier/pull/15777) links the [report](https://github.com/prettier/prettier/issues/15650) to
commit `153ffd510482e7ec286d96d0e760a9f0012a1586`. We checked the fetched byte counts and
Git blob IDs against that commit. The snapshot excerpt is lines 24
through 53 of the linked file. The blob ID below is for the whole
upstream snapshot.

| Upstream | Local copy | Upstream blob |
| --- | --- | --- |
| [HTML](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/tests/format/angular/icu-expression/basic-plural-02.html) | [Input](basic-plural-02.html) | `ce3d949adaffe7e211526b5bcde08115f70acb0e` |
| [Harness](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/tests/format/angular/icu-expression/jsfmt.spec.js) | [Text](upstream/spec.txt) | `c67dba8b412e691a6d82b7880553579d9b5a1f32` |
| [Snapshot](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/tests/format/angular/icu-expression/__snapshots__/jsfmt.spec.js.snap#L24-L53) | [Selected test](upstream/expected.snap) | `b80c3ad4effda65acafcbc2369ba64e4ef88c701` |
| [License](https://github.com/prettier/prettier/blob/153ffd510482e7ec286d96d0e760a9f0012a1586/LICENSE) | [MIT license](upstream/LICENSE) | `5767e34d30ab78796220f9492726dd2f677d4166` |

The HTML, harness and snapshot are from Prettier, copyright James Long
and contributors. See the [upstream license](upstream/LICENSE).

[Study and limitations](README.md)
