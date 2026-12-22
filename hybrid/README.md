# Hybrid vector-to-path retrieval

A query can be close to the wrong delivery. Here one frozen embedding ranks the stored sentences, then the path construction checks which **fields** can move from a candidate to the query. No model is trained or edited.

With supplied roles, checking the four nearest sentences recovered **97 of 112** answerable fields, up from 68 with one candidate. With frozen Qwen assigning query roles, it recovered **92 of 112**. Both runs refused all 80 unanswerable requests. An exhaustive field scan recovered more answers and was faster before proof checking on this bank.

## One query, two kinds of evidence

> Vera received the violin sent by Hazel via courier Amir.

For `Q-1101` the query carries parcel `CRANE/P-111`, event `EV-111`, its time window and completed status. It contains no reference values. Inspect [the records](labeled.json) and [the checked result](checked.json).

| Candidate in order | Cosine | Tracking | Receipt |
|---|---:|---|---|
| `D-11F` | 0.913655283 | `T-111` | Different occurrence |
| `D-11A` | 0.909888640 | `T-111` | `R-111` |
| `D-11B` | 0.909888640 | Different parcel | Different parcel |
| `D-11C` | 0.909888640 | Different parcel | Different parcel |

The nearest sentence describes the same parcel on another day. Two sources support tracking, one supports the receipt. The three witnesses count as two answers. In each witness the role path aligns the participants, `indexPath` relates the field indices, and the dependent path `transfer` carries the reference from source to query. The programs check the transformation given the roles and evidence. They cannot establish that a shipment occurred or that the supplied reference is true.

