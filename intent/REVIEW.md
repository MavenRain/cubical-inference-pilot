# Independent reports

Commit `42d419206f7e808242b0662468d31564dcfc0384` fixed the experiment, predicate, [matched cases](matched.json), [assignments](assignments.json) and [writing brief](AUTHORSHIP.md) before the writer received any facts.

A fresh GPT-6.1-sol agent started without conversation history. It received the brief and the 72 individual cards in two numbered lists of 36. It had no pair map, matched wording, earlier examples, model output or scoring rule. It returned [one submission](wording.json), SHA-256 `68e5754712a93a75133399676377a7b9bc21a4582d9ec62ce4625f4ec637b676`. The writer reported no missing or uncertain facts.

I compared each sentence to its assigned event, item, sender, courier and recipient before extraction or inference. I accepted all 72 on the first attempt. I treated the originator of an item in a departure or receipt as its sender when identified by a possessive, as in report 103. No sentence was edited, omitted or returned to the writer. The [validation](validation.json) ties both arms of each pair to their assignments.

The [reuse audit](design.json) compares all 168 fresh sentence occurrences with 1,032 earlier occurrences. It found no exact historical matches. All 12 repeated texts are the fixed partners in the matched groups. None of the 72 independently worded sentences repeat. The five historical controls are evaluated separately.

This is one model writer working from synthetic assignments. Similar sentence patterns and shared event facts are expected. The 48 matched pairs share 12 partners. Treat the results as a test of specific wording and decisions, without an independence assumption across pairs.
