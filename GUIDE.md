# From a sentence to a dependent path

Run these commands from the repository root with the [Errand guest compiler](https://github.com/MavenRain/errand-lang/blob/2d780b6979a82f694330d180a5b9863e51c69ec1/README.md#building-the-compiler) `langc` on `PATH`. The first four use fixtures and never contact a model.

```sh
langc run pathc.lang demo
langc run pathc.lang demoDelivery
langc run pathc.lang demoDelivery --source | langc check --json /dev/stdin
langc run tests.lang checks
```

For “Paz received a parcel that Nora sent via courier Theo”, the names occur in the order `[Paz, Nora, Theo]`. The returned code is `cab`. Each letter gives the destination of the corresponding input. Here `a` means sender, `b` courier and `c` recipient. The canonical field is `[Nora, Theo, Paz]`.

## Obtaining a Dedekind witness

Open the standalone [loan witness](example-loan.rzk) or [delivery witness](example-delivery.rzk) to inspect the generated term. The last declarations bind the actual names, choose the permutation, construct `event` and check `agreement`. Each file checks separately.

Put the `rzk` executable from the [Rzk 0.11.5 release](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) on `PATH` for these commands. They are also offline.

```sh
langc run pathc.lang demoDelivery --rzk
langc run pathc.lang demo --rzk | rzk typecheck --json /dev/stdin
langc run pathc.lang demoDelivery --bundle
langc run dual-tests.lang dual
```

| Output option | Result on stdout | Required checkers |
|---|---|---|
| Omit | Compact JSON with mentions, roles, code and term names | Errand |
| `--source` | Standalone Errand definitions of `slotMap`, `event` and `agreement` with their dependencies | Errand |
| `--rzk` | Standalone Rzk program with a concrete `PathP` and endpoint check | Errand and Rzk |
| `--bundle` | One JSON object with `embedding`, `checkedBy`, `errand` and `rzk` | Errand and Rzk |

The bundle ties the two sources to one extraction. The small JSON summary names the Errand terms. Save the bundle to retain the definitions and check them again. When using a pipeline, check the producer's exit status as well as the checker's. An empty source can otherwise look like success.

## Reusing the field action

```sh
langc run pathc.lang applyLoan S green amber
langc run pathc.lang applyDelivery cab green amber red
langc run pathc.lang composeDelivery bac acb
langc run pathc.lang composeDelivery acb bac
langc run pathc.lang alignDelivery cab bac omit full initials
```

The first command assigns `amber` to the lender and `green` to the borrower. In a loan `F` means lender first, `S` lender second. The delivery command assigns `amber` to sender, `red` to courier and `green` to recipient. These labels are arbitrary. The command uses the finite action and does not consult Qwen.

Composition takes arguments in execution order. The two examples return `cab` and `bca` respectively. The comparison in [delivery-circuit.lang](delivery-circuit.lang) ranges over arbitrary payload types and all 36 pairs of controls. It proves agreement between the lookup table and the permutation action, including how sequential reuse acts on a field. This is a claim about the action on slots. It does not identify two different events in the world.

The last command moves per-person fields between two descriptions of the same roles. If the first says “Paz received a parcel that Nora sent via courier Theo” (`cab`) and the second says “Theo delivered a parcel from Nora to Paz” (`bac`), the command returns `{"code":"cba","values":["initials","full","omit"]}`. The settings follow Theo, Nora and Paz respectively. The caller supplies the two codes and assumes the role assignments agree. [reuse.lang](reuse.lang) checks the dependent path between orders for an arbitrary role field, the disclosure example, and the table for all 36 order pairs.

## Live inference

Use the existing shared Ollama instance at `127.0.0.1:11434` with `qwen3:4b-instruct-2507-q4_K_M` already installed. The workload check in [local-model.lang](local-model.lang) uses macOS tools. Confirm `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` processes first. If another model is loaded, a worker is stopping, or ownership is unclear, defer the live commands. Leave other workloads running.

```sh
langc run pathc.lang embed "Tao borrowed a blanket from Suri."
langc run pathc.lang embedDelivery "Paz received a parcel that Nora sent via courier Theo." --bundle
```

1. The selected command fixes the frame. Frozen Qwen returns a JSON assignment using names in the sentence. Each name must be distinct, supported by the token grammar and located exactly once.
2. The host computes a role map from the actual mention positions. It exchanges the two names for a loan or rotates all three names one place to the left for a delivery. A second extraction must agree with the exact relabelling predicted by the map.
3. A separate call on the original sentence asks whether an actual loan or completed delivery is asserted. Only `happened` proceeds. All three calls use the same frozen model, so their errors may be correlated. This adds no learned parameters.
4. A fixed four-unit ReLU circuit handles loans. A table of six sparse permutation matrices handles deliveries. The host builds the requested proofs from fixed local modules and validated names and runs the checkers before writing any result.

The CLI sends the sentence and its renamed version only to the local endpoint. It has no training step, activation hook, weight modification, fitting step, background service or dependency on another embedding model. It uses up to three calls per input, at temperature zero and seed 11. The host programs run outside Qwen.

### Replay the two binding responses

```sh
langc run pathc.lang replay 'Tao borrowed a blanket from Suri.' '{"lender":"Suri","borrower":"Tao"}' '{"lender":"Tao","borrower":"Suri"}'
langc run pathc.lang replayDelivery 'Paz received a parcel that Nora sent via courier Theo.' '{"sender":"Nora","courier":"Theo","recipient":"Paz"}' '{"sender":"Theo","courier":"Paz","recipient":"Nora"}' --rzk
```

Replay consumes the two inner JSON objects in order, with the original sentence first. It checks grounding, renaming and the requested formal witnesses. `demo` and `demoDelivery` are built-in replays. Replay makes no occurrence judgement. Its summary carries `mode = replay`. Live summaries carry `mode = qwen`.

### Failure behavior

The input is a single nonblank UTF-8 argument of 1 to 1,024 bytes. A participant is one alphabetic name of at most 64 bytes. Internal hyphens and straight apostrophes are supported. Exact spelling matters. A possessive suffix is preserved when renaming. Repeated mentions, multiword names, coreference, ambiguous events and multiple simultaneous relations are outside this prototype’s reliable scope.

| Exit | Meaning |
|---:|---|
| 0 | Success |
| 1 | Invalid arguments |
| 2 | Abstention, including missing names, inconsistent renaming or unconfirmed occurrence |
| 3 | Model or response error |
| 4 | Proof module, checker or circuit error |
| 5 | Shared service busy or worker state unknown |
| 6 | Output write failed |

Decision errors and abstentions produce a JSON reason on stderr and no certificate on stdout. A missing `rzk` for a dual export produces `checker-rzk-unavailable`. Use a trusted working directory and trusted checkers on `PATH`. No code supplied by a model is executed.

## The two claims

**Errand.** [positive.lang](positive.lang) constructs equivalences from a chosen center of each fiber and a contraction at reflexivity. Two Kan fillings extend the contraction to arbitrary fiber points. Every negated interval symbol occurs in an endpoint face test. The path terms use no dimension reversal. The checker itself has a De Morgan interval.

For a permutation `p` on positions, Glue gives a loop of slot types. If `f` is the canonical field, the input field at source slot `s` is `f(p(s))`. The dependent line at parameter `i` sends `x` to `f(unglue x)`. Its two endpoints must compute to the observed mention order and the circuit’s role order. `fieldSquare` carries a path of fields across the same change. The [transport tests](delivery-test.lang) check every permutation against its slot action.

**Rzk.** [presentation.rzk](presentation.rzk) uses the [Dedekind interval `II`](https://rzk-lang.github.io/rzk/en/latest/reference/cube-layer.rzk/) and [extension types](https://rzk-lang.github.io/rzk/en/latest/reference/extension-types.rzk/). Its `Chart A p i` retains the source field and constrains a displayed value on the boundary. At zero the display is the original field. At one it is `p` applied to that field. `event` is a dependent line between these presentations. The generated finite name type has a constructor for each participant. `agreement` checks the displayed endpoints against the concrete tuples. Changing a single destination causes a type error.

Rzk checks a line of presentations. The stronger univalent loop with computed transport is checked in Errand. These are different constructions. The Rzk file uses the normal checker's Dedekind extension, with no holes or postulates. Rzk’s optional RSTT-only restriction excludes `II`. Rzk also documents a [type-in-type consistency limitation](https://rzk-lang.github.io/rzk/en/latest/reference/limitations/hurkens.rzk/). Treat both results as executable prototype evidence.

**Semantic boundary.** A consistent swap of the wrong roles can still produce a well-typed path. Neither proof establishes that the sentence is true, uniquely identifies the people, or even describes a completed event. The model’s judgement is evaluated separately in the [diagnostic](diagnostic.lang).

## Live diagnostic on 21 December 2026

We fixed expectations before each run and compared every participant, every role and the permutation. An expected abstention required exit 2 and no proof. All emitted live bundles passed both checkers.

| Procedure and examples | Correct role maps | Correct abstentions | Total |
|---|---:|---:|---:|
| Name extraction and renaming, original set | 8/8 | 5/6 | 13/14 |
| With occurrence check, same set | 8/8 | 6/6 | 14/14 |
| With occurrence check, fresh matched pairs | 6/6 | 6/6 | 12/12 |

The [baseline](diagnostic-baseline.tsv) accepted “Pia plans to send Ravi a box via courier Gus tomorrow.” Both proofs agreed with the proposed roles. This prompted the occurrence check, so the rerun is development evidence. We then wrote six new positive and negative pairs. On the [guarded run](diagnostic-guarded.tsv), the occurrence check stopped the original false positive and four fresh negatives. Seven remaining negatives stopped at name extraction. One attempt to start the guarded run ended on a local request error before any score. The complete run started from the beginning.

These examples are hand-authored, English and closely related. The original and fresh sets are small. There was no separate baseline run on the fresh pairs. The saved logs retain the scored results. Raw model replies were discarded. The current `langc run diagnostic.lang live` runs both sets with the occurrence check, sequentially, using the local service and both checkers. It stops on a service or checker failure. Keep the two recorded TSV files as historical observations.

The local validation used 28 checks in `tests.lang` and 10 more in `dual-tests.lang`. The suites include deliberately incorrect endpoints for both frames. Errand must reject the modified `agreement` with `PATH_END`. Rzk must reject the modified display, and its classic checker must also accept the original certificate.
