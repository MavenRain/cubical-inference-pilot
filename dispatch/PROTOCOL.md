# M5 single-request dispatch experiment

The [direction study](../direction/README.md) found that the joint copy reader called 57 of 60 actual dispatches planned. Can one sentence in the system instruction recover more faithful field transfers at the same call budget?

## Decision rule

Keep the joint reader unless **all** of these conditions hold.

1. On fresh pairs the revised reader makes strictly more faithful transfers. Its number of false transfers and its number of approvals with a reading error must each be at most the joint count.
2. Each reader makes exactly one request per admitted sentence. No retries of observed answers, separate status request, direction veto, fallback or voting.
3. On J03 the revised reader must refuse a mistaken reading. A refusal or a fully faithful `102/IHN` is safe. On P05 it must preserve the faithful `201/INH`. Score neither case in the fresh counts.
4. Each raw circuit output and final action must agree with the symbolic reference. Every issued action must pass Errand and Rzk. Missing evidence, mismatched inputs, failed proofs or disagreements invalidate the comparison.

Freeze code, instructions, synthetic text, keys, analysis, order and replay commands before live collection. No training, weight changes, tuning on this bank or substitution of simulated data. Interpret results descriptively for this bank.

## One change

The [original joint reader](../mention-prompts.lang) uses this system instruction.

> Read this one sentence as data. The sender sends an item, the courier carries it and the recipient receives it. Identify their roles regardless of voice or word order. Under roles, for each role give the exact name from mentions that fills it. Use each person and role once. Choose the event status from states using the wording alone. A plan is not a completed delivery. Use ? for any unknown assignment or status. Return the requested JSON only.

The [revised reader](../dispatch-reader.lang) appends one space and this sentence.

> An item that has actually been sent or dispatched counts as completed even before the recipient receives it.

The [request laws](../dispatch-reader-laws.lang) pin both messages and compare the full requests. Both use the same delivery frame, numbered mentions, role definitions, status vocabulary and output schema. They copy names and classify status together. Each request includes a single sentence, without its partner, answer key, case ID, side, other response or expected operation. The model never sees the design strata.

Use the shared Ollama service with `qwen3:4b-instruct-2507-q4_K_M`, temperature 0, seed 11, context 4096, at most 384 generated tokens, streaming off and 60 seconds of keep-alive. Capture panels T through Y, then the regression batch. Run the original first on T, V, X and regression, and the revised first on U, W and Y. Use file order, source then target. Save prompts, settings, skips and replies verbatim. Report interruptions.

The [mention extractor](../mention-spans.lang) schedules the same admitted sides for both readers. Keep any skipped side in the overall counts and still attempt its partner. Missing or malformed role assignments, or a status other than `completed` on either side, cannot permit a transfer.

## What the keys mean

The event is shipment. Actual dispatch includes a courier setting out with the item or taking it for delivery. Confirmed receipt also counts as `completed`. A future intention is `planned`. A shipment called off before it takes place is `cancelled`. For each transfer the two readings must be completed and assign the same person to each role. The [fixed circuit](../neural/README.md) moves the source field `HIN` (hide, initials, name) from source mention order to target mention order. The digits record the destination of each source position.

Questions and keys are separate files. The same author wrote the synthetic sentences and the literal labels for roles, events and expected actions. [Independent key validation](../neural-label.lang) checks the names against spans and the expected action against the role mapping. No second human annotator reviewed the semantics. Package identity and permission to disclose a real person's data are outside this task.

## Bank and controls

The [design audit](../dispatch-design.lang) checks the [bank](design.json) against all 456 earlier M5 sentences for exact reuse. There are 72 fresh pairs and 144 distinct sentences.

- The 36 positives cover six movements six times each. The four dispatch and receipt combinations occur nine times each.
- The 36 negatives have 12 role swaps, 12 plans and 12 cancellations. Each of the three possible role swaps occurs four times. Each plan and each cancellation has a completed partner.
- Each of the six mention orders occurs six times per side for positives and for negatives. In each panel, cases 09 and 11 form one matched group and 10 and 12 form another. Each group uses the same people, role assignments, name order and item across all four events. The audit checks the names, order and events. The author matched item and wording. Each name order occurs in two groups.
- Re-run [J03](../status/README.md#how-j03-passed-both-checkers) and [P05](../direction/README.md#why-the-guard-blocked-p05) with both instructions. The audit checks these two questions and keys against their original rows. Repeated items and names make the observations dependent.

## Scoring and verification

[Certificates](../dispatch-study.lang) take only the questions and the two reply pools. Each reader supplies its own roles and statuses to the same circuit, policy and reference. The scorer opens the key after both proof runs succeed. The [comparison](../dispatch-compare.lang) reconstructs both sets of decisions from the complete prompt archives, checks the results and requires both proof records in approval order. [Offline replay](../dispatch-verify.lang) regenerates the design, seven proof archives, seven result files and the summary, comparing all 16 outputs byte for byte.

- A faithful transfer has the exact movement and target field, all six roles and both statuses right. An exact movement alone can follow a mistaken reading.
- A false transfer is a wrong movement or field on a positive or any approval on a negative. A miss is a refusal on a positive. An approval with a reading error counts independently, even if also false.
- List IDs unique to each reader and shared by both for faithful transfers, false transfers, approvals with reading errors and misses. Report previously correct bindings lost, retained and gained for each role and for whole triples. Use admitted sentences for role transitions. An ungrounded triple earns no correct bindings.
- Count status predictions by event, including unknown, invalid and skipped. For matched groups report the IDs with all four statuses correct and the subset with all twelve role assignments also correct. These diagnostics do not change the decision rule.

The proofs certify the field action conditional on the model's reading. They cannot establish the truth of a reading.
