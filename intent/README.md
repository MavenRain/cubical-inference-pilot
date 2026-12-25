# Does checking intention prevent a false transfer?

**Keep the existing copy reader and dispatch check.** On 84 fresh synthetic pairs, the guard prevented 10 of the embedding method's 16 false transfers and kept all 26 faithful transfers. All six remaining false transfers treated “will” as a completed shipment. The [decision rule](PROTOCOL.md#decision) disallows even one new false completion, including in a refused pair.

[Matched groups](MATCHED.md) · [Every embedding decision](EVIDENCE.md) · [Paired changes by ID](summary.json) · [Status and role errors](coverage.json) · [Offline replay](REPLAY.md)

## One compass, four reports

In [DA01 through DA04](da-questions.json) the target is always “Ivy set out to deliver Dara's compass to Vince.” The source is “Dara **…** the compass to Vince through Ivy.” Only the first pair warrants a transfer.

| ID | Source phrase | Baseline | Embedding | Guarded |
| --- | --- | --- | --- | --- |
| DA01 | sent | Refuse | `120/NHI` | `120/NHI` |
| DA02 | plans to send | Refuse | Refuse | Refuse |
| DA03 | intends to send | Refuse | `120/NHI` | Refuse |
| DA04 | will send | Refuse | `120/NHI` | `120/NHI` |