Open the [exported receipt witness](Q-1101-receipt.rzk#L103-L127) to see the Dedekind version. Here `index-path` is constant because the occurrence keys agree exactly. The role presentation changes along the interval. Rzk checks both components together in `transfer`. The dual replay checks this file byte for byte against a fresh export.

```sh
rzk typecheck hybrid/Q-1101-receipt.rzk
```

## What the experiment tested

The [earlier diagnostic](../benchmark/README.md#exploratory-shortlist) motivated the fixed budget of four. We wrote the [protocol](PROTOCOL.md) before collecting these vectors and replies. We did not tune a threshold, widen the shortlist on misses or train on the answers.

* The [new bank](../hybrid-bank.lang) has six groups of eight stored deliveries and sixteen queries, with names disjoint from the earlier bank. Three groups deliberately reuse the same sentence for five deliveries. Cases include swapped roles, changed parcels, repeated events, shifted windows, absent evidence, planned and cancelled deliveries, corroboration and disagreement.
* Each query asks for tracking and a receipt. The [independent key](key.json) specifies 68 tracking values and 44 receipts. Of the other 80 requests, eight are disputed and 72 lack a valid transfer. The [key generator](../hybrid-gold.lang) has no access to the ranking. The retrieval entry points never read the key.
* [Nomic](nomic.json) sees only `search_document: ` or `search_query: ` followed by sentence text. The same 144 vectors of dimension 768 serve both fields and both experiments. The [cosine calculation](../benchmark/cosine.sql) scores every source against every query. The [ranker](../hybrid-rank.lang) orders scores rounded to billionths, breaking ties by source order.
* Each field needs matching sender, courier, recipient, carrier and parcel ID. A receipt also needs the same event ID, exact interval and completed status on both sides. Tracking follows the parcel even when the delivery status changes.
* The [dispute index](../hybrid-index.lang) checks the entire source catalog once per run. A key with different reference values blocks that field. This index can veto an answer but cannot supply one. At most four candidates per query can supply a value. The [exhaustive control](../hybrid-eval.lang) checks the sources directly without using the index.

## Results

Each row scores 192 decisions. A false transfer is a wrong value on an answerable request or any transfer on an unanswerable one. A miss is a refusal on an answerable request. Recall divides correct transfers by 112. All counts include abstentions.

| Roles | Method | Correct tracking | Correct receipts | Correct total | False transfers | Misses | Correct refusals | Recall |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Ignored | Copy nearest | 45 | 23 | 68 | 124 | 0 | 0 | 60.7% |
| Supplied | Screen nearest | 45 | 23 | 68 | 0 | 44 | 80 | 60.7% |
| Supplied | **Screen four** | 59 | 38 | **97** | 0 | 15 | 80 | **86.6%** |
| Supplied | Scan all | 68 | 44 | 112 | 0 | 0 | 80 | 100% |
| Qwen | Screen nearest | 44 | 21 | 65 | 0 | 47 | 80 | 58.0% |
| Qwen | **Screen four** | 56 | 36 | **92** | 0 | 20 | 80 | **82.1%** |
| Qwen | Scan all | 62 | 42 | 104 | 0 | 8 | 80 | 92.9% |

The unconditional baseline ignores roles in both reports. Its 124 errors comprise 44 wrong values and 80 transfers on negatives. [Supplied-role results](results.json) and [Qwen results](qwen-results.json) include scores by field and every prediction. Keys ending in `Bp` use basis points. These reports compare selection policies. Errand and Rzk separately checked every source used in [the four-candidate run](checked.json) and [its Qwen replay](qwen-checked.json), 108 and 103 transfers respectively.

### Where the answers went

**Shortlist misses.** With supplied roles, the first eligible source for 12 missed requests ranked fifth, two ranked sixth and one ranked seventh. In `Q-1105`, documents A through E have identical text and cosine. Source order keeps A through D. Only E has the requested parcel. Both fields are refused. A wider vector search would still need a way to handle tied descriptions in larger groups.

**Hidden disagreements.** All eight disputes split across the shortlist boundary. For `Q-1102` the matching document `D-11B` ranks second. `D-11H` ranks eighth and disagrees on the receipt. The receipt is blocked and tracking survives. A shortlist-only check would have missed the disagreement.

**Role extraction.** [The blind bank](blind.json) omits query roles. The [Qwen transcript](qwen.json) has 96 first replies and 91 cyclic name checks. Five assignments were unresolved and two failed confirmation. The 89 confirmed assignments all matched the supplied labels. Qwen confirmed the participants of all six planned deliveries and one cancelled delivery. Independent status evidence still blocks a receipt. Of the 20 missed answers, eight were unavailable after role abstention and twelve were outside the shortlist for a bound query. One disputed field was refused at role extraction, leaving seven explicit conflict flags.

These are synthetic cases from one template family. They test the budget and field policy under controlled evidence. Neither the observed error count nor the recall is an estimate for open-ended text.

## Time and work

The [phase timer](../hybrid-time.lang) uses a monotonic clock. These are medians of three local policy runs per column, in milliseconds for the entire bank, from [the raw measurements](timings.json). Each run starts after reading the bank and establishing the role bindings. It also times a separate exhaustive control. Startup, live inference and printing the result are outside these phases.

| Phase | Supplied | Qwen replay |
|---|---:|---:|
| Read and validate the frozen response, start SQLite, compute 4,608 cosines | 2,675.1 | 2,578.1 |
| Select four candidates per query | 87.6 | 86.3 |
| Index 96 source fields for disputes | 1.4 | 1.4 |
| Check candidate fields | 88.1 | 80.3 |
| **Hybrid before proofs**, median of per-run sums | **2,853.3** | **2,746.7** |
| **Exhaustive field scan alone** | **548.0** | **505.6** |

For supplied roles the shortlist reduces the maximum candidate-field checks from 9,216 to 768. With 89 bound queries those ceilings are 8,544 and 712. A dispute can short-circuit individual checks. The hybrid still scores all 3,538,944 coordinate products and reads the whole catalog for conflicts. At this scale an exhaustive field scan is the simpler choice when the full catalog already has structured evidence.

In one additional dual run per column the verification phase took 42.59 s and 38.55 s, respectively. This includes worker startup, reconstruction, both proof checks and matching the replies. The complete `dual` commands took 49.51 s and 42.58 s in separate wall-clock runs. The exhaustive control measures eligibility only. No end-to-end speedup over a proof-checked exhaustive system was measured.

## Run offline

From the repository root, use [Errand](https://github.com/MavenRain/errand-lang/tree/2d780b6979a82f694330d180a5b9863e51c69ec1) as `langc` on `PATH` and SQLite with JSON functions, ordered aggregates and `sqrt`. This run used SQLite 3.51.0. For dual checks put `rzk` on `PATH` as well. The [guide](../GUIDE.md#obtaining-a-dedekind-witness) covers Rzk 0.11.5.

```sh
langc run hybrid.lang inspect hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid.lang search hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid.lang dual hybrid/blind.json hybrid/nomic.json hybrid/seal.json hybrid/qwen.json
langc run hybrid.lang exportProofs Q-1101 hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
```

Each command prints one JSON object. `inspect` selects eligible sources without calling a checker. `search` checks each transfer with Errand. `dual` adds Rzk. The outer `verification` records the mode, while the nested transfer summaries use the existing Errand schema. `exportProofs` rechecks the selected query in both systems and includes the two programs for each match in `witnesses`. Failure to verify a selected source stops the command before any result is written. A query with no admissible transfer has no witnesses.

| Field status | Meaning |
|---|---|
| `eligible` | Policy inspection found at least one source. |
| `transferred` | Every reported source passed the requested checkers. |
| `unbound` | Query roles were unresolved or disagreed. See `roleError`. |
| `conflict` | The catalog disagrees on this field for the matched key. |
| `no-match` | No shortlisted source supports this field. Another source may still exist. |

The [parent](../hybrid-certify.lang) sends groups of at most 16 proposed transfers to a local [Errand worker](../hybrid-check.lang) to bound checker memory. Each job contains the query, source and field. The worker reconstructs the transfer, checks its proof and returns the mode and a digest over the ordered query IDs, source IDs and checked summaries. The parent accepts only the expected reply with clean exit and empty stderr. This detects mismatches between processes. It assumes a trusted local toolchain and workspace.

To reproduce the comparison, phase measurements and tests, run the commands below. Adding `hybrid/qwen.json` after the three input paths enables replay. Use `hybrid/blind.json` for that comparison.

```sh
langc run hybrid-report.lang compare hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid-report.lang compare hybrid/blind.json hybrid/nomic.json hybrid/seal.json hybrid/qwen.json
langc run hybrid-time.lang measure hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid-time.lang measureDual hybrid/blind.json hybrid/nomic.json hybrid/seal.json hybrid/qwen.json
langc check --json hybrid-laws.lang
langc run hybrid-tests.lang checks
langc run hybrid-tests.lang replay
langc run hybrid-tests.lang dual
```

`checks` exercises input failures and a real worker pipe. `replay` regenerates both banks, the answer key, the vector seal and both comparison reports. It checks every hybrid prediction against the released dual results. `dual` reruns both proof checkers and compares the complete outputs. Only `compare` requires the exact evaluation bank. The retriever and timer accept other banks.

## Use another bank

Use [labeled.json](labeled.json) as a template. The top-level object has `sources` and `queries` arrays. Supply 1 to 48 sources and 1 to 96 queries. IDs must be nonblank and unique across both arrays. Each record contains `id`, `text` and `evidence`. Stored records require `roles` and at least one of `tracking` or `receipt` in their evidence. Queries must omit both payloads. Use `{}` for missing evidence. See [evidence rules](../GUIDE.md#supply-evidence) and the [input parser](../hybrid-input.lang). This pilot handles three named delivery roles, with trusted source roles and externally supplied evidence.

The retriever uses a batch request, with all documents first and all queries second. Give the two arrays in the order used to collect the response. `prepare` writes the exact request including its final newline. `seal` validates the model tag, dimensions, numeric values, norms and matrix layout, then binds the request and raw response bytes by SHA-256. Search recomputes both digests. The initial pairing depends on the operator using the actual response to this request. The seal cannot detect a wrong pairing made before sealing. The request intentionally excludes IDs, evidence and structured roles. Distinct records with identical text are indistinguishable to the encoder.

### Optional live collection

Use an unused output directory and the shared Ollama service at `127.0.0.1:11434` with the models already installed. Before each model run, check the service and account for every local model worker. Defer the run if a different model is loaded, a worker is stopping or ownership is unclear. Leave other workloads running.

```sh
env OLLAMA_HOST=127.0.0.1:11434 ollama ps
pgrep -l -i 'ollama|llama|mlx_lm'
```

For a new bank saved as `bank.json`, use fresh filenames for the outputs. Run from the repository root with the inputs and outputs under `scratch/`.

```sh
langc run hybrid-vectors.lang prepare scratch/bank.json > scratch/request.json
curl --fail --silent --show-error --max-time 180 --header 'Content-Type: application/json' --data-binary @scratch/request.json http://127.0.0.1:11434/api/embed --output scratch/response.json
langc run hybrid-vectors.lang seal scratch/bank.json scratch/response.json > scratch/seal.json
```

For supplied query roles run `langc run hybrid.lang search scratch/bank.json scratch/response.json scratch/seal.json`. For role extraction, omit query roles as in [blind.json](blind.json). Wait for the embedding model to leave the service and repeat the workload checks before running Qwen. Live extraction uses the existing macOS [workload guard](../local-model.lang).

```sh
langc run hybrid-roles.lang extract scratch/bank.json > scratch/roles.json
langc run hybrid.lang search scratch/bank.json scratch/response.json scratch/seal.json scratch/roles.json
```

The [replay parser](../hybrid-roles.lang) checks the tag, query IDs, order and both prompt digests, then reruns the proposal and confirmation rules on the replies. It assumes the transcript came from a trusted capture. A transcript takes precedence over any supplied query roles. An invalid transcript fails the command. A valid abstention leaves both fields unanswered.

### Capture details

On 22 December 2026 the local model tags resolved to the following digests.

| Model | Format | Digest |
|---|---|---|
| `nomic-embed-text:latest` | F16 | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |
| `qwen3:4b-instruct-2507-q4_K_M` | Q4_K_M | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |

The single Nomic request reported 2,469 input tokens and 4.007 s, including 2.735 s of loading. The [seal](seal.json) applies to either bank. The 187 Qwen calls took 264.02 s wall time, including process and workload checks. These one-time costs are outside the replay timings. Model tags can move and fresh inference can differ. The committed responses define this experiment.

## Next experiment

Compare three ways to fill the same four slots on a new bank. Use text similarity, a parcel index, and a mixture that reserves one slot for a matching parcel. Keep identical evidence checks and proof obligations. Measure misses on ties, unseen parcels and missing identifiers, and charge each method for building and looking up its index. A metadata-only control will show whether vectors contribute anything once reliable keys are available.
