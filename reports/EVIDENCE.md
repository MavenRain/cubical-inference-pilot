# Dispatch evidence in independent reports

Every row changed from `planned` to `completed`. Each link opens the proof archive for its panel. The name columns follow semantic role order. The offsets in `[start, end)` count text positions from zero in the displayed sentence and exclude the end.

[Results](README.md) · [Frozen constructions](../clauses/PROTOCOL.md#what-can-change) · [Coverage](coverage.json)

## Fresh pairs

| Pair | Side | Form | Sentence | Verb | Sender | Courier | Recipient |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [BE01](be-proofs.json) | source | addressed | Dom dispatched the book to Karl through Clara. | dispatched [4, 14) | Dom [0, 3) | Clara [40, 45) | Karl [27, 31) |
| [BF01](bf-proofs.json) | target | addressed | Bette dispatched the notebook to Anita through Dean. | dispatched [6, 16) | Bette [0, 5) | Dean [47, 51) | Anita [33, 38) |
| [BF06](bf-proofs.json) | target | addressed | Min sent the parcel to Jane through Todd. | sent [4, 8) | Min [0, 3) | Todd [36, 40) | Jane [23, 27) |
| [BF08](bf-proofs.json) | target | addressed | Stefan sent the box to Bert via Joan. | sent [7, 11) | Stefan [0, 6) | Joan [32, 36) | Bert [23, 27) |

## Regression pairs

No statuses changed.
