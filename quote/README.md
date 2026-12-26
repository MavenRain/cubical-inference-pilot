# Can a quotation show that a shipment happened?

**Keep the baseline.** Asking for evidence prevented 18 false transfers on 96 fresh synthetic pairs. It also blocked two faithful transfers and let six future shipments through. All six false approvals quoted the full sentence, including the words that put dispatch in the future.

[Summary](summary.json) · [Pair changes](transfers.json) · [Evidence by report](EVIDENCE.md) · [Claim audit](audit.json) · [Replay](REPLAY.md) · [Roadmap](../ROADMAP.md#current-experiment)

## Pair decisions

A faithful transfer requires the right action and correct roles and status on both reports. Each cell gives **faithful / false** transfers. Baseline uses the frozen reader and dispatch check. Guarded adds the previous embedding method. Quoted requires evidence for each promotion by Guarded.

| Sample | Pairs | Should transfer | Baseline | Guarded | Quoted |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 48 | 12 | 0 / 0 | 11 / 22 | 11 / 6 |
| Independent | 48 | 18 | 2 / 0 | 16 / 2 | 14 / 0 |
| **Fresh total** | **96** | **30** | **2 / 0** | **27 / 24** | **25 / 6** |
| Historical controls | 5 | 3 | 1 / 0 | 1 / 0 | 1 / 0 |

Quoted kept both baseline successes, KB04 and KD04, and added 23 faithful transfers. Against Guarded it lost KA04 and KC02, gained none and removed 18 false transfers. Every false transfer here was an approval on a negative pair with a reading error. No method issued a correct action from an incorrect reading. [Paired differences](transfers.json) list every gain and loss by ID.

All three methods refused V03, W07, X09 and J03 and issued the faithful `201/INH` action for P05. This satisfies all [five control checks](PROTOCOL.md#decision). The [adoption rule](summary.json) also requires preserving every faithful Guarded transfer and beating the baseline without new false completions or extra false approvals. Quoted failed both requirements.

## One racket, three identical proofs

The [matched reports](ja-questions.json) pair “Dean dispatched the racket to Owen through Pia.” and three variations with the same partner, “Pia set out with Dean's racket and will deliver it to Owen.” The baseline refused all four pairs.

| Pair | What Dean did | Winning reference | Evidence for dispatch | Guarded and Quoted | Correct action |
| --- | --- | --- | --- | --- | --- |
| JA09 | dispatched | dispatch | Accepted | `120/NHI` | `120/NHI` |
| JA10 | has arranged to dispatch | dispatch | Accepted | `120/NHI` | Refuse |
| JA11 | has promised to dispatch | dispatch | Accepted | `120/NHI` | Refuse |
| JA12 | is scheduled to dispatch | planned | No request | Refuse | Refuse |

For JA10, Qwen returned `dispatch` and `Dean` with this [exact quotation](quotes.json).

> Dean has arranged to dispatch the racket to Owen through Pia.

Dean completed an arrangement. The sentence leaves the shipment ahead. Even the cosine against the dispatch reference was higher for JA10 than for JA09, 0.820792144 versus 0.814365454.

The [Errand and Rzk sources](ja-proofs.json) for JA09, JA10 and JA11 under Quoted are byte-identical within each language. They check the same field movement given the proposed roles and status. The [separate key](ja-answers.json) licenses that movement only for JA09. [Compare the scores and decisions](EVIDENCE.md).

## Which reports changed?

Each cell gives **reports read as completed / reports in approved pairs**. These are report occurrences, including repeated partners. A report can have a wrong status even when its pair is refused.

| [Wording group](breakdown.json) | Reports | Baseline | Guarded | Quoted |
| --- | ---: | ---: | ---: | ---: |
| Matched, actual dispatch | 12 | 2 / 0 | 12 / 11 | 12 / 11 |
| Matched, arrangement | 12 | 0 / 0 | 12 / 11 | 5 / 5 |
| Matched, promise | 12 | 0 / 0 | 11 / 10 | 1 / 1 |
| Matched, schedule | 12 | 0 / 0 | 1 / 1 | 0 / 0 |
| Independent, arrangement | 4 | 0 / 0 | 2 / 2 | 0 / 0 |
| Independent, promise | 4 | 0 / 0 | 0 / 0 | 0 / 0 |
| Independent, schedule | 4 | 0 / 0 | 0 / 0 | 0 / 0 |
| **All future dispatches** | **48** | **0 / 0** | **26 / 24** | **6 / 6** |
| Matched departures | 24 | 0 / 0 | 20 / 16 | 20 / 8 |
| Independent departures | 23 | 0 / 0 | 20 / 10 | 20 / 9 |
| Departures on positive pairs | 18 | 0 / 0 | 16 / 15 | 16 / 14 |

Quoted removed 20 false completions. Two of these, JD06 and JD07, were already on refused pairs. Five arrangements (JA10, JB10, JC02, JC10 and JD10) and one promise (JA11) still passed. The independent writer often stated explicitly that shipping had yet to begin. The shorter matched sentences exposed the six remaining errors.

A courier can already be on the road while delivery lies ahead. Guarded and Quoted both recognized 40 of 47 such departures. Only the partner's reading changed in the nine approvals lost in this group. On 12 real departures the nearest reference was dispatch. Six of these reports contributed to faithful transfers, including [KA02](ka-results.json). Requiring the event name to agree with the nearest reference would discard useful evidence.

## What the quotations support

I checked all 88 distinct [replies](quotes.json) against the original sentences and the [fact key](validation.json), with [separate labels for controls](../clauses/regression-answers.json). Repeats shared both their reply and label. The [audit](audit.json) grades the event and the person assigned to that event independently. For example, the right courier can be named even when the report gives no evidence of departure.

* **64 accepted replies.** All 64 actors matched the role for the claimed event. The event matched the key in 53 cases. The 11 disagreements include the six future dispatches above, three genuine dispatches and two controls.
* **Three genuine dispatches.** For KA06, KC07 and KD05 the model offered “Irene as courier”, “Edith carrying it” and “Stan as courier” as evidence of departure. Each fragment names or describes the courier. None explicitly says that person set out. The original sentence does assert a dispatch. All three pairs were refused by Quoted.
* **Two control labels.** V03 and J03 describe Marc heading out and Fern setting out. The historical keys call both events dispatch. The departure claims fit the text. Both proposed role triples reverse sender and recipient, and both pairs were refused. The [transfer vocabulary](../report-facts.lang) groups departure with dispatch when grading the action. The fresh audit retains the more specific distinction.
* **Four actor mismatches.** KA04 names Iris carrying an hourglass, and KC02 names Colin carrying a pillow. Qwen selected those couriers as dispatchers even though Tessa and Tilda were the senders. These two rejections cost faithful transfers. For KC12 and X09, Qwen correctly identified Tim and Ned as dispatchers, but the initial reader proposed the wrong senders. The rule kept those roles fixed and rejected the claims.
* **20 abstentions.** All were commitments to ship later. None concerned a completed shipment.

Across the 68 replies that offered a claim, 57 events and 66 actors matched the key, with 55 matching both. The counts above describe the evidence. No audit judgment changed a transfer or a label.

## What the extra call costs

All three methods share the [copy reader](../mention-prompts.lang) and [dispatch check](../clause-rule.lang). Guarded uses the [same eight references](anchors.json) and both vetoes from the [sender study](../sender/README.md). Quoted can only withdraw a Guarded promotion. It cannot revise any role or recover a report that Guarded left as planned.

| Stage | Report occurrences | Model calls | Reuse |
| --- | ---: | ---: | --- |
| Initial Qwen reading | 201 admitted out of 202 | 165 | 36 repeated partner reports |
| Nomic comparison | 146 eligible | 1 batch | 18 repeats, 128 query rows and 8 documents |
| Extra Qwen evidence | 103 promoted | 88 | 15 repeated reports |

Including controls, Quoted used 253 Qwen calls and one embedding batch. The 165 initial calls split into 60 matched, 95 independent and 10 controls. Of the 88 extra calls, 84 were fresh and four were controls. Different originals kept separate vector rows even when their masked text coincided.

[KD11/source](kd-copy-pool.json) begins with “Whether Iris sends the suitcase”. The [name extractor](../mention-spans.lang) treated “Whether” as a fourth candidate alongside Iris, Maisie and Dan. It requires exactly three. The pair stays in the study. The skipped report has no status to grade. All batches completed without a retry.

| Evidence check | Distinct replies | Report occurrences |
| --- | ---: | ---: |
| Accepted | 64 | 79 |
| Explicit abstention | 20 | 20 |
| Actor mismatch | 4 | 4 |
| Malformed reply | 0 | 0 |
| Ungrounded quotation | 0 | 0 |

Each [request](requests.json) presents only the original report and the three proposed roles. The [prompt](../quote-prompt.lang) asks for a dispatch by the sender, departure by the courier or receipt by the recipient. The [checker](../quote-rule.lang) requires the corresponding name and an exact passage of at least two tokens containing that name. It records the character offsets. The [raw replies](quotes.json) and [decisions](votes.json) preserve every outcome, including rejected ones.

## Reading errors and study limits

[Coverage](coverage.json) counts status errors on reports that received a copy request. The first number in each method column is the total. The second counts errors on refused pairs. Roles stay fixed across methods.

| Sample | Copy readings | Correct role triples | Baseline | Guarded | Quoted |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 96 | 91 | 34 / 34 | 28 / 6 | 10 / 4 |
| Independent | 95 | 91 | 53 / 53 | 12 / 10 | 13 / 13 |
| **Fresh total** | **191** | **182** | **87 / 87** | **40 / 16** | **23 / 17** |
| Historical controls | 10 | 4 | 7 / 7 | 3 / 3 | 4 / 4 |

Guarded promoted two fresh reports with wrong roles, JD07/target and KC12/target. Quoted kept neither. In the coverage records, `requested` means the initial copy request and `queried` means eligibility for embedding. [Evidence requests](requests.json) form a smaller set.

We froze the [design and evidence rule](https://github.com/MavenRain/cubical-inference-pilot/commit/129f0953a44b0c678d699cdd35f1701e00cb9954) before independent writing and the [reports, labels and scoring](https://github.com/MavenRain/cubical-inference-pilot/commit/84ea68d8fb770dbdb3da8d7a2302cf19ce9b8b93) before inference. The [blinded writer](REVIEW.md) supplied one set of 96 sentences. The [reuse check](design.json) found no exact repeat among 1,584 earlier report occurrences. Each matched group shares one partner across four pairs. These 48 pairs are clustered in 12 groups. They test a narrow synthetic domain with fixed model versions and no training.

All 87 issued actions across methods and controls agreed with the symbolic check and passed both proof checkers. The [offline replay](REPLAY.md) checks 346 input digests and reproduces 51 records. The [next experiment](../ROADMAP.md#current-experiment) needs new reports.

## Panel records

| Panel | Reports | Answers | Qwen | Proofs | Grades |
| --- | --- | --- | --- | --- | --- |
| JA | [Questions](ja-questions.json) | [Key](ja-answers.json) | [Exchanges](ja-copy-pool.json) | [Sources](ja-proofs.json) | [Results](ja-results.json) |
| JB | [Questions](jb-questions.json) | [Key](jb-answers.json) | [Exchanges](jb-copy-pool.json) | [Sources](jb-proofs.json) | [Results](jb-results.json) |
| JC | [Questions](jc-questions.json) | [Key](jc-answers.json) | [Exchanges](jc-copy-pool.json) | [Sources](jc-proofs.json) | [Results](jc-results.json) |
| JD | [Questions](jd-questions.json) | [Key](jd-answers.json) | [Exchanges](jd-copy-pool.json) | [Sources](jd-proofs.json) | [Results](jd-results.json) |
| KA | [Questions](ka-questions.json) | [Key](ka-answers.json) | [Exchanges](ka-copy-pool.json) | [Sources](ka-proofs.json) | [Results](ka-results.json) |
| KB | [Questions](kb-questions.json) | [Key](kb-answers.json) | [Exchanges](kb-copy-pool.json) | [Sources](kb-proofs.json) | [Results](kb-results.json) |
| KC | [Questions](kc-questions.json) | [Key](kc-answers.json) | [Exchanges](kc-copy-pool.json) | [Sources](kc-proofs.json) | [Results](kc-results.json) |
| KD | [Questions](kd-questions.json) | [Key](kd-answers.json) | [Exchanges](kd-copy-pool.json) | [Sources](kd-proofs.json) | [Results](kd-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |
