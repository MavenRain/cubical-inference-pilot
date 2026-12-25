# M5 frozen embedding comparison

Will a second source of status evidence recover faithful transfers on [independently written reports](AUTHORSHIP.md) without inventing a completed shipment? The baseline is the original Qwen copy reader **with** the [fixed dispatch check](../clause-rule.lang). The candidate adds just the comparison below. Both conditions use identical replies, roles, network actions and thresholds. No training, weight changes, extra generation or changes to the [M4 selector](../ranking/README.md).

## Before the writer

Freeze the report facts, procedure, [role substitutions](../contrast-text.lang), [seven references in order](anchors.json), [request format](../contrast-prompt.lang), [winner rule](../contrast-choice.lang), model versions and this decision rule. Keep them fixed through grading, even if errors appear.

| Shared Ollama model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

## Collection order

After the [writing review](AUTHORSHIP.md#review-procedure), freeze the questions, keys, scoring code and replay before the first Qwen call. Use the shared local Ollama service. Check it before each batch, deferring when a different workload is present. Record any interruption. Never retry an observed answer.

1. Run CA, CB, CC, CD, CE, CF and then the five historical controls in [their original order](../clauses/regression-questions.json). Within each panel use file order, source then target. Make one original [copy request](../mention-prompts.lang) per [admitted](../mention-spans.lang) sentence. Use temperature 0, seed 11, context 4096, 384 generated tokens maximum, no streaming and a 60 second keep-alive. Keep skips and their partners. Apply the existing dispatch check to obtain the baseline.
2. Consider only baseline `planned` readings. Require three distinct, resolved roles with all names grounded in the original extraction. Replace just the three name spans with “the sender”, “the courier” or “the recipient” from the **proposed** roles. Capitalize the initial article at position zero. Preserve punctuation, possessives, items and all other wording. Abstain on an incomplete or invalid binding. Each comparison sees only its own report.
3. After Qwen releases the worker, send one batch to `/api/embed`. The seven `search_document: ` references precede all eligible `search_query: ` reports in the order above. Use `truncate: false`, a 60 second keep-alive and the model's defaults otherwise. Supply no labels, IDs, pair links or predicted statuses in the strings. Retain each occurrence. If there are no eligible reports, skip the batch and record no changes.
4. Recompute all seven cosines per query from the frozen 768-dimensional vectors with the [benchmark SQL](../benchmark/cosine.sql). Use signed integer billionths from its ordered sums. A single strict maximum for dispatch, departure or receipt promotes `planned` to `completed`. Any tie for first place, including two completion references, leaves the reading alone. Plans, cancellations, conditions and denials also leave it alone. Apply no similarity cutoff. Reject malformed or mismatched evidence. Never rescore against a revised set of references.

## Measurement

Run the [fixed circuit](../neural/README.md) and its symbolic reference with the same roles in both conditions. Only the status gate can change. A faithful transfer requires all six role bindings, both statuses, the correct mention movement and the transported disclosure field. A wrong movement or field on a positive or any approval on a negative is a false transfer. Count approvals with a reading error separately, even when their movement happens to be right.

Report all 36 positives and 36 negatives, paired gains and losses by ID, correct role triples, changes and wrong changes by side, vector scores and decisions, calls and skipped sides. Break out each of the seven events. Count status errors on requested sides, including errors in refused pairs. Keep skipped sides separate in that measure and in the total denominator for accuracy. Dispatch, departure and receipt require `completed`, plans require `planned`, cancellations require `cancelled`, and conditions and denials require `?`. Score the five historical pairs separately.

## Decision

Prefer the addition only for a strict increase in faithful transfers with no lost faithful pair, no binding changes, no increase in false transfers or approvals with reading errors and **no new false completion** on a plan, cancellation, condition or denial, including on refusals and controls. Require all [prior control outcomes](../clauses/PROTOCOL.md#decision-rule). W07 and X09 must be refused. V03 and J03 must each be refused or a faithful `102/IHN`. P05 must be a faithful `201/INH`. Preserve earlier faithful controls. Otherwise retain the baseline.

Require the same single-call policy, only permitted transitions, complete circuit agreement and matching proof IDs. Both Errand and Rzk must accept every issued action before grading. Any missing proof, inconsistent input or replay mismatch invalidates the comparison. Proofs verify the field transfer under the supplied reading. The facts supply the independent check of the reading. This is a descriptive test on one synthetic writer.
