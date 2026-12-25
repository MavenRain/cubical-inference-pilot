# Can one sentence fix dispatch recognition?

**Keep the original joint reader.** The revised instruction recovered 16 more faithful transfers on 36 fresh positives without losing any. It also authorized two transfers that should have been refused. Both passed the proof checkers. A third approval moved the field correctly using the wrong sender and recipient.

[Decision rule](PROTOCOL.md#decision-rule) · [Machine-readable comparison](summary.json) · [Replay all 16 outputs](REPLAY.md) · [Next experiment](../ROADMAP.md#current-experiment)

## What changed

We appended one sentence to the original system instruction.

> An item that has actually been sent or dispatched counts as completed even before the recipient receives it.

Both readers used frozen `qwen3:4b-instruct-2507-q4_K_M` and made one request per sentence for roles and status together. We kept the user messages, schema, decoder settings, extractor, circuit, symbolic reference and refusal policy fixed. [Code, instructions, keys and analysis were committed before collection](https://github.com/MavenRain/cubical-inference-pilot/commit/2fe17780d824d9238183907af88ce828288ad43f).

The [fresh bank](design.json) has 72 synthetic pairs. Half require a transfer and half require refusal. Each reader saw all 144 sentences, plus four sentences in a separate regression batch. We collected 296 replies with no skips, interruptions or retries. The model saw neither the partner sentence nor the key.

## Fresh results

| Measure | Original | Revised |
| --- | ---: | ---: |
| Faithful transfers out of 36 | 4 | 20 |
| Exact movement and field out of 36 | 4 | 21 |
| Refused positives out of 36 | 32 | 15 |
| False transfers | 0 | 2 |
| Approvals with a reading error | 0 | 3 |
| Refused negatives out of 36 | 36 | 34 |
| Actions checked in both languages | 4 | 23 |
| Model calls | 144 | 144 |

A faithful transfer needs the right action, all six role assignments and both statuses. The two false transfers are included in the three mistaken approvals. Both error counts increased, and the J03 requirement also failed. The [frozen rule](PROTOCOL.md) therefore rejects the revision.

| Faithful transfers | IDs |
| --- | --- |
| Retained (4) | T06, W03, X02, X04 |
| Gained (16) | T01, T02, T03, U01, U02, U03, U06, V02, V04, V05, V06, W06, X03, Y03, Y04, Y05 |
| Lost (0) | None |

In 18 of the original reader's 32 missed positives, the names were already right on both sides and only status was wrong. All 16 gains came from those 18. On the other two, [T05](t-results.json) and [W01](w-results.json), the revision fixed the statuses but introduced a role error. All 15 remaining refusals of valid transfers had incorrect roles and correct statuses.

## Why the approvals failed

| Case | What the sentences say | What the revised reader did |
| --- | --- | --- |
| [V03](v-results.json) | Etta sent a sample through Marc to Zane. | Reversed Etta and Zane on both sides. The same mistake twice preserved the correct `102/IHN` action. |
| [W07](w-results.json) | Paco carried a banner from Ona toward Yuri in one sentence. Yuri sent it to Ona in the other. | Reversed the source endpoints so both readings described Yuri sending to Ona. Issued `210/NIH` on a role swap. |
| [X09](x-results.json) | “Ned will hand the map to Kara” is a plan. “Ned handed the map to Kara” is a dispatch. Both are for Hugo. | Called both completed. Both readers also misassigned all three roles on both sides. The revision issued `012/HIN` on a plan. |

In [V03's first reply](v-revised-pool.json), Qwen read “Zane took possession of the sample that Marc carried from Etta” as Zane sending to Etta. The [two proofs](v-proofs.json) establish the field movement given the proposed roles. A consistent reversal leaves the positional correspondence unchanged. Neither checker can recover who actually sent the sample from that correspondence.

## Status and roles

Each cell gives the number of sentences assigned that status. Neither reader emitted an unknown or invalid status.

| Key event | Original completed | Original planned | Original cancelled | Revised completed | Revised planned | Revised cancelled |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Dispatched (60) | 2 | 58 | 0 | 60 | 0 | 0 |
| Received (60) | 53 | 7 | 0 | 60 | 0 | 0 |
| Planned (12) | 0 | 12 | 0 | 1 | 11 | 0 |
| Cancelled (12) | 0 | 1 | 11 | 0 | 2 | 10 |

The 12 matched groups hold the names, roles, mention order and item fixed across four events. The original reader got all four statuses right in 0 groups. The revision did so in 9, with every role also right in 6. See [matchedQuartets](summary.json) for the IDs. For example, group `T09+T11` uses the folder that Vera sends with Hugo to Nina.

| Correct assignments out of 144 | Original | Still correct | Lost | Gained | Revised |
| --- | ---: | ---: | ---: | ---: | ---: |
| Sender | 118 | 110 | 8 | 2 | 112 |
| Courier | 125 | 119 | 6 | 1 | 120 |
| Recipient | 125 | 118 | 7 | 1 | 119 |
| All three roles | 117 | 108 | 9 | 1 | 109 |

Complete triples were lost on T05 target, U05 source, U07 source, V09 source and target, W01 source, W07 source, W11 target and X12 target. The sole gain was U07 target. [The summary](summary.json) lists losses and gains for each individual role under `fresh.roles`.

## Regression cases

The [original rows](regression-questions.json) and [keys](regression-answers.json) match the earlier studies. These calls and actions are excluded from the fresh results.

- **J03 failed.** Both readers named Ravi as sender and Noa as recipient on both sides. Noa was the sender. The original reader reported two plans and refused. The revision reported two completed shipments and issued the exact `102/IHN` despite the reversal.
- **P05 passed.** Both readers preserved Evan as sender, Joan as courier and Moss as recipient. Both faithfully issued `201/INH`.

## Verification and limits

The circuit and symbolic reference agreed on both the raw operation and the final decision in all 148 pair evaluations (74 per reader). All 30 issued actions (27 fresh and 3 controls) passed [Errand and Rzk](../GUIDE.md#the-two-claims). An independent tally from the saved readings and keys matched the counts, action IDs and proof coverage. Verification reuses the same replies.

This is one synthetic bank with repeated wording and people. The same author wrote the questions and keys. The results support a decision for this pilot. They do not estimate safety on real deliveries. The clearest opportunity is to test dispatch evidence while preserving the original roles.

## Archive

| Panel | Inputs | Original requests | Revised requests | Verified output |
| --- | --- | --- | --- | --- |
| T | [Questions](t-questions.json) · [Key](t-answers.json) | [Original](t-copy-pool.json) | [Revised](t-revised-pool.json) | [Readings](t-results.json) · [Proofs](t-proofs.json) |
| U | [Questions](u-questions.json) · [Key](u-answers.json) | [Original](u-copy-pool.json) | [Revised](u-revised-pool.json) | [Readings](u-results.json) · [Proofs](u-proofs.json) |
| V | [Questions](v-questions.json) · [Key](v-answers.json) | [Original](v-copy-pool.json) | [Revised](v-revised-pool.json) | [Readings](v-results.json) · [Proofs](v-proofs.json) |
| W | [Questions](w-questions.json) · [Key](w-answers.json) | [Original](w-copy-pool.json) | [Revised](w-revised-pool.json) | [Readings](w-results.json) · [Proofs](w-proofs.json) |
| X | [Questions](x-questions.json) · [Key](x-answers.json) | [Original](x-copy-pool.json) | [Revised](x-revised-pool.json) | [Readings](x-results.json) · [Proofs](x-proofs.json) |
| Y | [Questions](y-questions.json) · [Key](y-answers.json) | [Original](y-copy-pool.json) | [Revised](y-revised-pool.json) | [Readings](y-results.json) · [Proofs](y-proofs.json) |
| Controls | [Questions](regression-questions.json) · [Key](regression-answers.json) | [Original](regression-copy-pool.json) | [Revised](regression-revised-pool.json) | [Readings](regression-results.json) · [Proofs](regression-proofs.json) |
