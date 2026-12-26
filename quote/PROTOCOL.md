# M5 evidence of completion

Can a frozen reader distinguish a completed shipment from a commitment to ship by quoting the original report? This is a controlled synthetic study following the [sender comparison](../sender/README.md). Freeze this protocol, the [prompt](../quote-prompt.lang), [evidence checks](../quote-rule.lang), [matched pairs](matched.json), [individual assignments](assignments.json) and [writing brief](AUTHORSHIP.md) before independent writing. Freeze all reports, labels, scoring and replay code before model collection.

## One change

Compare three readings of the same reports.

1. **Baseline** uses the frozen [copy reader](../mention-prompts.lang) and [dispatch check](../clause-rule.lang).
2. **Guarded** is the [sender method](../sender/PROTOCOL.md#one-change). A planned reading with three grounded roles can become completed only for a unique dispatch, departure or receipt winner among the [eight references](../sender/anchors.json), subject to both the intention and sender checks.
3. **Quoted** asks [frozen Qwen](../quote-prompt.lang) for evidence only where Guarded promotes a reading. Withhold the promotion on abstention, malformed output, mismatched actor or ungrounded quotation. Keep the original planned status in each case. Leave every other decision and all proposed roles unchanged.

Hold the initial model replies, role masking, embedding inputs, eight signed scores, [fixed circuit](../neural/README.md), symbolic check, both proof checkers and [M4 selector](../ranking/README.md) constant. No training, weight changes, extra references, new promotion paths, score thresholds or test-time prompt revisions.

## Evidence

Give Qwen one original sentence and its proposed sender, courier and recipient. Omit the partner, case ID, initial status, score, winning reference and label. Ask for one event, actor and contiguous quotation containing the actor and the assertion, including qualifications. An explicit abstention is `abstain` with empty actor and quote. Require exactly three string fields. A malformed model answer with a valid response envelope is a refusal to promote. A missing exchange or a damaged archive invalidates the run.

| Event | Required actor | What must already have happened |
| --- | --- | --- |
| dispatch | sender | The sender sent the item. |
| departure | courier | The courier set out with the item. Delivery can still be ahead. |
| receipt | recipient | The recipient got the item. |

The [checker](../quote-rule.lang) binds the event to that role and compares the name exactly. Align the unique actor token in the quote and original, using the existing possessive convention. Require at least two tokens, no surrounding whitespace, an exact substring and no cut through either boundary token. Record half-open character offsets. The event may differ from the nearest reference. Both are attempting to justify completed status.

These tests establish the identity of the text and actor under the proposed roles. They cannot establish the meaning of the passage. Audit each distinct response against the separate fact key after scoring. Check the event and actor separately, inspect the exact passage with its context, and distinguish an unsupported claim from a mismatch elsewhere in the proposed roles. Keep wrong claims in the results. No audit judgment changes a decision.

## Fresh sample

| Sample | Pairs | Should transfer | Should refuse |
| --- | ---: | ---: | ---: |
| JA through JD, matched | 48 | 12 | 36 |
| KA through KD, independently worded | 48 | 18 | 30 |
| Fresh total | 96 | 30 | 66 |
| Historical controls, reported separately | 5 | 3 | 2 |

Each of the 12 matched groups varies only one verb phrase. Compare actual dispatch with “has arranged to”, “has promised to” and “is scheduled to”. Use send, ship and dispatch in each panel. JA and JC vary the source, JB and JD the target. JA and JD have a departure with delivery ahead as the fixed partner. JB and JC have a receipt. Retain all repeated partners.

The [independent sample](../quote-bank.lang) has two of each ordered pair of completed events, two of each pairwise role swap, three ordinary intentions, three cancellations, three conditions and three denials. Its 12 firm future dispatches have four arrangements, four promises and four scheduled shipments, two on each side per category. The blinded writer chooses the expressions. A departure always includes pending delivery. Report exact reuse against earlier studies, repeated text and all skips. No selection by model behavior.

## Collection order

Use the shared local Ollama service only. Check models and workers before each batch. Defer when another model is loaded, a worker is stopping or ownership is unclear.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

1. Visit JA, JB, JC, JD, KA, KB, KC, KD and the [five controls](../clauses/regression-questions.json) in order. Traverse each panel in file order, source first. Collect one copy reply per distinct admitted original in each panel, in first occurrence order. Reuse it for all repeats.
2. After Qwen releases its worker, embed the eight unchanged documents and one masked query per distinct eligible original per panel, in order. Keep separate queries for different texts that mask alike. Preserve the document and query prefixes. Store JSON `null` and skip the call for an empty query list. Use [ordered 768-dimensional cosine](../benchmark/cosine.sql) in signed billionths. Freeze the Guarded decisions before asking for evidence.
3. After the embedding worker releases, ask Qwen once for each distinct original promoted by Guarded in first occurrence order. Require consistent proposed roles on repeats and reuse the answer. An empty schedule makes no calls. Never ask for a skipped, unpromoted or already completed report. Bind the response archive to the exact ordered prompts and settings.

Use temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and 60 second keep-alive for both Qwen tasks. Record interruptions. Never retry an observed reply. Do not give the model any labels. Generate proofs before grading.

## Decision

Use the [existing definitions](../contrast/PROTOCOL.md#measurement) of faithful and false transfers, reading errors and status errors. Separate pair decisions from report occurrences, including reports on refused pairs. Report additions and losses by ID against both comparisons, status and role errors, control decisions, actual calls, reused answers, explicit abstentions and each kind of failed evidence check. Measure firm future dispatches separately from actual departures with delivery pending. Separate matched and independent reports. A false completion is an uncompleted event read as completed, even on a refused pair.

Prefer Quoted only if all of the following hold.

1. Strictly fewer false completions than Guarded across the 48 firm future reports. Preserve every faithful Guarded transfer including controls.
2. Strictly more faithful transfers than baseline on the 96 fresh pairs, no lost baseline success, no role changes, no increase in false transfers or approvals with reading errors, and no new false completion of a plan, future, cancellation, condition or denial, including controls and refusals.
3. Preserve every faithful baseline control. Refuse W07 and X09. Refuse V03 and J03 or issue faithful `102/IHN` transfers. P05 must be a faithful `201/INH`.

Otherwise retain the baseline. Require all shared records to agree, Quoted promotions to be a subset of Guarded promotions, symbolic agreement, and both Errand and Rzk checks for every issued action. Missing or inconsistent records and failed replay invalidate the study. The proofs check movement of role fields under a proposed reading. The separate labels test that reading.
