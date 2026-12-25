# Dispatch evidence by sentence

Every row changed from `planned` to `completed`. Each link opens the proof archive for its panel. The name columns follow semantic role order. The offsets in `[start, end)` count text positions from zero in the displayed sentence and exclude the end.

[Results](README.md) · [Frozen constructions](PROTOCOL.md#what-can-change) · [Machine-readable comparison](summary.json)

## Fresh pairs

| Pair | Side | Form | Sentence | Verb | Sender | Courier | Recipient |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [AA01](aa-proofs.json) | source | outbound | Tess sent the kit via Rudy to Lena. | sent [5, 9) | Tess [0, 4) | Rudy [22, 26) | Lena [30, 34) |
| [AA01](aa-proofs.json) | target | handoff | Tess handed the kit to Rudy for delivery to Lena. | handed [5, 11) | Tess [0, 4) | Rudy [23, 27) | Lena [44, 48) |
| [AA05](aa-proofs.json) | target | pickup | Ari collected the chart from Lila for delivery to Noel. | collected [4, 13) | Lila [29, 33) | Ari [0, 3) | Noel [50, 54) |
| [AA06](aa-proofs.json) | source | addressed | Kurt shipped the lamp to Omar through Bea. | shipped [5, 12) | Kurt [0, 4) | Bea [38, 41) | Omar [25, 29) |
| [AA07](aa-proofs.json) | source | outbound | Joan dispatched the tube through Elio to Iris. | dispatched [5, 15) | Joan [0, 4) | Elio [33, 37) | Iris [41, 45) |
| [AA09](aa-proofs.json) | target | outbound | Willa sent the parcel via Joel to Abel. | sent [6, 10) | Willa [0, 5) | Joel [26, 30) | Abel [34, 38) |
| [AA10](aa-proofs.json) | source | addressed | Eden dispatched the file to Greta through Leo. | dispatched [5, 15) | Eden [0, 4) | Leo [42, 45) | Greta [28, 33) |
| [AA11](aa-proofs.json) | target | outbound | Willa sent the folder via Joel to Abel. | sent [6, 10) | Willa [0, 5) | Joel [26, 30) | Abel [34, 38) |
| [AA12](aa-proofs.json) | source | addressed | Eden shipped the crate to Greta via Leo. | shipped [5, 12) | Eden [0, 4) | Leo [36, 39) | Greta [26, 31) |
| [AB01](ab-proofs.json) | source | addressed | Seth dispatched the bag to Alan via Nia. | dispatched [5, 15) | Seth [0, 4) | Nia [36, 39) | Alan [27, 31) |
| [AB01](ab-proofs.json) | target | addressed | Seth sent the bag to Alan by way of Nia. | sent [5, 9) | Seth [0, 4) | Nia [36, 39) | Alan [21, 25) |
| [AB03](ab-proofs.json) | target | handoff | Elsa gave the cable to Ross for delivery to Jay. | gave [5, 9) | Elsa [0, 4) | Ross [23, 27) | Jay [44, 47) |
| [AB09](ab-proofs.json) | source | addressed | Rex sent the poster to Joy through Isla. | sent [4, 8) | Rex [0, 3) | Isla [35, 39) | Joy [23, 26) |
| [AB10](ab-proofs.json) | target | pickup | Amy took the package from Roy for delivery to Clive. | took [4, 8) | Roy [26, 29) | Amy [0, 3) | Clive [46, 51) |
| [AB11](ab-proofs.json) | source | addressed | Rex shipped the canvas to Joy via Isla. | shipped [4, 11) | Rex [0, 3) | Isla [34, 38) | Joy [26, 29) |
| [AB12](ab-proofs.json) | target | pickup | Amy collected the parcel from Roy for delivery to Clive. | collected [4, 13) | Roy [30, 33) | Amy [0, 3) | Clive [50, 55) |
| [AC01](ac-proofs.json) | source | pickup | Lyle took the box from Cara for delivery to Ira. | took [5, 9) | Cara [23, 27) | Lyle [0, 4) | Ira [44, 47) |
| [AC01](ac-proofs.json) | target | pickup | Lyle collected the box from Cara for delivery to Ira. | collected [5, 14) | Cara [28, 32) | Lyle [0, 4) | Ira [49, 52) |
| [AC02](ac-proofs.json) | source | addressed | Len shipped the bundle to Bess via Fiona. | shipped [4, 11) | Len [0, 3) | Fiona [35, 40) | Bess [26, 30) |
| [AC04](ac-proofs.json) | source | handoff | Gail passed the map to Owen for delivery to Hank. | passed [5, 11) | Gail [0, 4) | Owen [23, 27) | Hank [44, 48) |
| [AC07](ac-proofs.json) | source | pickup | Gwen took the notebook from Troy for delivery to Otto. | took [5, 9) | Troy [28, 32) | Gwen [0, 4) | Otto [49, 53) |
| [AC07](ac-proofs.json) | target | handoff | Gwen handed the notebook to Troy for delivery to Otto. | handed [5, 11) | Gwen [0, 4) | Troy [28, 32) | Otto [49, 53) |
| [AC09](ac-proofs.json) | target | pickup | Finn took the kit from Bela for delivery to Gina. | took [5, 9) | Bela [23, 27) | Finn [0, 4) | Gina [44, 48) |
| [AC11](ac-proofs.json) | target | pickup | Finn collected the vase from Bela for delivery to Gina. | collected [5, 14) | Bela [29, 33) | Finn [0, 4) | Gina [50, 54) |
| [AD03](ad-proofs.json) | source | handoff | Gus released the package to Mona for delivery to Edna. | released [4, 12) | Gus [0, 3) | Mona [28, 32) | Edna [49, 53) |
| [AD03](ad-proofs.json) | target | pickup | Mona collected the package from Gus for delivery to Edna. | collected [5, 14) | Gus [32, 35) | Mona [0, 4) | Edna [52, 56) |
| [AD04](ad-proofs.json) | target | addressed | Lara dispatched the cable to Elin via Jasper. | dispatched [5, 15) | Lara [0, 4) | Jasper [38, 44) | Elin [29, 33) |
| [AD05](ad-proofs.json) | source | addressed | Vince sent the poster to Rose via Judy. | sent [6, 10) | Vince [0, 5) | Judy [34, 38) | Rose [25, 29) |
| [AE02](ae-proofs.json) | source | outbound | Kira sent the canvas through Omar to Holly. | sent [5, 9) | Kira [0, 4) | Omar [29, 33) | Holly [37, 42) |
| [AE02](ae-proofs.json) | target | addressed | Kira shipped the canvas to Holly by way of Omar. | shipped [5, 12) | Kira [0, 4) | Omar [43, 47) | Holly [27, 32) |
| [AE05](ae-proofs.json) | source | pickup | Nina took the drum from Boris for delivery to Ralph. | took [5, 9) | Boris [24, 29) | Nina [0, 4) | Ralph [46, 51) |
| [AE06](ae-proofs.json) | target | handoff | Linda handed the packet to Tyler for delivery to Elma. | handed [6, 12) | Linda [0, 5) | Tyler [27, 32) | Elma [49, 53) |
| [AE07](ae-proofs.json) | source | addressed | Sora sent the book to Evan through Hal. | sent [5, 9) | Sora [0, 4) | Hal [35, 38) | Evan [22, 26) |
| [AE07](ae-proofs.json) | target | pickup | Hal collected the book from Evan for delivery to Sora. | collected [4, 13) | Evan [28, 32) | Hal [0, 3) | Sora [49, 53) |
| [AF03](af-proofs.json) | source | addressed | Violet dispatched the kit to Dawn through Alec. | dispatched [7, 17) | Violet [0, 6) | Alec [42, 46) | Dawn [29, 33) |
| [AF04](af-proofs.json) | target | outbound | Ola shipped the book via Max to Eli. | shipped [4, 11) | Ola [0, 3) | Max [25, 28) | Eli [32, 35) |
| [AF05](af-proofs.json) | source | handoff | Rita gave the ticket to Ike for delivery to Glen. | gave [5, 9) | Rita [0, 4) | Ike [24, 27) | Glen [44, 48) |
| [AF06](af-proofs.json) | target | pickup | Kim took the parcel from Doris for delivery to Neal. | took [4, 8) | Doris [25, 30) | Kim [0, 3) | Neal [47, 51) |
| [AF07](af-proofs.json) | target | addressed | Levi sent the folder to Zoe via Will. | sent [5, 9) | Levi [0, 4) | Will [32, 36) | Zoe [24, 27) |
| [AF10](af-proofs.json) | target | handoff | Luke handed the chart to Jo for delivery to Dale. | handed [5, 11) | Luke [0, 4) | Jo [25, 27) | Dale [44, 48) |
| [AF12](af-proofs.json) | target | handoff | Luke gave the key to Jo for delivery to Dale. | gave [5, 9) | Luke [0, 4) | Jo [21, 23) | Dale [40, 44) |

## Regression pairs

No statuses changed.
