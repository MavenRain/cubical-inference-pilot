# Independent writing procedure

The [matched reports](matched.json) and the [independent facts](../intent-bank.lang) are separate samples. The latter contain 36 pairs, with two of each of the nine ordered combinations of dispatch, departure and receipt, two of each role swap and three each of plans, cancellations, conditions and denials. The writer receives no matched sentences.

Use a new GPT-6.1-sol writing agent with no prior conversation. Give the writer only the brief below, the 72 numbered lines from `cards` in [the assignments](assignments.json) and instructions for the two input files and one output file. Withhold the pair map, other project files, previous writers' text, the rule, model responses and comparison. The [ticket permutation](../report-sheet.lang) uses a subset of the previous numbering range. Supply only the numbers in the list.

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

## Before evaluating

Compare every submission to its individual facts before running extraction or model inference on it. Retain the first submission. Ask the same writer to repair an entry only for a missing report, invalid format, altered facts, ambiguous roles or changed names. Record all attempts and reasons. Never select or edit wording using rule coverage, extraction success, scores or mention order. Keep duplicates, abstentions and their partners.

Freeze all sentences and their keys, the matched and historical groups, the evaluation code and the replay procedure before collecting replies. See the [study protocol](PROTOCOL.md).
