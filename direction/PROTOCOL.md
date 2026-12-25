# M5 shipment direction experiment

Can a sentence-level veto catch mistaken role assignments that still yield an exact field movement? The [status experiment](../status/README.md#how-j03-passed-both-checkers) found one such approval in J03. This study uses J03 only for regression testing.

## Decision rule

Keep the joint copy reader unless **all** the following hold on the fresh bank.

1. The direction check blocks at least one separate-status approval with a reading error.
2. The guarded arm makes strictly more faithful transfers than the joint arm.
3. The guarded arm makes no more false transfers and no more approvals with reading errors than the joint arm. Apply both limits separately.
4. The fixed circuit matches the symbolic reference on every raw movement and every final decision. Every issued action passes Errand and Rzk. Any incomplete evidence, failed proof or disagreement invalidates the run.
5. The guarded arm uses no more model calls than separate status.

Freeze the prompts, bank, keys, rule, analysis and replay commands before live collection. No training, weight changes, prompt changes, retries of observed answers, or tuning on this bank. Keep development fixtures out of the measurements.

## Three conditions

The task is to transport a field along the same ordered shipment roles given two independently interpreted sentences. The source field `HIN` means hide, initials and name in source mention order. The digits of an action give the destination index of each source mention. The letters give the field in target order. Use the [existing circuit](../neural/README.md), symbolic operation and completion policy throughout. Dispatch establishes actual shipment. Receipt also suffices. A valid transfer requires two completed readings with the same person in each role. This test makes no claim about package identity or permission to disclose data.

- **Joint** uses the [copy request](../mention-prompts.lang) for roles and event status.
- **Separate** keeps exactly those roles and uses the additional [text-only request](../status-reader.lang) for status. Missing, malformed or unknown readings cannot permit shipment. There is no fallback to the joint status.
- **Guarded** uses the same two replies and adds the following veto. A veto on either side suppresses the entire action, including the symbolic comparator. No name, role, status, raw operation or field is repaired. A refusal stays a refusal.

Each model call gets one sentence. The text-only request gets no role proposal or other reply. Both requests exclude partner, side, ID, expected action and key. Use the same [mention extractor](../mention-spans.lang) throughout. Keep skipped sides in the denominator and attempt their partners. Charge the joint method one call per admitted side and each other method two. Store each response once.

## Frozen direction rule

[Screen](../direction-rule.lang) accepts one sentence and its optional proposed roster in sender, courier, recipient order. It has no access to the partner, key, status, case ID or operation.

1. Use the existing tokenization and admitted three-name roster. Compare markers after lowercasing them. A bare roster name immediately after `from` indicates the sender. A bare roster name immediately after `for` indicates the recipient. Names are case sensitive. Only whitespace may intervene. Ignore possessive forms, punctuation between marker and name, other markers such as `to`, and non-roster words such as `noon` or `the` in “from the depot”.
2. Resolve each marker independently. Ignore missing markers. If a marker names different people, abstain for that marker. Still check any unambiguous other marker. A failed extraction supplies no cues. A failed role binding supplies no comparison.
3. Veto if any resolved name contradicts its proposed role. In the screen archive, `null` means absent, `"ambiguous"` means contested, and an object records the name and the conflict result. A null conflict means no binding was available. A match supplies no new permission.

The rule is lexical. “From” can name the courier at delivery, and “for” can introduce an errand on behalf of the sender. Retain these risks. Report losses as well as catches.

## Paired bank and controls

Panels N through S contain 72 fresh synthetic pairs. There are 36 valid transfers, with six for each field movement. Within these positives the recipient precedes the sender in neither, only the source, only the target or both sentences nine times each. Dispatch and receipt have all four combinations nine times each. The 36 negatives comprise 12 swaps (four per role pair), 12 plans and 12 cancellations. A plan or cancellation has a completed partner. Each of the six surface orders occurs six times per side in each of the positive and negative groups.

The [design audit](../direction-design.lang) checks balance, distinct IDs, sentence uniqueness and exact non-overlap with the 312 earlier M5 sentences. The separate hand-written keys record the three roles and event on each side and a literal expected action or refusal. [Key validation](../neural-label.lang) independently checks the expected field by matching names. The same author wrote questions and keys. There was no independent human annotation.

Keep the [J03 regression](regression.json) and [archived panel J screen](j-screen.json) out of all fresh counts. Require the original joint refusal and separate exact action with a reading error, two sentence vetoes and a final refusal.

## Capture and scoring

Use the shared Ollama service and `qwen3:4b-instruct-2507-q4_K_M`, temperature 0, seed 11, context 4096, at most 384 generated tokens, streaming off and 60 seconds of keep-alive. Process panels in order. Capture copy first on N, P and R and status first on O, Q and S. Within a request type, follow file order, source before target. Preserve the exact prompts, settings, skips and returned text. Record interruptions.

The [existing study](../status-study.lang) checks both original arms before scoring opens the answer key. The [guarded command](../direction-screen.lang) has no key argument. It checks agreement before gating and verifies each surviving action in both languages. The [comparison](../direction-compare.lang) reconstructs the decisions from both pools and checks the saved results and proof coverage. Every guarded proof must be byte-identical to its separate counterpart. [Full replay](../direction-verify.lang) regenerates all 22 outputs with the proof checkers.

- A faithful transfer has the right movement and field, all six roles and both statuses correct. An exact transfer can still have a reading error.
- A false transfer is a wrong movement or field on a positive or any approval on a negative. A miss is a refusal on a positive. Count a reading error on any approval, even when it also counts as false.
- Compare guarded with separate to identify blocked and retained approvals. Report IDs by outcome, including approvals with no resolved cue on either side and cases with no usable comparison. A veto on an already refused pair earns no credit. Compare guarded with joint for the adoption decision.
- Report sender and recipient reversals separately from other binding errors and unbound readings. A reversal exchanges those two people with the courier unchanged. Cross-check blocked and retained approvals against these case IDs. These diagnostics cannot alter the decision rule.
- Interpret the results descriptively for this bank. Proofs establish the field action conditional on the readings. They cannot establish who actually sent or received the package.
