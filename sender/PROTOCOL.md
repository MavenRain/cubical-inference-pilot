# M5 sender and future dispatch

Can checking the proposed sender's verb prevent false completions while preserving transfers for couriers already on the road? Freeze the [rule](../sender-rule.lang), criteria, [matched reports](matched.json), [independent assignments](assignments.json) and [writing procedure](AUTHORSHIP.md) before independent writing. Freeze all wording, questions, keys, code and replay before collecting replies. The [future reference study](../future/README.md) motivated this diagnostic test. All fresh reports are synthetic.

## One change

- **Baseline** uses the same frozen [copy prompt](../mention-prompts.lang) and [dispatch check](../clause-rule.lang).
- **Eight** uses the [previous method](../future/PROTOCOL.md#one-change). A planned reading with three distinct grounded roles is eligible. Only a unique dispatch, departure or receipt winner among the [eight references](../future/anchors.json) can promote it. A tie leaves the reading unchanged. Retain the [intention check](../intent-rule.lang).
- **Guarded** applies one extra veto to a promotion that Eight would make. The original sentence must start with the exact proposed sender followed by “will”, “is going to” or “is to”, then “send”, “ship” or “dispatch”. Match case and single ASCII spaces, including a space after the verb. On a match keep the original reading and roles. A later “will deliver” has no effect. No trimming, synonym expansion, role repair, threshold change or training.

Use the same replies and eight signed scores for all relevant decisions. Record phrase matches separately from actual vetoes. Require that a change from Eight to Guarded can only undo a promotion. Hold the [fixed circuit](../neural/README.md), symbolic reference, proof checks and [M4 selector](../ranking/README.md) constant.

## Fresh bank

| Panels | Pairs | Should transfer | Should refuse |
| --- | ---: | ---: | ---: |
| HA through HD, matched | 48 | 12 | 36 |
| IA through ID, independently worded | 48 | 18 | 30 |
| Fresh total | 96 | 30 | 66 |
| Historical controls, separate | 5 | 3 | 2 |

The 12 matched groups vary only the verb phrase in one report. In order, each describes an actual dispatch and a firm future dispatch with “will”, “is going to” or “is to”. HA and HC vary the source, HB and HD the target. Within each panel test send, ship and dispatch with the same names, item and courier phrase across each quartet. HA and HD hold fixed a real departure with delivery explicitly ahead. HB and HC hold fixed a receipt. Count repeated partners per pair and report model calls separately.

The independent bank has two of each ordered pair of completed event types, two of each role swap and three each of ordinary intentions, cancellations, conditions and denials. Twelve more pairs have an unconditional future dispatch. Use the three matched auxiliaries and three alternatives, “has committed to”, “has arranged to” and “is scheduled to”. Each occurs once per side. Each set of six has two of each completed partner event. Leave sentence order and verb choice to the writer. Keep cases even if their wording falls outside the rule. Each independent departure must explicitly leave arrival in the future. A courier who has left counts as a completed departure. A future dispatch counts as planned. Keep all reports, skips, duplicates and partners.

## Collection order

Use the shared local Ollama service only. Check models and workers before each batch. Defer when another model is loaded, a worker is stopping or ownership is unclear.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

Traverse HA, HB, HC, HD, IA, IB, IC, ID, then the [historical controls](../clauses/regression-questions.json). Visit each pair in file order, source first. Request Qwen once per distinct admitted original within a panel, in first occurrence order. Reuse the exact reply for repeats. Retain the original settings, temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and a 60 second keep-alive. Log interruptions. Never retry an observed answer.

After Qwen releases its worker, make one embedding request for the unchanged eight documents and the eligible role-masked queries. Preserve the previous document and query prefixes. Use one query per distinct eligible original sentence per panel in first occurrence order, even if two different texts become identical after masking. If there are no eligible reports, store JSON `null` and make no request. Use the [ordered 768-dimensional cosine](../benchmark/cosine.sql) in signed billionths. Compute both decisions from each eight-score row.

## Decision

Use the [existing definitions](../contrast/PROTOCOL.md#measurement) for faithful transfers, false transfers, approvals with reading errors and status errors. Report paired gains and losses by ID, changes on refused pairs, exact roles, wrong promotions, skips and actual requests. Keep the two fresh groups and the controls visible separately. Measure the 36 matched and 12 independent future dispatches by assigned wording and actual match, separately from couriers already en route. Count a future report read as completed even if the pair is refused.

Prefer Guarded only if all requirements hold.

1. Across the 48 future dispatches, Guarded must yield strictly fewer completed readings than Eight. It must preserve every faithful Eight transfer, including matched positives and controls.
2. On the 96 fresh pairs, Guarded must strictly increase faithful transfers over baseline, lose none, change no roles and cause no increase in false transfers or approvals with reading errors. It must introduce no false completion of a plan, future, cancellation, condition or denial, including on refusals and controls.
3. Preserve every faithful baseline control. Refuse W07 and X09. Refuse V03 and J03 or issue faithful `102/IHN` transfers. P05 must be a faithful `201/INH`.

Otherwise retain the baseline. Require consistent shared evidence, only permitted transitions, symbolic agreement and both Errand and Rzk proofs for each issued action before grading. Any missing or inconsistent record or failed replay invalidates the study. The proofs check field movement under the proposed reading. The independent labels check whether that reading was justified.