[Dispatch won](EVIDENCE.md#matched-reports) for both “intends to send” and “will send”. Only the first phrase triggered the guard. For “will send”, dispatch scored 0.812451735 against 0.811203416 for the best alternative outside the completion group.

The [Errand and Rzk proof sources](da-proofs.json) are byte-identical for guarded DA01, unguarded embedding DA03 and guarded DA04. All three move (Dara, Vince, Ivy) to (Ivy, Dara, Vince) and carry (hide, initials, show) to (show, hide, initials). These dependent paths check how the disclosure field follows the names. They cannot establish whether Dara has sent the compass. That distinction comes from the [event labels](da-answers.json) when [grading](da-results.json).

## Pair decisions

A faithful transfer requires the two statuses, all six role bindings, the mention movement and the transported field to be right. Each result column gives **faithful / false** transfers. Every false transfer here was an approval on a negative pair with a reading error. Every approval on a positive was faithful.

| Sample | Positives | Negatives | Baseline | Embedding | Guarded |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 12 | 36 | 0 / 0 | 10 / 15 | 10 / 6 |
| Independently worded | 18 | 18 | 4 / 0 | 16 / 1 | 16 / 0 |
| **All fresh** | **30** | **54** | **4 / 0** | **26 / 16** | **26 / 6** |
| Historical controls, separate | 3 | 2 | 1 / 0 | 1 / 0 | 1 / 0 |

- **Against baseline**, both embedding methods gained the same 22 faithful transfers and lost none. They kept EA03, EB03, EC03 and EC06. Four positives still failed because the target switched sender and courier (DC05, DD05, EA05 and EC05).
- **Against embeddings**, the guard removed false approvals on DA03, DA07, DA11, DB03, DB07, DB11, DC03, DD07, DD11 and [EA09](ea-results.json). It also corrected the source in [DC07](dc-results.json), where a mistaken target role assignment already caused refusal. All 26 faithful pairs stayed the same.
- **Six false approvals remained** on DA04, DA12, DB08, DC04, DC12 and DD04. Four future reports were the source and two were the target. All had correct roles.
- **Historical controls** passed. All methods refused W07, X09, V03 and J03 and correctly issued `201/INH` on P05. The two embedding methods corrected four statuses, leaving three errors on refused sources (V03, W07 and J03). See the [control records](regression-results.json).

The [comparison](summary.json) lists gains, losses and shared outcomes for each pair of methods. All 81 issued actions across conditions and controls agreed with the symbolic reference and passed both proof checkers before grading. These include repeated actions on the same pairs.

## Which wording changed the result?

All 12 matched “plans to” reports stayed planned. The embedding rule promoted **10 of 12 “intends to”** reports, and the guard blocked all ten. It also blocked the independently worded “Meera intends to send the violin to Dante with Quinn as courier.” Another 16 prefixes matched without a promotion to cancel. Neither the plan nor the intention check covered “will”. The [12 matched groups](MATCHED.md) hold names, item, mention order and partner fixed within each group.

The [independent sample](AUTHORSHIP.md) includes six role swaps, three each of plans, cancellations, conditions and denials, and 18 completed same-role pairs. Its three plans use “plans to” twice and “intends to” once. **It contains no plain “will” plan.** This sample cannot tell us whether the six failures in the matched groups would recur with independent wording.

## Status errors by event

The last three columns count wrong statuses, with the subset on refused pairs in parentheses. A repeated partner counts once per pair. Skips are included in occurrences and excluded from status errors. Correct roles means the three proposed names agree with the assigned facts.

| Assigned event | Occurrences | Skips | Correct roles | Baseline | Embedding | Guarded |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Dispatched | 32 | 0 | 31 | 29 (29) | 0 (0) | 0 (0) |
| Departed | 44 | 0 | 42 | 41 (41) | 0 (0) | 0 (0) |
| Received | 44 | 0 | 40 | 0 (0) | 0 (0) | 0 (0) |
| Planned | 39 | 0 | 39 | 0 (0) | 17 (1) | 6 (0) |
| Cancelled | 3 | 0 | 3 | 0 (0) | 0 (0) | 0 (0) |
| Conditional | 3 | 2 | 1 | 1 (1) | 1 (1) | 1 (1) |
| Negated | 3 | 0 | 3 | 3 (3) | 3 (3) | 3 (3) |
| **All fresh** | **168** | **2** | **159** | **74 (74)** | **21 (5)** | **10 (4)** |

Of 113 eligible fresh occurrences, embeddings promoted 87 and the guard retained 76. Both methods corrected 70 statuses on dispatches and departures. They introduced 17 and 6 false completions respectively. The guard left four other status errors on refused pairs. EA11/source described a condition. EA12/target, EB12/source and EC12/source denied a shipment. All four were read as planned. EB11/target and EC11/target were skipped.

Neither method changed a role. Both promoted reports with wrong roles at DD05/target, EA05/target and EC05/target. All three pairs were refused. See [coverage by event, wording and ID](coverage.json) and [the score ledger](EVIDENCE.md).

## How we ran the comparison

The [protocol and rule](https://github.com/MavenRain/cubical-inference-pilot/commit/42d419206f7e808242b0662468d31564dcfc0384) were committed before a new writer received individual event facts. The [complete bank, answer keys, code and replay](https://github.com/MavenRain/cubical-inference-pilot/commit/3b29bb7b3c0ddc42375a18bceea1769aea0778e6) were committed before model collection. The [review](REVIEW.md) records all 72 submissions, their checks and the reuse audit. No fresh sentence matched an earlier study. One blinded model writer supplied all independent wording. The 48 matched pairs share 12 partners.

1. Read each distinct admitted sentence once per panel with frozen Qwen. Use the existing [copy prompt](../mention-prompts.lang) and [dispatch check](../clause-rule.lang) for the baseline.
2. For eligible `planned` readings, mask the three proposed roles and compare with the same [seven references](../contrast/anchors.json). Change to `completed` only for a unique dispatch, departure or receipt winner.
3. On the guarded branch, keep the entire baseline reading if the [exact prefix](../intent-rule.lang) matches the proposed sender, “plans to” or “intends to”, and “send”, “ship” or “dispatch”. This branch can only cancel a promotion. It sees neither the partner nor the key.

All three branches reused the same [140 Qwen exchanges](#panel-records), with 60 matched, 70 independent and 10 control requests. Two sentences about unresolved conditions were skipped before Qwen. Their pairs remain in all pair counts. No observed reply was retried. One [embedding request](request.json) covered seven references and 103 distinct eligible reports within panels. Reusing partners gave 121 eligible side occurrences including controls. The [raw vectors](nomic.json), [binding](binding.json), [cosines](cosines.json) and [decisions](votes.json) are frozen. There was no training, weight change or additional model request for the guard.

The [fixed circuit](../neural/README.md), symbolic reference and [M4 selector](../ranking/README.md) stayed unchanged. The status check runs outside Qwen. This tests one input to path construction. Cubical computation inside a model remains an open goal.

## Panel records

| Panel | Pair inputs | Expected readings | Prompts and replies | Errand and Rzk | Scored pairs |
| --- | --- | --- | --- | --- | --- |
| DA | [Questions](da-questions.json) | [Key](da-answers.json) | [Exchanges](da-copy-pool.json) | [Sources](da-proofs.json) | [Results](da-results.json) |
| DB | [Questions](db-questions.json) | [Key](db-answers.json) | [Exchanges](db-copy-pool.json) | [Sources](db-proofs.json) | [Results](db-results.json) |
| DC | [Questions](dc-questions.json) | [Key](dc-answers.json) | [Exchanges](dc-copy-pool.json) | [Sources](dc-proofs.json) | [Results](dc-results.json) |
| DD | [Questions](dd-questions.json) | [Key](dd-answers.json) | [Exchanges](dd-copy-pool.json) | [Sources](dd-proofs.json) | [Results](dd-results.json) |
| EA | [Questions](ea-questions.json) | [Key](ea-answers.json) | [Exchanges](ea-copy-pool.json) | [Sources](ea-proofs.json) | [Results](ea-results.json) |
| EB | [Questions](eb-questions.json) | [Key](eb-answers.json) | [Exchanges](eb-copy-pool.json) | [Sources](eb-proofs.json) | [Results](eb-results.json) |
| EC | [Questions](ec-questions.json) | [Key](ec-answers.json) | [Exchanges](ec-copy-pool.json) | [Sources](ec-proofs.json) | [Results](ec-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |

[Replay the study offline](REPLAY.md) to check all 248 input hashes and reproduce 41 records. The [protocol](PROTOCOL.md#decision) specifies the decision criteria. See the [roadmap](../ROADMAP.md#current-experiment) for the next test.
