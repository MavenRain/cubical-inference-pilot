# Can naming the actor distinguish a shipment from a promise?

**Prefer Named for the next M5 experiment.** On 96 fresh synthetic pairs, it issued 29 faithful transfers and no false ones. It preserved every faithful transfer from the three other methods and passed the [decision rule](PROTOCOL.md#decision). It still refused 13 of the 42 pairs that should transfer.

Named asks frozen Qwen what each proposed sender, courier and recipient has **already done**. Quoted asks for an event, actor and quotation without naming the alternatives. The prompts changed transfer decisions only on matched pairs. On the 48 independently worded pairs the two prompts issued exactly the same 13 transfers.

[Summary](summary.json) · [Pair changes](transfers.json) · [Evidence by report](EVIDENCE.md) · [Replay](REPLAY.md) · [Next experiment](../ROADMAP.md#current-experiment)

## Pair decisions

A faithful transfer needs the right field action and correct roles and status in both reports. A false transfer issues the wrong action or approves a pair that required refusal. Event and actor claims in the evidence are audited separately. Each method column gives **faithful / false transfers**.

| Sample | Pairs | Should transfer | Baseline | Guarded | Quoted | Named |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Matched | 48 | 24 | 1 / 0 | 16 / 16 | 15 / 8 | 16 / 0 |
| Independent | 48 | 18 | 3 / 0 | 13 / 2 | 13 / 0 | 13 / 0 |
| **Fresh total** | **96** | **42** | **4 / 0** | **29 / 18** | **28 / 8** | **29 / 0** |
| Historical controls | 5 | 3 | 1 / 0 | 1 / 0 | 1 / 0 | 1 / 0 |

* **Against baseline**, Named kept LC04, MA03, MB04 and MD04 and gained [25 faithful transfers](transfers.json). Both refused all 54 fresh negatives.
* **Against Guarded**, Named kept all 29 faithful transfers and removed all 18 false ones. Sixteen were matched pairs. The two independent cases were MA08 and MC09.
* **Against Quoted**, Named removed eight false transfers (LA02, LA10, LB10, LC02, LD02, LD06, LD10, LD11) and recovered LC09. The report reads “Dawn dispatched the inkstand to Blake with Ned carrying it.” Quoted named Ned as the dispatcher and quoted “Ned carrying it.” The checker rejected that actor. Named chose Dawn and quoted the entire sentence.

Every false transfer in this comparison approved a negative pair and had a reading error. No method issued a correct transfer from a wrong role or status reading. No method changed an initial role. All four refused V03, W07, X09 and J03 and issued a faithful `201/INH` for P05. That passes the five [control checks](PROTOCOL.md#decision), which allow refusals on V03 and J03.

## One lantern and four readings

The target for all four [lantern pairs](lc-questions.json) reads “Calvin received Jodie's lantern through Isla.” Only the description of Jodie's action varies. The reader sees each sentence separately.

| Pair | What the first report says | Baseline | Guarded | Quoted | Named |
| --- | --- | --- | --- | --- | --- |
| LC01 | Jodie sent the lantern | Refuse | Transfer | Transfer | Transfer |
| LC02 | Jodie has arranged to send it | Refuse | Transfer | Transfer | Refuse |
| LC03 | Jodie has promised to send it | Refuse | Transfer | Refuse | Refuse |
| LC04 | Jodie made arrangements and then sent it | Transfer | Transfer | Transfer | Transfer |

For LC02 the nearest reference favored dispatch and Quoted accepted the whole sentence as evidence. Named abstained. For LC01 both approved, but Quoted attributed a departure to Isla using only “Isla carrying it.” Named identified Jodie's dispatch. Both labels imply completed status, so the event disagreement is visible in the [claim audit](quoted-audit.json) even when the transfer is faithful.

Across [all ten approvals](lc-proofs.json), the Errand source is byte-identical. So is the Rzk source. The two reports list the same people in different orders, from `Jodie, Calvin, Isla` to `Calvin, Jodie, Isla`. The action `102/IHN` swaps the first two positions. A hidden name, initials and a full name become initials, a hidden name and a full name. The proofs check that field movement under the supplied roles. They cannot establish whether Jodie sent anything. The [answer key](lc-answers.json) requires both reports to establish a completed event independently.

## Why 13 valid pairs were refused

The [grades](transfers.json) and [reading records](coverage.json) show two overlapping causes. In nine pairs only the roles were wrong, in three only the status was wrong, and MB02 had both problems.

* **Ten pairs reversed the sender and courier.** Seven receipt occurrences (LB05, LB08, LC05, LC08, MB02, MD02, MD03) and three departure occurrences (LA05, LA08, MC03) came from seven distinct sentences. In “Penny received Cody's whisk through Jean,” the reader made Jean the sender and Cody the courier. That one reading blocked both LB05 and LB08. The evidence prompt never saw the receipt because the reader already marked it completed.
* **Four pairs left actual dispatches planned.** Each shipment followed earlier arrangements. In [LC12, LD04, MA02 and MB02](EVIDENCE.md), the winning reference described a plan, a denial, a denial and a cancellation respectively. Guarded declined all four before the evidence prompts ran.

The [next test](../ROADMAP.md#current-experiment) targets the more frequent error. A possessive identifies an owner, who need not be the sender. The test must include reports where those people differ.

## What changed

All four methods start from the same frozen copy replies. Baseline applies the [dispatch check](../clause-rule.lang). For eligible planned readings, Guarded compares a masked report with [eight fixed references](anchors.json) using Nomic. When a dispatch, departure or receipt reference wins outright and the intention and sender checks both pass, Guarded changes the status to completed. Each evidence prompt reviews the same Guarded promotions in isolation. It can only keep a promotion or return the report to planned.

The [Quoted prompt](../quote-prompt.lang) asks for a completed event, an actor and a passage. The [Named prompt](../named-prompt.lang) adds questions about the proposed sender, courier and recipient. It contrasts each completed action with a plan or expectation and offers abstention. The response format and [evidence checks](../quote-rule.lang) are identical. The frozen Qwen3 4B model saw one report at a time, without the partner, grades or winning reference. We ran Quoted first, then Named in the same report order. The M4 selector and circuit stayed fixed. No model was trained.

The [design commit](https://github.com/MavenRain/cubical-inference-pilot/commit/72e5b7e671416c6d59a1d20a009224ced89a709c) preceded the independent writing. The [collection commit](https://github.com/MavenRain/cubical-inference-pilot/commit/508c8835d4d9858854107f5cec9a80ce60d3c6bb) froze the [96 sentences](wording.json), questions, labels and scorer before the first live call. The [writing review](REVIEW.md) and [study design](design.json) document the assignment and reuse checks.

The 96 fresh pairs contain 42 expected transfers and 54 expected refusals. They cover 156 distinct sentences. Each of 12 matched groups repeats a partner four times. A single blinded agent wrote the independent reports. We found no exact reuse across 1,776 earlier report occurrences. Repeated partners, a single writer and a fixed prompt order limit what this run can establish.

## Which readings changed?

Each cell shows **reports read as completed / reports whose pair was approved**. A pair can still be refused because the other report fails or the roles conflict. The [groups](breakdown.json) overlap. Each occurrence of a repeated report counts.

| Reports | Count | Baseline | Guarded | Quoted | Named |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched dispatch | 12 | 2 / 0 | 12 / 9 | 11 / 8 | 12 / 9 |
| Matched arrangement | 12 | 0 / 0 | 11 / 8 | 8 / 7 | 0 / 0 |
| Matched promise | 12 | 0 / 0 | 10 / 8 | 1 / 1 | 0 / 0 |
| Independent arrangement | 4 | 0 / 0 | 0 / 0 | 0 / 0 | 0 / 0 |
| Independent promise | 4 | 0 / 0 | 2 / 2 | 0 / 0 | 0 / 0 |
| Independent schedule | 4 | 0 / 0 | 0 / 0 | 0 / 0 | 0 / 0 |
| **All firm future shipments** | **36** | **0 / 0** | **23 / 18** | **9 / 8** | **0 / 0** |
| Dispatch after arrangements | 18 | 4 / 2 | 14 / 9 | 14 / 9 | 14 / 9 |
| Dispatch naming who carries the item | 18 | 3 / 1 | 16 / 9 | 15 / 8 | 16 / 9 |
| Departure with delivery ahead | 47 | 0 / 0 | 45 / 28 | 44 / 24 | 45 / 18 |
| Such departures on positive pairs | 24 | 0 / 0 | 24 / 18 | 24 / 18 | 24 / 18 |

Guarded promoted 23 of the 36 future reports. Named abstained on all 23. The other 13 never reached the prompts. Quoted had nine false completions, including LC06, where a role error on the other side already blocked transfer. This distinction matters for the [registered test](PROTOCOL.md#decision), which counts future readings even on refusals.

Relative to Quoted, Named corrected 12 fresh statuses and introduced no new status errors. Nine corrections were future shipments. LC09, MB12 and MD11 were completed events. MB12 still had incorrect roles, and MD11 lacked a reading for its partner. Neither pair transferred.

## Reading accuracy

Each method column counts **status errors / status errors on refused pairs** among reports admitted by the initial reader. Roles are identical across methods.

| Sample | Admitted | Correct role triples | Baseline | Guarded | Quoted | Named |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Matched | 96 | 84 | 44 / 44 | 23 / 7 | 12 / 4 | 2 / 2 |
| Independent | 94 | 88 | 48 / 48 | 10 / 8 | 10 / 10 | 8 / 8 |
| **Fresh total** | **190** | **172** | **92 / 92** | **33 / 15** | **22 / 14** | **10 / 10** |
| Historical controls | 10 | 4 | 7 / 7 | 3 / 3 | 4 / 4 | 3 / 3 |

Named missed the status on four dispatches, two departures, three denials and one condition. None introduced a new false completion. The seven fresh promotions with wrong roles were LA05 through LA08 target, MB12 source, MC03 source and MC05 source. The four LA reports share the same departure. All seven pairs were refused.

## What the evidence actually says

I read both sets of 91 replies against their reports and [fresh labels](validation.json) or [control labels](../clauses/regression-answers.json). The [Quoted audit](quoted-audit.json) and [Named audit](named-audit.json) check the event and the actor separately. The actor is compared with the person assigned to the **claimed** event. A model can name the correct courier while imagining a departure.

| Evidence decision | Quoted calls | Quoted occurrences | Named calls | Named occurrences |
| --- | ---: | ---: | ---: | ---: |
| Accepted | 73 | 91 | 68 | 86 |
| Abstained | 14 | 14 | 23 | 23 |
| Actor disagreed with proposed role | 3 | 3 | 0 | 0 |
| Quote failed grounding | 1 | 1 | 0 | 0 |
| Malformed | 0 | 0 | 0 | 0 |

The checker compares the actor with the proposed roles. The audit compares the same actor with the independently assigned roles. Counts of wrong events and wrong actors can overlap.

| Among accepted claims | Quoted calls | Quoted occurrences | Named calls | Named occurrences |
| --- | ---: | ---: | ---: | ---: |
| Both match | 53 | 68 | 61 | 76 |
| Event differs | 18 | 18 | 6 | 9 |
| Actor differs | 3 | 6 | 5 | 8 |
| Proposed roles differ | 5 | 8 | 7 | 10 |

The 18 event differences among Quoted's accepted calls comprise nine future shipments, six dispatches where it quoted the person carrying the item (LC01, LC05, LC08, LD01, LD09, LD12), one departure it called a dispatch (MC05) and two controls (V03, J03). Its three actor differences were LA05, MC03 and MC05.

**Every accepted Named disagreement came from a wrong role triple.** It missed both event and actor on LA05, MB12, MC05 and X09, the actor alone on MC03, and the event alone on V03 and J03. All were on refused pairs. In MB12, Eve left with Basil's trolley. The initial reader reversed Eve and Basil. Quoted identified Eve's departure, which the role check rejected. Named accepted Eve as dispatcher. The status became correct while the event and actor disagreed with the key.

Quoted also rejected LC09 and X09 for actor mismatches. On X09 the dispatcher Ned was correct in the Quoted reply and wrong in the supplied roles. Named read the handoff as Ned's departure. On MD11, Quoted offered only “Liam.” for a departure and failed the quotation check. Named identified Peter's dispatch. On the historical V03 and J03 controls, both prompts read a departure where the older key records dispatch. The words “headed out” and “set out” support a departure reading. These are disagreements with a fixed key. We kept the labels and scores as frozen.

## Model calls and coverage

| Stage | Report occurrences including controls | Calls | Reuse |
| --- | ---: | ---: | --- |
| Initial Qwen reading | 200 admitted out of 202 | 164 | 36 reused readings |
| Nomic comparison | 139 eligible | 1 batch | 121 masked queries, 18 repeats, 8 references |
| Quoted evidence | 109 promoted | 91 | 18 repeats |
| Named evidence | 109 promoted | 91 | 18 repeats |

The initial calls split into 60 matched, 94 independent and 10 control requests. The reader skipped two conditional sentences beginning with “Whether” before calling Qwen (MC11 target and MD11 source). The [name reader](../mention-spans.lang) counts the opening word as a fourth candidate and requires exactly three. Both pairs stay in the denominator. The [vector request](request.json) uses one row per distinct eligible original within a panel, even if masking produces identical queries.

Each prompt reviewed 45 matched, 42 independent and four control reports. Each evidence method alone used 255 Qwen calls including the initial readings. The full comparison shared those readings and took 346 Qwen calls and one Nomic batch. The [protocol](PROTOCOL.md#collection-order) pins model digests and settings.

We deferred MB once when the shared worker disappeared during preflight. No MB request had been sent. Collection began after a fresh idle check. No batch was interrupted and no observed reply was retried.

Across 96 fresh pairs, five controls and four methods, the [study runner](../named-study.lang) checked the circuit against its symbolic computation and verified an Errand and an Rzk source for each of 120 issued actions. The count includes actions on the same pair under different methods. The grader repeated the checks before loading the answer keys.

## Panel records

[Replay the study](REPLAY.md) offline with the [pinned inputs](inputs.sha256). The [request list](requests.json) connects Guarded promotions to the [Quoted](quoted.json) and [Named](named.json) exchanges. The [report ledger](EVIDENCE.md) shows the nearest reference and both decisions.

| Panel | Reports | Answers | Initial Qwen reading | Proofs | Grades |
| --- | --- | --- | --- | --- | --- |
| LA | [Questions](la-questions.json) | [Key](la-answers.json) | [Exchanges](la-copy-pool.json) | [Sources](la-proofs.json) | [Results](la-results.json) |
| LB | [Questions](lb-questions.json) | [Key](lb-answers.json) | [Exchanges](lb-copy-pool.json) | [Sources](lb-proofs.json) | [Results](lb-results.json) |
| LC | [Questions](lc-questions.json) | [Key](lc-answers.json) | [Exchanges](lc-copy-pool.json) | [Sources](lc-proofs.json) | [Results](lc-results.json) |
| LD | [Questions](ld-questions.json) | [Key](ld-answers.json) | [Exchanges](ld-copy-pool.json) | [Sources](ld-proofs.json) | [Results](ld-results.json) |
| MA | [Questions](ma-questions.json) | [Key](ma-answers.json) | [Exchanges](ma-copy-pool.json) | [Sources](ma-proofs.json) | [Results](ma-results.json) |
| MB | [Questions](mb-questions.json) | [Key](mb-answers.json) | [Exchanges](mb-copy-pool.json) | [Sources](mb-proofs.json) | [Results](mb-results.json) |
| MC | [Questions](mc-questions.json) | [Key](mc-answers.json) | [Exchanges](mc-copy-pool.json) | [Sources](mc-proofs.json) | [Results](mc-results.json) |
| MD | [Questions](md-questions.json) | [Key](md-answers.json) | [Exchanges](md-copy-pool.json) | [Sources](md-proofs.json) | [Results](md-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |
