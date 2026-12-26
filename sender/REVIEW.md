# Independent reports

Commit `8b3cd8e2bbd2a32692bae60dbfb921bd80395d97` froze the [protocol](PROTOCOL.md), [rule](../sender-rule.lang), [matched cases](matched.json), [individual assignments](assignments.json) and [writing brief](AUTHORSHIP.md) before the writer received the facts.

A fresh GPT-6.1-sol agent started with no conversation history. It received only the brief and two lists of 48 individual cards in ticket order, with file instructions. It had no pair map, matched wording, earlier examples, scoring rule or model output. It returned [one submission](wording.json), SHA-256 `34f61196681f4c317afd33f2e6e7b200bb93492e79b2e5fb3a34e6e2bdb9b77d`. The writer reported no missing or uncertain facts.

I checked all 96 sentences against the assigned event, participants, item and wording instruction before extraction or inference. I accepted each on the first attempt. For instance, ticket 170 says Ned is to send the compass. Ticket 160 says Owen is scheduled to send the spatula. Both describe future dispatch. Ticket 154 says Ines has already left carrying Damian's chisel and delivery to Rosa is pending. All 23 independent departures indicate that the courier has left and delivery is still ahead. No sentence was omitted, edited or returned to the writer.

[Validation](validation.json) ties the question and answer files to the facts. The [reuse audit](design.json) found no exact match between 192 fresh occurrences and 1,392 earlier occurrences. All 96 independent reports are distinct. The 12 repeated texts are the shared partners in the matched groups. The two earlier matched studies also used shared partners. The [historical check](../sender-history.lang) verifies their group structure and retains each occurrence.

This is a controlled synthetic comparison with one model writer. The independent wording constraints intentionally elicit six future constructions and departures with delivery pending. Repeated constructions and shared facts limit generalization. Treat the 12 matched groups as related observations. The five historical controls are separate.
