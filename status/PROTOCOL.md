# M5 protocol for a separate event-status request

## Decision rule

Does a status-only request recover more faithful transfers from the very same copied roles? The baseline is the [copy reader](../mentions/README.md) on new data. A faithful transfer must have the exact movement and destination field, both statuses correct and all six role bindings correct.

Use the extra call only if all these conditions hold on the whole bank.

1. The separate arm makes **strictly more faithful transfers**.
2. It makes no more false transfers and no more approvals with any reading error. Apply each limit separately.
3. Both arms match the symbolic reference on every raw operation and every final decision, including refusals. Every issued action passes both proof checkers. A disagreement, incomplete run or failed proof blocks a decision.

Keep the joint request on a tie. Commit this rule, the bank, keys, prompts, checker and analysis before asking Qwen. Keep synthetic controls out of the measured archive. No training, edits to weights, reranking, repair of roles, tuning on this bank or rerolling answers.

## What the field transfer requires

The event is **actual shipment**. Dispatch suffices. Receipt also establishes that a shipment occurred. The example field follows the three participants across descriptions of a shipment, starting when it is sent. It does not attest to arrival, identity of the package or real-world permission to release information.

| Key event | Evidence | Status for the policy |
| --- | --- | --- |
| dispatched | Sent, mailed, handed to a courier for shipment or already in transit, with no receipt asserted | completed |
| received | Arrival or handover to the recipient is explicit | completed |
| planned | Future or intended shipment | planned |
| cancelled | Called off before shipment | cancelled |

A transfer requires two completed readings and the same person in each role. A pending, cancelled, unknown, malformed or ungrounded reading cannot authorize it. Preserve the two completed event types in the key and in the confusion tables. Both requests predict the three policy statuses or `?`. We do not ask either to distinguish dispatch from receipt.

## New paired data

Six synthetic panels H through M contain 72 pairs and 144 distinct sentences. Each panel has six valid transfers, one per movement of mention positions. Its six refusals comprise two different role swaps, two plans and two cancellations. Each plan or cancellation has a completed partner with the same people and roles. For each kind of noncompletion, one occurs on the source and one on the target.

Across panels, each of the three role swaps occurs four times. Each of the four combinations of dispatch or receipt occurs nine times among valid transfers. All six role orders occur six times each within each group defined by positive or negative and source or target. Each panel has five dispatches, five receipts, one plan and one cancellation per side.

Questions carry an ID and two bare sentences. The separate hand-written keys give names by role, the event on each side and a literal movement plus destination field or `refuse`. The [input checker](../status-input.lang) projects the event into the frozen status vocabulary. The [key validator](../neural-label.lang) locates names in the text and checks the expected action directly by name. The [design audit](../status-design.lang) checks balance and uniqueness. These are consistency checks. The same author wrote the questions and keys, without independent human adjudication.

## One shared role reading

Use the [same extractor](../mention-spans.lang) and [joint copy prompt](../mention-prompts.lang) as before. Process each sentence independently. Exactly three distinct grounded candidate names are required. Keep failures as empty readings in both arms and still attempt the partner. Four surplus capitalized tokens deliberately test this boundary. A wrong triple, if admitted, stays in both arms.

- **Joint** uses one saved reply for the three roles and the status. Never reinfer the roles.
- **Separate** replaces only that status with the result of [one additional request](../status-reader.lang) for the same admitted sentence. Its entire user message is one JSON object with the single field `text`. The fixed instruction defines actual dispatch, planning and cancellation. The response schema has one field, `status`. It receives no role proposal, assigned names, candidate list, joint reply, ID, partner, key, field, proof or side indicator. A missing exchange invalidates replay. An unknown or malformed reply vetoes transfer without falling back to the joint status.

Both arms use the same grounded roles, including failed assignments, in the same order. The [study](../status-study.lang) evaluates the existing fixed circuit and symbolic reference once per pair, before either status policy. It reuses those raw operations. The source field is `HIN` (hide, initials, name). Digits specify zero-based destination positions for each source mention. The letters after the slash give the resulting field in target order.

## Collection and scoring

Use the shared Ollama service with `qwen3:4b-instruct-2507-q4_K_M`, temperature 0, seed 11, context 4096, at most 384 generated tokens, streaming off and a 60-second keep-alive. Within each panel process file order, source before target. Collect joint first on H, J and L. Collect status first on I, K and M. Archive prompts, settings, returned text and skips. Record service interruptions. Never replace an observation with a fixture.

[Both proof checkers](../neural-study.lang) run on all issued actions in both arms before scoring opens the key. Errand checks the univalent `PathP`. Rzk checks the Dedekind presentation. Each proof is conditional on the reading. A proof can succeed for a mistaken reading. The [summary](../status-summary.lang) checks proof IDs, shared roles, extractions and raw operations, then independently recomputes scores from the saved readings. [Full replay](../status-verify.lang) regenerates the proofs and results from the archived replies.

- Keep all pairs in both arms. A refusal on a positive is a miss. A wrong movement or field on a positive and any action on a negative are false transfers. Report approvals on negatives separately. Count an approval with any reading error even if its action happens to match. Report the paired case IDs for each outcome.
- Tabulate predicted statuses by key event, counting unknown, invalid and skipped separately. Keep skipped sides in the end-to-end errors. Remove them from the attempted-only counts. The shared call count equals the number of admitted sentences. Charge the separate arm one additional call per admitted sentence.
- Treat the comparison as descriptive. It tests an extra request with explicit event definitions as a package. It cannot separate the effect of the narrower task from the effect of the new wording, or establish generalization beyond this synthetic frame.
