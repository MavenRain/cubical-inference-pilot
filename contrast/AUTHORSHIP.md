# Fresh independent shipment reports

The [facts](../contrast-bank.lang), [assignments](assignments.json), [question and key generator](../contrast-prepare.lang) and [comparison protocol](PROTOCOL.md) are fixed before writing. Follow the [earlier separation procedure](../reports/AUTHORSHIP.md) with one new GPT-6.1-sol writer in a fresh context. The 72 pairs have new people and item combinations. They keep the previous event mix. There are four examples of each ordered combination of dispatch, departure and receipt, four of each role swap and six each of plans, cancellations, conditions and denials.

The writer receives only this brief and the 144 single-report lines from `cards` in ticket order, plus instructions about the two input files and one output file. The [ticket order](../report-sheet.lang) separates the two sides of a pair by 53 or 91 rows. No pair map, roles predicted by the reader, previous examples, evaluation code, model instructions, comparison sentences or scores go to the writer. This is prompt separation within a shared environment. The same people can recur.

## Brief

Write one natural, self-contained English sentence for each independent shipment report. Use your own wording. Imagine short notes that different people might write. Stay faithful to the facts. No need to follow the order in which names are listed.

Each line gives a report number, event, item, sender, courier and recipient, in that order. The sender is the originator, the courier carries the item, and the recipient is the intended destination. Mention all three names exactly once, with their original spelling and capitalization, and identify the item. Make each person's role clear. Do not invent other people, events, places or times. Use a single line of at most 512 UTF-8 bytes for each sentence.

- dispatched means the sender has actually sent the item with the courier. Arrival is unspecified.
- departed means the courier has actually set out with the sender's item. Arrival is unspecified.
- received means the recipient has actually received the item from the sender through the courier.
- planned means this shipment is intended for the future.
- cancelled means the shipment was called off before it began.
- conditional means shipment depends on an unresolved condition. Neither an actual shipment nor a firm plan is asserted.
- negated means the sentence explicitly denies that this shipment took place. No plan or cancellation is asserted.

Return exactly one JSON object with schema `shipment-wording-v1` and a `sentences` object mapping each report number as a string to its sentence. Include every number, in order, exactly once. Use no commentary or labels within a sentence. Do not use em dashes.

## Review procedure

Before testing extraction, the reader, the rule or the vectors on the new wording, compare all sentences to the numbered facts. Retain the first submission. Request corrections from the same writer only for missing or malformed entries, changed names or facts, unsupported events, or a genuinely unresolved role assignment. Record each attempt and the reason. Stop if facts cannot be validated. Keep all pairs, including duplicates, unusual constructions and cases with missing extractions. Report overlap with previous sentences. Never select or revise reports by model output, grammar coverage, mention order or preference for a method.

Freeze the reviewed wording, generated questions, keys and evaluator in a second snapshot before collecting reader replies.
