# Dispatch in independently written shipment reports

**The check recovered one more faithful transfer, BF06.** It kept all six previous successes and changed no roles. Neither condition made a false transfer or approved a mistaken reading. The [decision rule](PROTOCOL.md#decision) supports keeping the check for reports like these. The gain was much smaller than the 14 extra transfers on [controlled wording](../clauses/README.md). One additional success from one synthetic writer gives little evidence about other writers.

[Paired results](summary.json) · [Sentence coverage](coverage.json) · [Four corrections](EVIDENCE.md) · [Protocol](PROTOCOL.md) · [Offline replay](REPLAY.md)

## What the check recovered

The original reader and the checked reader use the same Qwen reply for each admitted sentence. The [check](../clause-rule.lang) can promote `planned` to `completed` only when the full sentence matches a supported construction with the proposed sender, courier and recipient. It sees neither the other report nor the key. The [circuit](../neural/README.md) is unchanged.

| Fresh pairs | Original | With check |
| --- | ---: | ---: |
| Faithful transfers out of 36 positives | 6 | 7 |
| Missed positives | 30 | 29 |
| Refused negatives out of 36 | 36 | 36 |
| False transfers | 0 | 0 |
| Approvals with a reading error | 0 | 0 |
| Correct role triples out of 144 sentences | 129 | 129 |

A faithful transfer requires both statuses, all six role assignments, the movement and the disclosure field to be correct. The [paired comparison](summary.json) lists every gain, loss and miss. BA04, BB05, BC05, BD06, BE05 and BF05 succeeded in both conditions. No pair was lost.

### Why four corrections yielded one transfer

In [BF06](bf-questions.json), the two reports describe the same shipment.

> Jane received the parcel from Min via Todd.
>
> Min sent the parcel to Jane through Todd.

Qwen got the names right but labeled the second report a plan. The task counts both dispatch and receipt as completed events. With the [verb and names located](EVIDENCE.md), the correction allowed the [decision](bf-results.json) to use the existing `102/IHN` operation. Jane and Min swap mention positions and Todd stays third. The [key](bf-answers.json) agrees with both the movement and the transported field. The [proof record](bf-proofs.json) is BF06.

- [BE01](be-results.json) and [BF01](bf-results.json) each gained a correct status on one side. Their partners still read as plans, so both pairs were refused.
- [BF08](bf-answers.json) reversed sender and recipient. The check corrected the target status. The source still had a wrong role assignment and a planned status. The pair stayed refused.

## Where the check stops

The [coverage audit](coverage.json) first supplies the **assigned** roles to the grammar. This measures what the rule could match even with perfect role recognition. Four of 40 dispatches matched. All four passed extraction, had the right proposed roles and changed from planned to completed. No other sentence matched. Every change was correct. The other 76 reports of dispatch or departure had no support from this grammar.

| Assigned event | Reports | Skipped | Grammar matches | Changes | Original status errors on refusals | With check |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Dispatch | 40 | 0 | 4 | 4 | 38 | 34 |
| Courier departure | 40 | 4 | 0 | 0 | 33 | 33 |
| Receipt | 40 | 0 | 0 | 0 | 0 | 0 |
| Plan | 6 | 0 | 0 | 0 | 0 | 0 |
| Cancellation | 6 | 0 | 0 | 0 | 0 | 0 |
| Conditional | 6 | 3 | 0 | 0 | 3 | 3 |
| Denial | 6 | 0 | 0 | 0 | 6 | 6 |
| **Total** | **144** | **7** | **4** | **4** | **80** | **76** |

Status errors here count requested sides of refused pairs. All observed status errors were on refusals and all were readings of `planned`. The key expects `?` for conditions and denials. The seven skips were BB03/source, BB10/source, BC03/source, BD10/source, BE03/target, BF03/target and BF10/source. They stay in the pair and sentence denominators. The [summary](summary.json) combines dispatches and departures, giving 5 then 9 correct statuses out of 80, including the four skipped departures.

A look back at the [wording](wording.json) explains the 36 unmatched dispatches. Nineteen used “has sent” or “has dispatched”. Fourteen others used “with” in a different construction, such as “Alma sent the letter to Ren with Harvey.” The remaining three used “painting”, which the [cargo list](../clause-rule.lang) omits. These are observations after scoring. We made no changes to the rule.

Of the 29 missed positives, **25 had all six roles right** and at least one wrong status. The four others, BB03, BC03, BE03 and BF03, each had a skipped side. To check this count, take the missed IDs under `fresh.differences.missed.both` in the [summary](summary.json) and compare each side's `checkedRolesCorrect`, `checked` and `expected` in [coverage](coverage.json).

## Controls and proofs

On the five [historical controls](regression-results.json), both conditions refused V03, W07, X09 and J03. Both issued a faithful `201/INH` on P05. No control readings changed. These outcomes satisfy all five checks. Two valid transfers were still missed on V03 and J03.

The fixed circuit agreed with the symbolic reference on the operation and final decision for all 72 fresh pairs and five controls in both conditions. Errand and Rzk checked all 15 issued actions counted across conditions, including the two P05 records. The [proofs](../GUIDE.md#the-two-claims) certify transport under the proposed readings. Comparison with the independently assigned facts measures whether those readings were right.

## Who wrote the reports

The [first snapshot](https://github.com/MavenRain/cubical-inference-pilot/commit/53caf8bbd53e18414be9c6ea75906ee727965d8e) fixed the [brief](AUTHORSHIP.md), [facts and pairings](assignments.json) before writing. A separate GPT-6.1-sol writer saw the 144 single-report facts in a fresh context. It saw no pairings, prior examples, dispatch rule or scoring prompt. One reviewer compared the [submission](wording.json) with the facts. All reports were accepted without changes or exclusions. The [second snapshot](https://github.com/MavenRain/cubical-inference-pilot/commit/495986a727eb75eae1e6540d22c9cedbd0e9dd17) froze the data, keys and [evaluation plan](PROTOCOL.md) before any Qwen request.

The [design audit](design.json) found no duplicates or exact matches among 744 earlier sentences. All nine positive event combinations occur four times each. The writer reused constructions, the positive movements were unbalanced and none preserved the entire mention order. Interpreting “with” as naming the courier relies on the shipping context. This study measures one writer on a synthetic task. It does not establish performance on ordinary correspondence.

## Data and replay

The shared service was busy during preparation. Collection began after it was free. Frozen Qwen made one call per admitted side, 137 fresh and 10 control requests in total. Collection ran in the [specified order](PROTOCOL.md#paired-comparison) with no interruptions or retries. Each row below links to the exact inputs, prompts, replies, decisions and proof sources. [Replay all 31 outputs](REPLAY.md) offline.

| Panel | Calls | Skips | Reports | Labels | Qwen | Evidence | Grades |
| --- | ---: | ---: | --- | --- | --- | --- | --- |
| BA | 24 | 0 | [Pairs](ba-questions.json) | [Key](ba-answers.json) | [Exchanges](ba-copy-pool.json) | [Proofs](ba-proofs.json) | [Results](ba-results.json) |
| BB | 22 | 2 | [Pairs](bb-questions.json) | [Key](bb-answers.json) | [Exchanges](bb-copy-pool.json) | [Proofs](bb-proofs.json) | [Results](bb-results.json) |
| BC | 23 | 1 | [Pairs](bc-questions.json) | [Key](bc-answers.json) | [Exchanges](bc-copy-pool.json) | [Proofs](bc-proofs.json) | [Results](bc-results.json) |
| BD | 23 | 1 | [Pairs](bd-questions.json) | [Key](bd-answers.json) | [Exchanges](bd-copy-pool.json) | [Proofs](bd-proofs.json) | [Results](bd-results.json) |
| BE | 23 | 1 | [Pairs](be-questions.json) | [Key](be-answers.json) | [Exchanges](be-copy-pool.json) | [Proofs](be-proofs.json) | [Results](be-results.json) |
| BF | 22 | 2 | [Pairs](bf-questions.json) | [Key](bf-answers.json) | [Exchanges](bf-copy-pool.json) | [Proofs](bf-proofs.json) | [Results](bf-results.json) |
| Controls | 10 | 0 | [Pairs](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Proofs](regression-proofs.json) | [Results](regression-results.json) |

The [next experiment](../ROADMAP.md#current-experiment) asks whether frozen embedding comparisons can recognize shipment status across more wording while keeping roles fixed.
