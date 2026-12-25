# M5 explicit intention check

Can a fixed check for the sender's stated intention prevent false shipment approvals while retaining the [embedding comparison's](../contrast/README.md) useful changes? Freeze this protocol, the [rule](../intent-rule.lang), the [controlled cases](matched.json), the [independent assignments](assignments.json) and the [writing procedure](AUTHORSHIP.md) before independent writing. Freeze all sentences, questions, keys, code and replay before collecting Qwen replies. Keep the earlier study for diagnosis only.

## Three conditions

1. **Baseline.** Read each admitted report with the [copy prompt](../mention-prompts.lang) and apply the [existing dispatch check](../clause-rule.lang).
2. **Embedding.** Apply the [frozen comparison](../contrast/PROTOCOL.md#collection-order) to that baseline. Only a `planned` reading with three grounded, distinct proposed roles can be queried. Substitute those roles in the sentence for comparison only. Promote to `completed` if and only if one dispatch, departure or receipt reference strictly wins among the seven. Ties, including two completion references, leave the reading alone.
3. **Guarded.** Use the same embedding decision. Block an otherwise winning promotion if the original report begins with the exact proposed sender's name, one space, `plans to` or `intends to`, one space, `send`, `ship` or `dispatch`, and one more space. Keep the entire baseline reading when blocked. Record the phrase and distinguish a match without a promotion from an actual block.

The check is case sensitive. It makes no inference from later clauses, punctuation variants, introductory phrases, different subjects or other future wording. “Will send” and “set out to deliver” get no veto. An unmatched phrase leaves the embedding method in charge. Already completed, unknown or cancelled readings cannot be promoted. The check never changes roles or creates an approval. It sees one sentence and its proposed reading, never its partner, its key or a case ID. Keep the circuit, symbolic reference, field, proof checkers and M4 selector fixed. No training or model changes.

## Reports

Use four matched panels DA through DD. Each contains three groups, one per verb. Each group pairs one fixed departure or receipt with four versions of a report. Change only the verb phrase between past shipment, plan, intention and a future with “will”. The last three require refusal. Hold names, roles, item, mention order and courier phrase constant within the group. The variable report is the source in DA and DC and the target in DB and DD. DA and DD use a courier who set out to deliver. DB and DC use a receipt. DA and DB use “to … through …”, DC and DD use “with … for …”. Each group contributes one positive and three negatives. The 48 pairs form 12 related groups.

EA through EC add 36 independently worded pairs, with 18 positives and 18 negatives. Retain all submissions as specified in the [brief](AUTHORSHIP.md#before-evaluating). Report exact reuse within this bank and against earlier studies. Keep the [five historical controls](../clauses/regression-questions.json) separate.

## Collection order

Use the shared local Ollama service. Check its loaded models and workers before each batch. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the same frozen models as the preceding study.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

Collect DA, DB, DC, DD, EA, EB, EC and the controls in that order. Traverse each panel in file order, source then target. Issue one Qwen request per distinct admitted sentence within the panel, in first occurrence order. Reuse the exact reply for repeated occurrences, including the shared partner within each quartet. Count skips and calls separately. No retry of an observed answer. Log any interruption. Use the original generation settings, temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and a 60 second keep-alive.

After Qwen releases its worker, send a single batch to `/api/embed` with the same [seven references](../contrast/anchors.json), prefixes, model settings, [768-dimensional ordered cosine calculation](../benchmark/cosine.sql) and signed billionths. Use one query per distinct eligible original sentence per panel, in first occurrence order. Keep different originals even when their masked texts coincide. Record all affected side IDs. Reuse the vectors and winners across conditions. If there are no queries, skip the call and store JSON `null`.

## Decision

Compare all 84 fresh pairs, also reporting matched and independent outcomes separately. Use the [existing definitions](../contrast/PROTOCOL.md#measurement) of faithful transfer, false transfer and approval with a reading error. Count each side in its pair, including a shared partner in each comparison. Record actual request counts separately. Report promotions and blocks by ID, status errors on requested sides including refused pairs, skipped sides, and paired gains and losses for all three comparisons.

Adopt the guarded rule only if all the following hold.

- Compared with baseline, it strictly increases faithful transfers with no lost faithful pair, no role changes and no increase in false transfers or approvals with reading errors. It introduces no false completion of a plan, cancellation, condition or denial, including in refusals and controls.
- It preserves the embedding method's faithful transfers on the 12 matched positives.
- It loses no faithful baseline control. W07 and X09 must be refused. V03 and J03 must be refused or faithful `102/IHN` transfers. P05 must be a faithful `201/INH`.

Otherwise keep the baseline. For every condition require the shared observations, only permitted transitions, agreement with the symbolic reference and both Errand and Rzk proofs for each issued action before grading. A missing or inconsistent record or replay invalidates the comparison. The proofs check field movements under a supplied reading. The independent keys test those readings.
