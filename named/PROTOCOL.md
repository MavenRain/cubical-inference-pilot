# M5 named action comparison

Does asking about each named person's action distinguish an actual dispatch from a commitment without losing correct transfers? The [previous comparison](../quote/README.md) found six accepted quotations of future commitments and two rejected dispatches with the wrong actor in the reply.

Freeze this protocol, the [new prompt](../named-prompt.lang), [matched reports](matched.json), [fact bank](../named-bank.lang), [assignment](assignments.json) and [writing procedure](AUTHORSHIP.md) before independent writing. Freeze the resulting reports, labels, scoring and replay before collecting model replies.

## One change

Compare four methods in the same run.

1. **Baseline** uses the [copy reader](../mention-prompts.lang) and [dispatch check](../clause-rule.lang).
2. **Guarded** uses the [sender method](../sender/PROTOCOL.md#one-change). A planned reading with three grounded roles can become completed if one of eight references wins outright, it indicates dispatch, departure or receipt and both the intention and sender checks allow it.
3. **Quoted** uses the [original evidence prompt](../quote-prompt.lang) and [checker](../quote-rule.lang) on Guarded promotions.
4. **Named** adds an `alternatives` object to the user prompt for the same promotions. It asks whether the proposed sender already sent the item, the courier already set out, or the recipient already got it. Each question names the person and contrasts an action with a commitment or expectation. An explicit fourth alternative asks for abstention. The winning vector does not select the event.

Keep the system message, model, settings, response schema, parser, checker and refusal policy identical for both evidence arms. Give each the original sentence and proposed roles. Exclude the partner, case ID, labels, scores, previous replies and decisions. Always start each arm from Guarded, including when the first evidence arm declined a promotion. No training, score tuning, role changes or new routes to promotion.

In both arms require the claimed actor to match the fixed role for the event. Use the [same exact quotation and boundary checks](../quote/PROTOCOL.md#evidence). Abstention, malformed content, an actor mismatch or failed grounding leaves the reading planned. Count these outcomes separately. Missing or mismatched exchanges invalidate the run. Check the claim against the separate event and actor labels after grading, inspect the passage in context, and report disagreements even if the pair is refused. The audit cannot alter an outcome.

## Fresh sample

| Sample | Pairs | Should transfer | Should refuse |
| --- | ---: | ---: | ---: |
| LA to LD, matched | 48 | 24 | 24 |
| MA to MD, independently worded | 48 | 18 | 30 |
| Fresh total | 96 | 42 | 54 |
| Historical controls, separate | 5 | 3 | 2 |

Each of the [12 matched groups](../named-matched.lang) fixes the people, item and partner. Compare actual dispatch, an arrangement, a promise and dispatch after making arrangements. Each panel covers send, ship and dispatch. LA and LC vary the source. LB and LD vary the target. LA and LB name the courier after “through”. LC and LD describe the courier carrying the item. LA and LD pair each variation with a departure before arrival. LB and LC use a receipt.

The independent sample includes two of each ordered pair of completed events, two of each pairwise role swap, 12 future dispatches (four each of arrangements, promises and schedules), and three each of intentions, cancellations, conditions and denials. Six actual dispatches follow earlier arrangements, and six emphasize who carries the item. Each of these two groups has three reports on each side. All departures specify that delivery is still ahead. Count all repeated reports and skips. Check exact reuse against all earlier panels in the [quotation study's history](../quote-history.lang) plus that study's eight fresh panels. Reserve previous samples for diagnosis, except for the [five controls](../clauses/regression-questions.json).

## Collection order

Use the shared local Ollama service only. Check models and workers before each batch. Defer when another model is loaded, a worker is stopping or ownership is unclear.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

1. Run LA, LB, LC, LD, MA, MB, MC, MD and the controls in order, source before target. Ask once per distinct admitted original within a panel in order of first appearance. Reuse the reply for repeats.
2. After Qwen releases its worker, embed the [eight unchanged documents](../quote/anchors.json) and one masked query per distinct eligible original per panel. Keep separate rows for distinct originals with the same masked wording. Use the same prefixes, [ordered 768-dimensional cosine](../benchmark/cosine.sql) and signed billionths. For an empty query list use JSON `null` without a call.
3. Freeze Guarded and its ordered schedule. Ask for evidence once per distinct promoted original in order of first occurrence, first for all Quoted requests and then for all Named requests. Require identical proposed roles on repetitions and reuse responses only within an arm. A zero-length schedule makes no calls. Verify each archive against its own ordered prompts and settings. Keep all replies, including abstentions and errors.

Both Qwen tasks use temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and a 60 second keep-alive. Log interruptions. Never retry an observed reply. An interrupted collection invalidates the run. Deferring before a batch starts consumes no attempt.

## Decision

Use the [existing measures](../contrast/PROTOCOL.md#measurement). Report faithful transfers, false transfers, approvals with reading errors, paired gains and losses by ID, role errors, status errors on admitted reports including refusals, and calls and reuse. Separate matched, independent and control outcomes. Break out the 36 firm future reports, 18 dispatches after arrangements, dispatches mentioning who carries the item, and departures before arrival. Count each report occurrence. One partner can recur four times.

Prefer Named only if every condition holds.

1. Strictly fewer incorrect completed readings than Quoted on the 36 firm future reports. Preserve every faithful Guarded and Quoted transfer, including controls.
2. More faithful transfers than baseline on the 96 fresh pairs, no lost baseline success, no role changes, no increase in false transfers or approvals with reading errors and no new false completion of a future shipment, intention, cancellation, condition or denial on any pair.
3. Preserve every faithful baseline control. Refuse W07 and X09. Refuse V03 and J03 or issue faithful `102/IHN` transfers. Issue a faithful `201/INH` for P05.

Otherwise keep the baseline. Require identical initial replies, masks, scores, Guarded promotions, circuit and M4 selector across comparisons. Require each evidence arm to be a subset of Guarded. Check symbolic agreement and both Errand and Rzk proofs for every issued action before grading. Missing records, disagreement or failed replay invalidate the study. Proofs check the field transfer under the supplied reading. The labels test whether that reading fits the words.
