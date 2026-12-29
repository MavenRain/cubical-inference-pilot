# Reproduce the Ruff comparison

## Isolation check

We also replayed the information boundaries from Git exports. In the first export, the original reader code and four downloaded documents rebuilt the seven entries and prompt. Adding just the recorded reply then rebuilt the mapping. In the second export the study directory initially contained only `mapping.json`, `input.txt`, `transfer.rzk` and `transfer-laws.rzk`. With the Errand code and `tickets/view.rzk` available, the seven steps starting at `option-transfer.lang freeze` reproduced all plans, proof files, normal forms and decisions byte for byte. Neither export included the test excerpts, known answers or recorded runs as inputs.

Run from the repository root with [Errand](../README.md#try-it-offline) at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`. Both modes reuse the frozen Qwen reply. Neither contacts Ollama or GitHub.

## Offline

```text
langc run option-verify.lang verify
```

The [verifier](../option-verify.lang) checks 26 frozen inputs, reruns nine steps and grades the archived Ruff output. Both Rzk checkers must accept the positive witness and reject ten specific false claims apiece. Verification requires the expected failed definition, file, exit status and unification diagnostic. A parse error, crash or incomplete proof run fails verification. The expected summary includes `falseClaimsRejected=20`, `scoresReproduced=true` and `liveReleases=0`.

## Run the two binaries

Start in a fresh checkout or with empty target directories. Install the [0.1.15](https://pypi.org/project/ruff/0.1.15/#files) and [0.5.0](https://pypi.org/project/ruff/0.5.0/#files) wheels separately. The requirement files allow pinned macOS and Linux wheels for x86-64 and arm64. These results were recorded on macOS arm64.

```text
pip3 install --only-binary=:all: --require-hashes --no-deps --no-compile --target option-map/runtime/before -r option-map/before.txt
pip3 install --only-binary=:all: --require-hashes --no-deps --no-compile --target option-map/runtime/after -r option-map/after.txt
langc run option-verify.lang live
```

Live replay also checks the reported versions, runs ten lint commands and requires the [capture](runs.json) byte for byte. It should report `liveReleases=2`. To inspect platform differences, `langc run option-run.lang observe` prints a fresh capture without overwriting the archive. The [runner](../option-run.lang) uses the two explicit executable paths with `env -i`, `LC_ALL=C`, `NO_COLOR=1` and `RAYON_NUM_THREADS=1`. Every invocation accepts stdin, disables cache and ignores project configuration. The table records logical argv with `ruff` as the program. The upstream example is the five bytes `l = 1` without a trailing newline.

## Freeze order

The commit sequence records what was fixed at each boundary. The investigator knew the migration proposal when choosing the case. The upstream test bodies and both release runs were reserved until the third commit.

| Local Git revision | What it fixes |
| --- | --- |
| `2f6ab3254c1b` | Protocol, versions, documentation extractor, grounding rules and exact [request](request.json) |
| `592f33a65a27` | One [reply](reply.json) and [mapping](mapping.json), before the new input |
| `9a45ff7c76ce` | [Fixture](input.txt), ordinary and literal plans, proof program, [normal forms](normal-forms.txt) and all [answers](answers.json) |
| Subsequent comparison | [Reserved sources](reference.json), [executions](runs.json), [results](results.json) and adversarial checks |

The single call used Ollama `/api/chat`, model `qwen3:4b-instruct-2507-q4_K_M` (local ID `0edcdef34593`), temperature 0, seed 7350, 4,096 context tokens and a 160-token reply limit. Ollama reported 845 prompt tokens and 30 generated tokens. Replay checks the request and reinterprets the saved response. It makes no determinism assumption about another inference.

## Inspect a step

Prefix these arguments with `langc run`. Each prints a result and leaves the saved artifact alone.

| Arguments | Saved comparison |
| --- | --- |
| `option-reader.lang prepare` | [Prompt and constrained response format](request.json) |
| `option-reader.lang freeze` | [Cited pair](mapping.json) |
| `option-transfer.lang freeze` | [Literal and ordinary plans](baselines.json) |
| `option-proof.lang alphabet` | [Typed token names](terms.rzk) |
| `option-proof.lang save` | [Saved correspondence](mapping.rzk) |
| `option-proof.lang freeze` | [New requests](requests.rzk) |
| `option-proof.lang nbe` and `option-proof.lang classic` | [Computed decisions](normal-forms.txt) |
| `option-proof.lang compare` | [Combined proposals](answers.json) |
| `option-grade.lang measure` | [Scores from the captures](results.json) |

## Rebuild the evidence packet

The offline replay starts at the pinned [seven cards](evidence.json). To audit extraction too, place these unmodified files under `option-map/materials/`. Run `langc run option-docs.lang extract` and compare stdout with `option-map/evidence.json`. The extractor verifies all four file hashes before selecting help spans. It folds line wrapping into spaces and joins on the long flag without its leading dashes. A missing schema description becomes an empty string.

| Local filename | Raw file at the exact release commit |
| --- | --- |
| `before.md` | [docs/configuration.md at v0.1.15](https://raw.githubusercontent.com/astral-sh/ruff/a7755d7a8df9a4fdcf3ef1a819be374ecb2fd384/docs/configuration.md) |
| `before.json` | [ruff.schema.json at v0.1.15](https://raw.githubusercontent.com/astral-sh/ruff/a7755d7a8df9a4fdcf3ef1a819be374ecb2fd384/ruff.schema.json) |
| `after.md` | [docs/configuration.md at 0.5.0](https://raw.githubusercontent.com/astral-sh/ruff/244b923f615c2c162278fc0e06051853614760f3/docs/configuration.md) |
| `after.json` | [ruff.schema.json at 0.5.0](https://raw.githubusercontent.com/astral-sh/ruff/244b923f615c2c162278fc0e06051853614760f3/ruff.schema.json) |

[Provenance](provenance.json) records release tags, revisions, paths, Git blob IDs and SHA-256 values. [Reference metadata](reference.json) also records the four excerpts and their original line ranges. The additional lint test file was inspected for relevant cases and contributed no excerpt. Ruff documentation and regression excerpts are reproduced under [Ruff's MIT license](LICENSE.ruff).
