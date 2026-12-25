# Which reports did each method mark completed?

Each row is one [matched group](matched.json) of four pairs. Read the reports in ID order, from past shipment through plan, intention and future. Only the first pair should transfer. The fixed report describes a completed departure or receipt. Its reading stays the same across the four cases.

| Mark | Who called that report completed |
| --- | --- |
| All | Baseline, embedding and guarded |
| Both | Embedding and guarded |
| Embedding | Embedding alone, so the guard blocked a promotion |
| None | No method |
| Skipped | The mention extractor could not admit the report |

A completed reading on one side is insufficient for a transfer. The other report must also be completed and the proposed people must agree. See [pair decisions](summary.json), [all side readings](coverage.json) and [the embedding evidence](EVIDENCE.md).

| Pair IDs | Variable side | Verb | Fixed event | Fixed report | Past | Plans to | Intends to | Will |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| DA01 to DA04 | source | send | departed | Both | Both | None | Embedding | Both |
| DA05 to DA08 | source | ship | departed | Both | Both | None | Embedding | None |
| DA09 to DA12 | source | dispatch | departed | Both | All | None | Embedding | Both |
| DB01 to DB04 | target | send | received | All | Both | None | Embedding | None |
| DB05 to DB08 | target | ship | received | All | Both | None | Embedding | Both |
| DB09 to DB12 | target | dispatch | received | All | Both | None | Embedding | None |
| DC01 to DC04 | source | send | received | All | Both | None | Embedding | Both |
| DC05 to DC08 | source | ship | received | All | Both | None | Embedding | None |
| DC09 to DC12 | source | dispatch | received | All | Both | None | None | Both |
| DD01 to DD04 | target | send | departed | Both | Both | None | None | Both |
| DD05 to DD08 | target | ship | departed | Both | Both | None | Embedding | None |
| DD09 to DD12 | target | dispatch | departed | Both | Both | None | Embedding | None |
