# Can the proposed sender’s verb stop false transfers?

**Keep the baseline.** On 96 fresh synthetic pairs, the sender check prevented 13 of Eight’s 18 false transfers and kept the same 23 faithful transfers. Five false transfers remained. The baseline made two faithful transfers and no false ones. The [decision criteria](PROTOCOL.md#decision) require both improvement and safety.

[Summary](summary.json) · [Paired changes](transfers.json) · [Report evidence](EVIDENCE.md) · [Replay](REPLAY.md) · [Roadmap](../ROADMAP.md#current-experiment)

## Pair decisions

Each cell gives **faithful / false** transfers. Faithful requires the correct action and correct readings on both sides. All false transfers here authorized movement on a pair that should have been refused. No correct action was issued from an incorrect reading.

| Sample | Pairs | Should transfer | Baseline | Eight | Guarded |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 48 | 12 | 0 / 0 | 11 / 11 | 11 / 0 |
| Independent | 48 | 18 | 2 / 0 | 12 / 7 | 12 / 5 |
| Fresh total | 96 | 30 | 2 / 0 | 23 / 18 | 23 / 5 |
| Historical controls | 5 | 3 | 1 / 0 | 1 / 0 | 1 / 0 |

- **Baseline** uses the frozen [copy reader](../mention-prompts.lang) and [dispatch check](../clause-rule.lang).
- **Eight** uses the [previous method](../future/PROTOCOL.md#one-change). A planned reading with three distinct grounded roles can become completed when a unique dispatch, departure or receipt reference wins and the [intention check](../intent-rule.lang) allows it.
- **Guarded** adds [one veto](../sender-rule.lang). The original text must start with the exact proposed sender, then “will”, “is going to” or “is to”, then “send”, “ship” or “dispatch”. On a match, keep the original reading. The [plan](plan.json) records the phrase separately from the [votes](votes.json) that actually changed.

**Gains and losses.** Guarded kept baseline successes IB04 and ID04. It added HA01, HA05, HA09, HB01, HB05, HB09, HC01, HC09, HD01, HD05, HD09, IA01, IA02, IA03, IB02, IB03, IB05, IC01, IC02, ID01 and ID02. Eight had exactly the same faithful IDs. Both missed seven positives. No method changed a proposed role during promotion.

Relative to Eight, Guarded prevented false transfers on HA03, HA07, HA08, HA11, HB03, HB07, HB11, HC03, HC11, HD03, HD07, IA09 and ID08. Every veto changed an approval to a refusal. The five remaining false transfers were IA08, IB07, IC08, IC09 and ID07. These were also the only approvals with a reading error under Guarded.

All three methods refused V03, W07, X09 and J03 and made the faithful `201/INH` transfer on P05. All [five control checks](regression-results.json) passed. The control criteria allow refusal on V03 and J03. These cases are separate from the fresh totals.

## One basket, two identical proofs

The source is “Mari received Isaac's basket through Zara.” Only the verb phrase in the target varies. For example, “Isaac sent the basket to Mari through Zara.” becomes “Isaac is going to send the basket to Mari through Zara.”

| Pair | Target verb | Winning reference | Baseline | Eight | Guarded |
| --- | --- | --- | --- | --- | --- |
| HB01 | sent | dispatched | refuse | `102/IHN` | `102/IHN` |
| HB02 | will send | future | refuse | refuse | refuse |
| HB03 | is going to send | dispatched | refuse | `102/IHN` | refuse |
| HB04 | is to send | future | refuse | refuse | refuse |

The [reader](hb-copy-pool.json) proposed the same three roles and a planned target for HB01 and HB03. Both were promoted by Eight. The [Errand and Rzk proof sources](hb-proofs.json) for these two actions are byte-identical, including the proofs for HB01 under Guarded. Each proof checks movement under the proposed reading. Only HB01 justifies that reading according to the [independent key](hb-answers.json). Guarded preserved that action and withdrew HB03.

HB03 even scored higher against the dispatch reference than HB01 did, 0.854549347 versus 0.849113726. The [evidence table](EVIDENCE.md) shows the highest completion and alternative scores. The [full score rows](votes.json) identify the winning document.

## What the sender check missed

A false completion is a future dispatch read as completed, even when the pair is refused. On the 48 future reports, Eight made 20 such errors and Guarded made seven. The baseline made none. The [breakdown](breakdown.json) counts report occurrences. Each outcome cell gives **completed readings / approved pairs** for those occurrences.

| Future wording | Reports | Eligible matches | Vetoes | Eight | Guarded |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched, will | 12 | 12 | 0 | 0 / 0 | 0 / 0 |
| Matched, is going to | 12 | 11 | 10 | 11 / 10 | 1 / 0 |
| Matched, is to | 12 | 11 | 1 | 2 / 1 | 1 / 0 |
| Independent, will | 2 | 2 | 0 | 0 / 0 | 0 / 0 |
| Independent, is going to | 2 | 2 | 2 | 2 / 2 | 0 / 0 |
| Independent, is to | 2 | 2 | 0 | 0 / 0 | 0 / 0 |
| Independent, has committed to | 2 | 0 | 0 | 2 / 2 | 2 / 2 |
| Independent, has arranged to | 2 | 0 | 0 | 2 / 2 | 2 / 2 |
| Independent, is scheduled to | 2 | 0 | 0 | 1 / 1 | 1 / 1 |
| All future dispatches | 48 | 40 | 13 | 20 / 18 | 7 / 5 |

**Five wrong approvals came from six other commitments.** The proposed roles were correct in all six. IA08 and IC09 used “has committed to”, IB07 and IC08 used “has arranged to”, and ID07 used “is scheduled to”. All five won on dispatch. On IB09 the original planned reference won and the pair stayed refused.

**Two wrong readings survived on refused pairs.** HC07 and HC08 start “Vic is going to ship” and “Vic is to ship”. The [reader](hc-copy-pool.json) put Alma in the sender role and Vic in the courier role. The first name therefore failed the proposed-sender check. The [receipt](hc-questions.json) describes the roles the other way around. The [circuit refused both](hc-results.json). The same swap also cost the genuine dispatch HC05.

## When only arrival is still ahead

“Lars set out with Bina's violin and will deliver it to Seth.” asserts that the courier has already left. The check had no effect on any departure reading. The paired decision can still change if the other report promises a future dispatch.

| Reports | Occurrences | Baseline | Eight | Guarded |
| --- | ---: | ---: | ---: | ---: |
| Matched departures | 24 | 0 / 0 | 24 / 12 | 24 / 6 |
| Independent departures | 23 | 1 / 0 | 18 / 8 | 18 / 6 |
| Departures on positives | 18 | 1 / 0 | 15 / 10 | 15 / 10 |

Cells again give completed readings / approved pairs. The last row is a subset of the first two. Both embedding methods correctly marked 42 of 47 departures as completed. The same ten departure occurrences on positive pairs remained approved. Counting occurrences can include both sides of a single pair.

## Status and role accuracy

The [coverage audit](coverage.json) counts every fresh report, including skips. The [fact table](validation.json) retains the distinction between a departure and a dispatch. The transfer key treats both as evidence of movement.

| Assigned event | Reports | Baseline errors | Eight errors | Guarded errors |
| --- | ---: | ---: | ---: | ---: |
| Dispatch | 37 | 34 | 1 | 1 |
| Departure | 47 | 46 | 5 | 5 |
| Receipt | 48 | 0 | 0 | 0 |
| Planned, including future | 51 | 0 | 20 | 7 |
| Cancellation | 3 | 0 | 0 | 0 |
| Condition | 3 | 1 | 1 | 1 |
| Denial | 3 | 3 | 3 | 3 |
| All fresh reports | 192 | 84 | 30 | 17 |

The baseline had 84 status errors on refused pairs. Eight and Guarded each had 12. All three roles were correct on 181 of 192 fresh occurrences. Eight promoted 94 readings and Guarded promoted 81. Both promoted five with incorrect roles, HC05/source, HC07/source, HC08/source, IB01/source and ID03/target. All five pairs were refused.

The [name extractor](../mention-spans.lang) counted “Whether” as a fourth candidate on IC11/target and ID11/source. Both conditional reports were skipped before Qwen. Their partners and the two refusals stayed in the study.

## Study design and limits

We committed the [rule, criteria and assignments](https://github.com/MavenRain/cubical-inference-pilot/commit/8b3cd8e2bbd2a32692bae60dbfb921bd80395d97) before independent writing. We committed the [reports, grading keys, code and replay](https://github.com/MavenRain/cubical-inference-pilot/commit/d52f4b8ffe5e27c70d5e3d4b2ae4d60315a414c0) before collecting model replies. See the [protocol](PROTOCOL.md), [writing procedure](AUTHORSHIP.md) and [review](REVIEW.md).

- The 48 matched pairs form 12 groups of four. Each group shares one report. A separate model writer received 96 individual cards for the other 48 pairs without seeing the pairings, matched text, scoring rule or results. The [reuse audit](design.json) found no exact sentence match among 1,392 earlier occurrences.
- Frozen Qwen produced 154 fresh replies and ten control replies. Repeated text within a panel reused one response. No observed response was retried. The [model settings](PROTOCOL.md#collection-order) were fixed.
- One [Nomic request](request.json) embedded the same [eight references](anchors.json) and 125 distinct eligible originals counted within panels. Reuse brought this to 143 eligible occurrences, 135 fresh and eight controls. The [raw response](nomic.json) contains 133 vectors of dimension 768. We verified its [binding](binding.json) and shared all [eight cosine scores](cosines.json) between the methods.
- We checked the archived requests, winning references, promotions and intention vetoes against the previous Eight implementation. An independent calculation recovered each winner from the score row and checked both phrases from the masked text. The [evidence table](EVIDENCE.md) lists each eligible occurrence.
- The [fixed circuit](../neural/README.md) agreed with the symbolic result. Errand and Rzk checked all 74 actions counting each method and control separately. That includes the false transfers. [Replay all 48 records](REPLAY.md).

The comparison changes one decision made outside the models. No weights were trained or edited. A separate program constructs and checks the paths. The experiment does not establish an internal cubical representation in Qwen.

These are synthetic reports with one independent model writer. Repeated partners make the matched observations related. Each independent future construction has only two examples. The results diagnose failures in this sample and give no reliable estimate of performance on real reports.

**Next test.** Before promoting a planned reading, require the frozen reader to identify the proposed actor and quote the words asserting a completed action. Check whether this protects unfamiliar commitments while keeping real departures. See the [current experiment](../ROADMAP.md#current-experiment).

## Panel records

| Panel | Reports | Answers | Qwen | Proofs | Grades |
| --- | --- | --- | --- | --- | --- |
| HA | [Questions](ha-questions.json) | [Key](ha-answers.json) | [Exchanges](ha-copy-pool.json) | [Sources](ha-proofs.json) | [Results](ha-results.json) |
| HB | [Questions](hb-questions.json) | [Key](hb-answers.json) | [Exchanges](hb-copy-pool.json) | [Sources](hb-proofs.json) | [Results](hb-results.json) |
| HC | [Questions](hc-questions.json) | [Key](hc-answers.json) | [Exchanges](hc-copy-pool.json) | [Sources](hc-proofs.json) | [Results](hc-results.json) |
| HD | [Questions](hd-questions.json) | [Key](hd-answers.json) | [Exchanges](hd-copy-pool.json) | [Sources](hd-proofs.json) | [Results](hd-results.json) |
| IA | [Questions](ia-questions.json) | [Key](ia-answers.json) | [Exchanges](ia-copy-pool.json) | [Sources](ia-proofs.json) | [Results](ia-results.json) |
| IB | [Questions](ib-questions.json) | [Key](ib-answers.json) | [Exchanges](ib-copy-pool.json) | [Sources](ib-proofs.json) | [Results](ib-results.json) |
| IC | [Questions](ic-questions.json) | [Key](ic-answers.json) | [Exchanges](ic-copy-pool.json) | [Sources](ic-proofs.json) | [Results](ic-results.json) |
| ID | [Questions](id-questions.json) | [Key](id-answers.json) | [Exchanges](id-copy-pool.json) | [Sources](id-proofs.json) | [Results](id-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |
