# Replay the frozen reader study

From a clean checkout, use [the pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`), Rzk 0.11.5 and the
SQLite CLI with JSON, ordered aggregates and math functions on `PATH`.
From the repository root run

```text
langc run notes-verify.lang verify
```

The [verifier](../notes-verify.lang) should print

```json
{"comparisons":20,"corruptionsRejected":16,"proofRuns":2}
```

A successful replay reproduces the **failed** [M5 decision](results.json).
Replay uses the saved [model attempts](replies.jsonl) and [M4 vectors](../reuse/nomic.json).
It runs offline and makes no model calls. It does not establish the
origin of a saved response or guarantee an identical future generation.
Use the [M4 replay](../reuse/REPLAY.md) to verify the supplied baseline.

## Order of the measured run

| Commit | What was fixed |
| --- | --- |
| `c90c63a` | [M4 bank and original comparison](../reuse/README.md) |
| `d2f961b` | [Protocol](PROTOCOL.md), [shuffled facts](facts.txt), [brief](brief.txt), [schema](../notes-reading.lang), [prompt](prompt.txt), reader, ranking and decision rule |
| `e0c236d` | [Independent notes](comments.json) and [requests](requests.json) |
| `5381c65` | [First attempts](replies.jsonl), [decoded profiles](readings.json) and [histories](frozen.rzk) |
| `b4fbebf` | Candidate decisions, nominations and [released predictions](predictions.json) |
| `fcff0ad` | [Scoring](results.json), [individual decisions](details.json), [reading errors](fidelity.json), [candidate errors](audit.json) and offline checks |

The writer had no project or conversation history. The writer received
only the brief and individual facts. The local reader received one
unlabelled note per request with the same prompt. It used
`qwen3:4b-instruct-2507-q4_K_M` (installed ID `0edcdef34593`), JSON mode,
temperature 0, seed 11, 4096 context tokens and a 448 token output limit.
The first request, A, reached the 90 second timeout. It remains in
the log as a consumed attempt. The other 23 yielded replies.

The live export contained only program sources, the prompt, comments
and exact requests. We added the [link index](links.json) after decoding.
All histories were frozen before the late assertions entered prediction.
The predictor exports omitted the supplied readings, the mappings behind
them, the answer key and M4 predictions. These files were available to
the separate preparation and scoring steps.

* Cosine used the frozen matrix alone. Ordinary lookup and Rzk started
  from the same [inferred profiles](readings.json), links, [key names](../config/keys.json)
  and [late requests](../reuse/requests.json). Rzk also used the frozen
  declarations. Each evidence method computed its candidate decisions
  before taking the matrix for ranking.
* A separate release step received the [cosine](by-cosine.json),
  [ordinary](by-ordinary.json) and [checked](by-checked.json) nominations
  and the [checked candidate table](checked.json). It released only the
  nominated candidate's result.
* After prediction, the pinned compiler refused to serialize a tuple
  of three function values in the summary. The reporting code now
  applies each selector directly. The [serialization law](../notes-decision-laws.lang)
  proves equality to the frozen expression as a function of both reviews.
  No request, reading, prediction, label or pass criterion changed.

## What gets checked

The 20 byte comparisons cover five preparation and reading outputs,
six candidate outputs including both evaluator traces, five matrix,
ranking and release outputs, and four scoring and audit outputs.
The [reference](reference.json) is reconstructed from supplied M4
readings. It is used only to audit the comments and inferred profiles.

The two Rzk modes check the [withholding theorem](withhold.rzk),
[missing evidence cases](withhold-laws.rzk), [candidate terms](candidates.rzk)
and [worked examples](examples.rzk). Both modes compute all 48
[queries](queries.rzk) against the same [trace](answers.txt). The
withholding theorem covers any payload and histories for which no
setting is supported throughout. It assumes the histories it is given.
It does not establish that a sentence was read correctly.

Each mode must reject all eight attempted equalities. The exact
definition, location and expected mismatch must appear in the
diagnostics. A missing file or a parser error fails verification.

* [Use the timed-out note](use-timeout.rzk.fail) or
  [borrow support from the other profile](borrow-local.rzk.fail).
* [Skip an empty history](skip-empty.rzk.fail), [ignore a dissenting
  run](ignore-run.rzk.fail) or [ignore a dissenting history](ignore-history.rzk.fail).
* [Keep a reversed flag](copy-flag.rzk.fail) or
  [change the payload](change-payload.rzk.fail).
* [Substitute the manual answer](substitute-key.rzk.fail) for a result
  that follows from a mistaken reading. Correcting that result requires
  changing the evidence.

The [reader laws](../notes-reading-laws.lang), [archive laws](../notes-archive-laws.lang),
[scope tests](../notes-input-laws.lang), [fidelity tests](../notes-fidelity-laws.lang)
and [independent replay tests](../notes-audit-laws.lang) can also be
checked individually with `langc check --json` followed by the file name.
