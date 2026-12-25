# Independent shipment reports

Does the [fixed dispatch check](../clauses/PROTOCOL.md#what-can-change) help when a different writer chooses the wording? The unit of evaluation is one pair of reports about the same three people. The writing task concerns each report separately.

## Before writing

Freeze this procedure, the exact brief below, [event facts](../report-bank.lang), [numbered assignments](assignments.json) and the [key generator](../report-key.lang) in Git. The [audit](../report-assign.lang) fixes 72 pairs across six panels. The 36 positives cover all nine ordered pairs of dispatch, departure and receipt four times each. The 36 negatives include four of each role swap plus six plans, six cancellations, six conditions and six denials. The last four events occur three times on each side. There are twelve cargo items, each used once per panel. Mention order and movement frequencies are unconstrained.

One separate writing agent (GPT-6.1-sol, fresh context) receives only the brief and the 144 lines in `cards`, in ticket order. The [assignment algorithm](../report-sheet.lang) puts partners 53 or 91 lines apart. It hides IDs, source versus target, pairings, expected decisions and movements. The writer has no project history or examples. It may read only the two standalone lists of 72 lines and write its own output. It may not consult the repository, run the check, use a service or ask another agent. Logistics about the output file and permitted tools are separate from the brief. This is prompt isolation within a shared environment. The writer can still notice that some people recur.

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

## Before evaluation

Review every sentence and both sides of every pair against the ticket facts. Do this without running the reader, mention extractor or dispatch check on the new text. Account for all 144 reports. Preserve the original submission. Ask the same writer for a correction only for a missing, duplicated or malformed entry, a broken name, an omitted or changed fact, an unsupported additional event or a genuinely unresolved assignment. Show only the affected tickets and factual issue. Keep every attempt and its reason. No replacements or exclusions. If factual validity cannot be established, stop before evaluation and report the problem.

The key requires each of the three distinct names once, using the existing span sorter. It allows possessives. Compute the expected field movement from the actual mention order by a six-way case analysis and check it independently by person. Departure and dispatch both mean a shipment has taken place. Keep their counts distinct. A condition or denial is keyed as unknown. Neither grants permission to transfer. Check for exact reuse against the prior bank and within the new one. Report any duplicates without rewriting them. Never use coverage, skips, reader output or transfer success to select text.

Freeze the complete bank, keys, evaluation code and settings before the first reader call. Compare the unchanged joint reader with the same replies plus the unchanged check under the [prior decision rule](../clauses/PROTOCOL.md#decision-rule). Count skipped sides and report status errors on refusals. Measure grammar coverage with the correct names independently of the reader's status or bindings. Separate all five historical controls. Require a strict fresh gain without lost faithful transfers, changed role assignments or increases in either error count, all control requirements, full circuit agreement and both proofs for every approval. Otherwise keep the recommendation limited to controlled reports.
