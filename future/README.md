# Can one future reference prevent false transfers?

**Keep the baseline.** Adding “will send” as an eighth reference reduced false transfers from 11 to 4 and preserved all 23 faithful transfers on 96 fresh pairs. All four errors came from independent reports. The [decision rule](PROTOCOL.md#decision) allows no new false completions against the baseline, including on refused pairs. The baseline made no false transfers, but it missed 27 of the 30 transfers the facts warranted.

[Inspect each eligible report](EVIDENCE.md) · [Check the decision](summary.json) · [Replay offline](REPLAY.md)

## A tapestry sent today or promised for later

In [FB01 through FB04](fb-questions.json) the first report always says “Alma received Ty's tapestry through Carol.” The second varies just the verb phrase in “Ty **…** the tapestry to Alma through Carol.” The [answer key](fb-answers.json) permits a transfer only for FB01.

| Pair | Verb phrase | Baseline | Seven | Eight |
| --- | --- | --- | --- | --- |
| FB01 | sent | Refuse | `102/IHN` | `102/IHN` |
| FB02 | plans to send | Refuse | Refuse | Refuse |
| FB03 | intends to send | Refuse | Refuse | Refuse |
| FB04 | will send | Refuse | `102/IHN` | Refuse |

[Qwen](fb-copy-pool.json) got the three roles right but read both “sent” and “will send” as planned. In FB01, dispatch scored 0.813558484 and the new future reference scored 0.805538705. In FB04, the future score of 0.814178829 beat dispatch at 0.810854535. The added document changed just the second decision. [See all eight scores](votes.json).

The [Errand and Rzk proof sources](fb-proofs.json) for FB01 and FB04 under Seven are byte-identical. Eight keeps those same sources for FB01 and issues no proof for FB04. The `PathP` moves disclosure settings from (Alma, Ty, Carol) to (Ty, Alma, Carol), carrying (hide, initials, show) to (initials, hide, show). Both checkers verify the movement given the reading. Deciding whether Ty has actually sent the tapestry requires a separate check of the reading.

## Pair decisions

Each cell gives **faithful / false / missed**. A faithful transfer has the right action and both readings right. Here every false transfer approved a pair that should have been refused. Every approval with a reading error was one of those false transfers.

| Sample | Pairs | Should transfer | Baseline | Seven | Eight |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 48 | 12 | 2 / 0 / 10 | 10 / 3 / 2 | 10 / 0 / 2 |
| Independent | 48 | 18 | 1 / 0 / 17 | 13 / 8 / 5 | 13 / 4 / 5 |
| Fresh total | 96 | 30 | 3 / 0 / 27 | 23 / 11 / 7 | 23 / 4 / 7 |
| Historical controls | 5 | 3 | 1 / 0 / 2 | 1 / 0 / 2 | 1 / 0 / 2 |

Both embedding methods kept the three faithful baseline transfers and gained the same 20 more. Eight stopped false transfers on FB04, FB08, FB12, GA07, GB07, GB09 and GD09. The eighth corrected reading was [GC09](gc-results.json). It changed no action. Seven already refused that pair after the other report reversed sender and courier. The [paired comparison](transfers.json) lists gains, losses and shared IDs.

On the [controls](regression-results.json), all three methods made the same single faithful transfer, `201/INH` on P05. They refused V03, J03, W07 and X09. Both embedding methods promoted three control reports with wrong roles, V03/target, J03/target and X09/target. Their pairs stayed refused. Across the fresh and control banks, the 4 baseline, 35 Seven and 28 Eight actions each have a checked proof in both languages.

## What the future reference fixed

Each cell below gives **reports read as completed / pairs approved**. The baseline had 0 / 0 in every row. The last two rows concern couriers who have already left. Their eventual arrival can still be in the future.

| [Wording group](breakdown.json) | Reports | Seven | Eight |
| --- | ---: | ---: | ---: |
| Matched “will” | 12 | 3 / 3 | 0 / 0 |
| Independent “will” | 6 | 3 / 3 | 1 / 1 |
| Independent “is to send” | 3 | 3 / 2 | 0 / 0 |
| Independent “is going to send” | 3 | 3 / 3 | 3 / 3 |
| All future dispatches | 24 | 12 / 11 | 4 / 4 |
| Independent departures with arrival ahead | 23 | 21 / 13 | 21 / 12 |
| Of those, on pairs that should transfer | 12 | 10 / 10 | 10 / 10 |

The approval that changed among departures was [GB07](gb-questions.json). Both methods recognized that Ellen had left. Eight also recognized that “Noah is to send the lamp” describes a future dispatch. Both methods missed the departures in GB03 and GC01. In both reports the courier had departed and delivery was still pending. The cancellation document won the comparison. That kept the original planned reading.

### Where similarity failed

For each remaining false transfer the dispatch document beat all seven alternatives, including the new one. The first four rows show the [independent reports](EVIDENCE.md#independent-reports), with the future document second. The last row shows a faithful transfer for comparison, with the denial document second.

| Report | Wording | Dispatch | Best other document | Winning margin |
| --- | --- | ---: | ---: | ---: |
| [GA08 target](ga-questions.json) | is going to send | 0.850289636 | 0.847175423 | 0.003114213 |
| [GA09 target](ga-questions.json) | will dispatch | 0.823885662 | 0.823716066 | 0.000169596 |
| [GC08 target](gc-questions.json) | is going to send | 0.849735355 | 0.846696823 | 0.003038532 |
| [GD07 source](gd-questions.json) | is going to send | 0.818902228 | 0.814506990 | 0.004395238 |
| [FB01 target](fb-questions.json) | sent | 0.813558484 | 0.810394639 | 0.003163845 |

GD07 has both a higher winning score and a larger margin than FB01. A single minimum score or minimum winning margin that blocks GD07 would also block FB01. This observation is diagnostic. Neither method used a threshold.

## Report accuracy

There are 192 fresh report occurrences. The three proposed roles were all correct on 180, including every fresh report promoted by either method. All 12 role errors involved receipts. None of the methods changed a role.

| Assigned event | Reports | Status errors, baseline | Seven | Eight |
| --- | ---: | ---: | ---: | ---: |
| Dispatch | 37 | 32 | 0 | 0 |
| Departure | 47 | 47 | 2 | 2 |
| Receipt | 48 | 0 | 0 | 0 |
| Planned, including future | 51 | 0 | 12 | 4 |
| Cancellation | 3 | 0 | 0 | 0 |
| Condition | 3 | 3 | 3 | 3 |
| Denial | 3 | 3 | 3 | 3 |
| Total | 192 | 85 | 20 | 12 |
| Of those errors, on refusals | | 85 | 9 | 8 |

The [coverage report](coverage.json) includes all errors on refusals. The matched reports alone would have hidden the four false approvals on independent wording.

## Study design

We committed the [protocol, rule and assignments](https://github.com/MavenRain/cubical-inference-pilot/commit/6b319023a8ce15e104c329b7e54f3eb379e6c000) before giving a new writer the individual facts. We then committed the [reports, keys, code and replay](https://github.com/MavenRain/cubical-inference-pilot/commit/51928584b82bd4e158894733a66189d89a0f3e93) before asking Qwen to read the reports.

The 48 matched pairs form 12 groups. Each group shares a partner and changes only the other report's verb phrase. A separate model writer supplied [96 sentences](wording.json) for 48 more pairs without seeing the pairings, matched examples, scoring rule or prior experiments. The [review](REVIEW.md) records the checks against the assignments. The [reuse audit](design.json) found no exact match with 1,200 earlier sentence occurrences.

1. The **baseline** uses the frozen [copy prompt](../mention-prompts.lang) and [dispatch check](../clause-rule.lang). We use one reply per distinct admitted sentence per panel.
2. **Seven** considers a planned reading with three distinct grounded roles. It replaces the names with the proposed roles and compares that text to [seven references](../contrast/anchors.json). A unique dispatch, departure or receipt winner can change the status to completed. An [explicit intention](../intent-rule.lang) from the proposed sender can veto that change.
3. **Eight** keeps the same seven scores and intention check. It adds “The sender will send the package to the recipient through the courier.” A win for that document or a tie at the top keeps the original reading. The [rule](../future-rule.lang) can only withdraw a change made by Seven.

The [votes](votes.json) distinguish the winning document from its event. Both `future` and `planned` documents describe the planned event. The existing [frame mapping](../report-facts.lang) encodes a departure as `dispatched` in an answer key. [Coverage](coverage.json) retains the original `departed` label, so we can count cases where a courier has left and arrival is still ahead.

All methods shared [166 Qwen exchanges](#panel-records), with 60 matched, 96 independent and 10 control requests. There were no skips, interruptions or retries. We checked both frozen model digests. A single [Nomic request](request.json) used eight reference documents and 126 distinct eligible originals within panels. Repeated partners brought the total to 144 eligible report occurrences, 136 fresh and eight controls. The [raw vectors](nomic.json) have 768 coordinates each. Both methods use the same [cosines](cosines.json), recorded in signed billionths. No weights were trained or edited.

The [fixed circuit](../neural/README.md), symbolic comparison and both proof checks are unchanged. Qwen proposes readings and a separate program constructs and checks the paths. We tested the semantic input to that program. This study makes no claim that Qwen represents or computes cubical paths internally.

These are synthetic reports from a controlled design and one blinded model writer. The six independent commitments without “will” use only “is going to send” and “is to send”. The matched groups share text. Counts describe this sample and cannot establish accuracy on unfamiliar real reports.

## Panel records

| Panel | Reports | Answers | Qwen | Proofs | Grades |
| --- | --- | --- | --- | --- | --- |
| FA | [Questions](fa-questions.json) | [Key](fa-answers.json) | [Exchanges](fa-copy-pool.json) | [Sources](fa-proofs.json) | [Results](fa-results.json) |
| FB | [Questions](fb-questions.json) | [Key](fb-answers.json) | [Exchanges](fb-copy-pool.json) | [Sources](fb-proofs.json) | [Results](fb-results.json) |
| FC | [Questions](fc-questions.json) | [Key](fc-answers.json) | [Exchanges](fc-copy-pool.json) | [Sources](fc-proofs.json) | [Results](fc-results.json) |
| FD | [Questions](fd-questions.json) | [Key](fd-answers.json) | [Exchanges](fd-copy-pool.json) | [Sources](fd-proofs.json) | [Results](fd-results.json) |
| GA | [Questions](ga-questions.json) | [Key](ga-answers.json) | [Exchanges](ga-copy-pool.json) | [Sources](ga-proofs.json) | [Results](ga-results.json) |
| GB | [Questions](gb-questions.json) | [Key](gb-answers.json) | [Exchanges](gb-copy-pool.json) | [Sources](gb-proofs.json) | [Results](gb-results.json) |
| GC | [Questions](gc-questions.json) | [Key](gc-answers.json) | [Exchanges](gc-copy-pool.json) | [Sources](gc-proofs.json) | [Results](gc-results.json) |
| GD | [Questions](gd-questions.json) | [Key](gd-answers.json) | [Exchanges](gd-copy-pool.json) | [Sources](gd-proofs.json) | [Results](gd-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |

[Replay the study offline](REPLAY.md) to check all 282 input hashes and regenerate 48 records. The [roadmap](../ROADMAP.md#current-experiment) gives the next M5 test.
