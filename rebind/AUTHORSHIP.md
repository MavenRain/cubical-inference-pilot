# Independent writing procedure

The [fact bank](../rebind-bank.lang) holds 48 synthetic pairs. The [numbered assignment](assignments.json) separates the writing instructions from the pair map. Use a fresh writing agent without conversation history. Give it only the brief below, the 96 individual numbered cards in ticket order, and instructions for reading two input files and writing one submission. No pair map, matched sentences, earlier studies, model output, comparison or other project files. The [numbering scheme](../report-sheet.lang) intentionally leaves gaps.

## Brief

Write one natural, self-contained English sentence for each independent shipment report. Use your own wording. Imagine short notes that different people might write. Stay faithful to the facts. No need to follow the order in which names are listed.

Each line gives a report number, event, item, sender, courier and recipient, in that order. The final word adds a detail. The sender is the originator, the courier carries the item, and the recipient is the intended destination. Mention all three names exactly once, with their original spelling and capitalization, and identify the item. Make each person's role clear. Do not invent other people, events, places or times. Use a single line of at most 512 UTF-8 bytes for each sentence.

- dispatched plain means actual dispatch by the sender with the courier. Arrival is unspecified.
- dispatched laterSent means arrangements were made first and the sender then actually sent the item. Express both steps.
- departed means the courier has already left with the item from the sender. Make clear that delivery to the recipient is still ahead.
- received means the recipient actually got the item from the sender through the courier.
- For departed and received, senderOwns, recipientOwns and courierOwns indicate who owns the item. Convey this alongside the three roles. For example, if someone owns an item, another person can still be the one who sends it. Use any natural construction.
- planned commitment means a firm commitment to a future shipment, such as an arrangement or promise. The shipment itself has yet to begin.
- negated denial means an explicit denial that this shipment took place. No plan or cancellation is asserted.

Return exactly one JSON object with schema `shipment-wording-v1` and a `sentences` object mapping each report number as a string to its sentence. Include every number, in order, exactly once. Use no commentary or labels within a sentence. Do not use em dashes.

## Before evaluating

Save the first submission. Compare every sentence with the assigned names, roles, item, event and wording instruction before extraction or scoring. Ask the same writer for a correction only for missing, malformed, ambiguous or factually inconsistent entries, including failure to follow an explicit wording constraint. Preserve every attempt and identify the reason. Do not select or edit wording based on mention order, extraction, a rule match, similarity, response or outcome.

Keep repetitions, skips and their partners. Report exact reuse against earlier studies. Freeze the wording, questions, labels, evaluation code and replay before model collection, as specified in the [protocol](PROTOCOL.md).
