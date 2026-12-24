# Reproduce the M2 experiments

## Verify every score offline

Start at the repository root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. No model server is required for replay or scoring.

```sh
langc run synthesis-study.lang verify
```

This [verifier](../synthesis-study.lang) runs 21 scoring commands over the [seven batches](README.md#data). Each command rebuilds the proposed paths and checks them. The verifier requires a clean exit and an exact match to the corresponding saved report before summing its counts. Its output should match [summary.json](results/summary.json). A scoring command reports checker failures as observations. Check `checkerFailures`, `incorrectTransfers`, `missingTransfers` and `checkedWrongReading` alongside decision accuracy.

If verification stops, the error suffix identifies the batch and method. `replay-mismatch` means a clean run returned different bytes. `replay-failed`, `replay-timeout` and `replay-output-cap` mean the scoring command did not finish cleanly. No partial totals are printed. Run the indicated score directly to investigate. Each proof checker has a 15-second limit. The outer command allows up to 13 minutes per report to cover two methods, 12 pairs and two checks per pair.

## Inspect one example

The first command reads single-sentence replies and validates the proposed alignments. The second returns standalone proof sources under `errand` and `rzk` for one checked case. Neither command reads any reference labels.

```sh
langc run synthesis-isolated.lang replay frames/hiring.json synthesis/questions/smoke.json synthesis/sentences/smoke.json
langc run synthesis-isolated.lang bundle frames/delivery.json synthesis/questions/delivery.json synthesis/sentences/delivery.json D07
```

[D07](results/planned-D07.json) carries a parcel's tracking number while refusing its trip receipt. Try the following commands to inspect three cases where well-typed results rely on inaccurate inputs.

```sh
langc run synthesis.lang bundle frames/hiring.json synthesis/questions/smoke.json synthesis/replies/smoke.json S03
langc run synthesis-names.lang bundle frames/hiring.json synthesis/questions/hiring.json synthesis/replies/hiring.json H03
langc run synthesis-isolated.lang bundle frames/delivery.json synthesis/questions/delivery-check.json synthesis/sentences/delivery-check.json D25
```

In [S03](results/considered.json) the final refusal is correct despite a wrong source status. In [H03](results/false-grant-H03.json) a role mistake permits an incorrect transfer. In [D25](results/false-grant-D25.json) it permits two. The `synthesis-names.lang` replay and bundle commands derive both order and map. The original `synthesis.lang` command rejects the proposed correspondence for S01. A rejected case produces no proof bundle.

## Compare methods

For a new batch, supply a [declaration](../frames/README.md#write-a-declaration) and a [question file](questions/smoke.json). Use a declaration with named states and one distinct person per role, mentioned once per sentence. Each batch holds 1 to 12 pairs. Names are single tokens. A possessive ending may follow a name. Each sentence carries its text, a key object, a null or bounded interval, and a field object. Matching names alone cannot establish event identity. The caller supplies that evidence.

Run the following commands to see the supplied control, original proposal and two deterministic alternatives. The [paired replies](replies/) contain both sentences in each prompt.

```sh
langc run synthesis.lang control frames/hiring.json synthesis/questions/smoke.json synthesis/labels/smoke.json
langc run synthesis.lang replay frames/hiring.json synthesis/questions/smoke.json synthesis/replies/smoke.json
langc run synthesis.lang score frames/hiring.json synthesis/questions/smoke.json synthesis/replies/smoke.json synthesis/labels/smoke.json
langc run synthesis-names.lang score frames/hiring.json synthesis/questions/smoke.json synthesis/replies/smoke.json synthesis/labels/smoke.json
```

The [single-sentence recordings](sentences/) contain one entry per distinct prompt in first-occurrence order. The isolated score also measures agreement with the paired method that derives order and map. Use `agree` for decisions without labels and `confirmed` for a proof subject to the same agreement requirement.

```sh
langc run synthesis-isolated.lang score frames/hiring.json synthesis/questions/smoke.json synthesis/sentences/smoke.json synthesis/replies/smoke.json synthesis/labels/smoke.json
langc run synthesis-isolated.lang agree frames/hiring.json synthesis/questions/smoke.json synthesis/sentences/smoke.json synthesis/replies/smoke.json
langc run synthesis-isolated.lang confirmed frames/hiring.json synthesis/questions/smoke.json synthesis/sentences/smoke.json synthesis/replies/smoke.json S01
```

## Tests and live capture

These command-line suites run offline. The [hand-written test fixtures](tests/) include malformed text, a bad map and a false grant. None is counted as a model observation.

```sh
langc run synthesis-tests.lang checks
langc run synthesis-names-tests.lang checks
langc run synthesis-isolated-tests.lang checks
```

Only the two `capture` entries send requests. They require the [recorded model tag](PROTOCOL.md#freeze-before-generation) and shared Ollama service at `127.0.0.1:11434`. Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for running `llama-server` processes first. Defer when another model is loaded, a worker is stopping or the state is unclear. The [shared guard](../local-model.lang) checks again before each request and never starts a server.

```sh
langc run synthesis.lang capture frames/hiring.json synthesis/questions/smoke.json
langc run synthesis-isolated.lang capture frames/hiring.json synthesis/questions/smoke.json
```

Save stdout to **new** files and substitute those filenames in the replay commands. The paired and isolated schemas are distinct. Each stores the exact system message, options, response format, user prompts and unedited reply strings. Replay checks the settings and recomputed prompts. It cannot authenticate who produced the replies. New generations can vary even with fixed settings.
