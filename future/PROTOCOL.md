# M5 future shipment comparison

Does a reference for a firm future shipment prevent false transfers without losing evidence of actual departures? Freeze the [rule](../future-rule.lang), these criteria, the [matched reports](matched.json), [independent assignments](assignments.json) and [writing procedure](AUTHORSHIP.md) before independent writing. Freeze all wording, questions, keys, code and replay before collecting replies. The [intention study](../intent/README.md) motivates the test. Its reports do not count as new data.

## One change

- **Baseline** uses the same frozen [copy prompt](../mention-prompts.lang) and [dispatch check](../clause-rule.lang).
- **Seven** uses the [previous guarded method](../intent/PROTOCOL.md#three-conditions). A planned reading with three distinct grounded roles can be promoted only by a unique dispatch, departure or receipt winner among the [original seven references](../contrast/anchors.json). The [sender prefix check](../intent-rule.lang) can veto that change.
- **Eight** uses the identical seven scores and the same prefix check. Add one document, “The sender will send the package to the recipient through the courier.” Treat it as a second planned reference. A higher score or tie with a winning completion keeps the entire original reading. There is no threshold, role edit, new prompt, training or extra model call.

Record both winners, all eight signed scores, guard matches and all affected side IDs. A tie for first has no winner, including a tie between two references for one event. A change from Seven to Eight can only undo a promotion. Hold the [fixed circuit](../neural/README.md), symbolic reference, proof checks and [M4 selector](../ranking/README.md) constant.

## Fresh bank

| Panels | Pairs | Should transfer | Should refuse |
| --- | ---: | ---: | ---: |
| FA through FD, matched | 48 | 12 | 36 |
| GA through GD, independently worded | 48 | 18 | 30 |
| Fresh total | 96 | 30 | 66 |
| Historical controls, separate | 5 | 3 | 2 |

The 12 matched groups vary only the verb phrase in one report. In order, each describes an actual dispatch, a plan, an intention and a future shipment with “will”. The other report describes a departure or receipt. Hold participants, item, mentions and courier phrase fixed. FA and FC vary the source, FB and FD the target. Each panel tests send, ship and dispatch. Count partners per pair, and report model calls separately.

The independent bank has two of each ordered pair of completed event types, two of each role swap and three each of ordinary intentions, cancellations, conditions and denials. Twelve more pairs have an unconditional future dispatch. Six use “will” and six express a commitment without it. Split each set evenly between source and target, with two of each completed partner event. Each independent departure must explicitly leave arrival in the future. A courier who has already left counts as a completed departure. A future dispatch still counts as planned. Keep all reports, skips, duplicates and partners.

## Collection order

Use the shared local Ollama service only. Check models and workers before each batch. Defer when another model is loaded, a worker is stopping or ownership is unclear.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

Traverse FA, FB, FC, FD, GA, GB, GC, GD, then the [historical controls](../clauses/regression-questions.json). Visit each pair in file order, source first. Request Qwen once per distinct admitted original within a panel, in first occurrence order. Reuse the exact reply for repeats. Retain the original settings, temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and a 60 second keep-alive. Log interruptions. Never retry an observed answer.

After Qwen releases its worker, make one embedding request for the original seven documents, the new eighth document and the eligible role-masked queries. Preserve the previous document and query prefixes. Use one query per distinct eligible original sentence per panel in first occurrence order, even if two different texts become identical after masking. If there are no eligible reports, store JSON `null` and make no request. Use the [ordered 768-dimensional cosine](../benchmark/cosine.sql) in signed billionths. Compute both decisions from each eight-score row.

## Decision

Use the [existing definitions](../contrast/PROTOCOL.md#measurement) for faithful transfers, false transfers, approvals with reading errors and status errors. Report paired gains and losses by ID, changes on refused pairs, exact roles, wrong promotions, skips and actual requests. Keep the two fresh groups and the controls visible separately. Measure the 12 matched and 12 independent future dispatches, with and without “will”, separately from couriers already en route. Count a future report read as completed even if the pair is refused.

Prefer Eight only if all requirements hold.

1. Across the 24 future dispatches, Eight must yield strictly fewer completed readings than Seven. It must preserve every faithful Seven transfer, including matched positives and controls.
2. On the 96 fresh pairs, Eight must strictly increase faithful transfers over baseline, lose none, change no roles and cause no increase in false transfers or approvals with reading errors. It must introduce no false completion of a plan, future, cancellation, condition or denial, including on refusals and controls.
3. Preserve every faithful baseline control. Refuse W07 and X09. Refuse V03 and J03 or issue faithful `102/IHN` transfers. P05 must be a faithful `201/INH`.

Otherwise retain the baseline. Require consistent shared evidence, only permitted transitions, symbolic agreement and both Errand and Rzk proofs for each issued action before grading. Any missing or inconsistent record or failed replay invalidates the study. The proofs check field movement under the proposed reading. The independent labels check whether that reading was justified.
