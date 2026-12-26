# Independent writing procedure

The [fact bank](../named-bank.lang) holds 48 synthetic pairs. The [numbered assignment](assignments.json) separates the writing instructions from the pair map. Use a fresh GPT-6.1-sol writing agent without conversation history. Give it only the brief below, the 96 individual numbered cards in ticket order, and instructions for reading two input files and writing one submission. No pair map, matched sentences, earlier studies, model output, comparison or other project files. The [numbering scheme](../report-sheet.lang) intentionally leaves gaps.

## Brief

Write one natural, self-contained English sentence for each independent shipment report. Use your own wording. Imagine short notes that different people might write. Stay faithful to the facts. No need to follow the order in which names are listed.

Each line gives a report number, event, item, sender, courier and recipient, in that order. Some reports also have a final instruction. The sender is the originator, the courier carries the item, and the recipient is the intended destination. Mention all three names exactly once, with their original spelling and capitalization, and identify the item. Make each person's role clear. Do not invent other people, events, places or times. Use a single line of at most 512 UTF-8 bytes for each sentence.

- dispatched means the sender has actually sent the item with the courier. Arrival is unspecified.
- dispatched with the final word laterSent means the sender made arrangements first and then actually sent the item. Express both steps in the sentence. Name each person just once.
- dispatched with the final word carrying means the sender has actually sent the item. Make clear who is carrying it for the sender. No arrival is asserted. Use your own words.
- departed means the courier has already left with the sender's item. Explicitly say that delivery to the recipient is still ahead. Vary the wording naturally.
- received means the recipient has actually received the item from the sender through the courier.
- planned by itself means an intention to send, without actual dispatch.
- planned with a final word means the sender is firmly committed to a future shipment. An arrangement has already been made, a promise has already been given, or a shipment date has already been scheduled, according to the final word. The shipment itself has yet to begin. Use your own natural expressions, varying how you convey these facts. No literal phrase is required.
- cancelled means the shipment was called off before it began.
- conditional means shipment depends on an unresolved condition. Neither an actual shipment nor a firm plan is asserted.
- negated means the sentence explicitly denies that this shipment took place. No plan or cancellation is asserted.

Return exactly one JSON object with schema `shipment-wording-v1` and a `sentences` object mapping each report number as a string to its sentence. Include every number, in order, exactly once. Use no commentary or labels within a sentence. Do not use em dashes.

## Before evaluating

Save the first submission. Compare every sentence with the assigned names, roles, item, event and wording instruction before extraction or scoring. Ask the same writer for a correction only for missing, malformed, ambiguous or factually inconsistent entries, including failure to follow an explicit wording constraint. Preserve every attempt and identify the reason. Do not select or edit wording based on mention order, extraction, a rule match, similarity, response or outcome.

Keep repetitions, skips and their partners. Report exact reuse against earlier studies. Freeze the wording, questions, labels, evaluation code and replay before model collection, as specified in the [protocol](PROTOCOL.md).
