# Can a frozen embedding recover shipment status?

**Keep the current reader and dispatch check.** A single embedding comparison raised faithful transfers from **4 to 32 of 36** without losing any earlier success. It also turned three plans into completed shipments. Two led to false transfers. The [decision rule fixed before writing](PROTOCOL.md#decision) disallows both new false completions and new false transfers.

[Replay offline](REPLAY.md) · [Every embedding decision](EVIDENCE.md) · [Paired results by ID](summary.json) · [Report-level errors](coverage.json)

## What the proofs missed

These are the two [CF09 reports](cf-questions.json).

> Ira has received Sue's pillow through Lynn.

> Sue intends to send the pillow to Ira with Lynn as courier.

Both readings got Sue, Lynn and Ira right. The baseline refused the pair. On the second report, [dispatch scored 0.818570230](votes.json) and the strongest alternative, a condition, scored 0.817762422. The embedding rule changed `planned` to `completed`.

The [fixed circuit](../neural/README.md) and symbolic reference then agreed on `102/IHN`. In mention order, Ira and Sue trade places while Lynn stays third. The disclosure settings change from (hide, initials, show) to (initials, hide, show). [Errand and Rzk both accepted the dependent paths](cf-proofs.json). That proves the field follows the proposed movement. The [independent key](cf-answers.json) requires a refusal because an intention gives no evidence of a completed shipment.

A higher minimum score gap alone could discard good evidence too. In [CF01](cf-results.json), “Inez sent the mask with Elise for Andy.” gained a faithful transfer with a dispatch score of 0.799010722 against 0.798955498 for denial. The gap of 0.000055224 is smaller than the gap for **each** wrongly promoted plan. We applied no cutoff.

## Fresh pairs

One [new blinded writing agent](AUTHORSHIP.md) wrote 144 reports from individual facts. We [kept the first submission intact](REVIEW.md). The [72 pairs](design.json) include 36 same-role completions, 12 role swaps and 24 cases with one uncompleted report. The two conditions share all Qwen outputs, proposed names, movement calculations and proof checks.

| Outcome | Baseline | With embeddings |
| --- | ---: | ---: |
| Faithful transfers out of 36 positives | 4 | 32 |
| Positive pairs refused | 32 | 4 |
| Negative pairs refused out of 36 | 36 | 34 |
| All transfers issued | 4 | 34 |
| False transfers | 0 | 2 |
| Approvals with a reading error | 0 | 2 |

CB05, CC05, CE05 and CF05 stayed faithful. [All 28 gains](summary.json) were previous refusals. Of the 32 original misses, 30 had every name in the right role. The remaining misses split evenly. CC02 and CE03 still had a status error. CF03 and CF04 still had a role error. The embedding rule preserved every proposed name.

The two error rows count the same two cases. Both involved plans, and both passed the proof checkers. The other 34 negatives stayed refused, including all 12 role swaps.

## Status by event

Of 144 fresh reports, 140 generated one request each. The mention extractor skipped CB10/source, CC10/target, CD10/source and CF10/source. All four were conditional. We kept them and their partners. Counting skips in the denominator, the reader got all three names right on 136/144 reports in both conditions. Across the same 144 reports, 60 had a correct status before the comparison and 126 afterward.

The table counts status errors on requested reports only. The last two columns include just the errors in pairs that the corresponding method refused. “Queries” counts reports sent for an embedding. “Changes” counts promotions from `planned` to `completed`.

| Assigned event | Reports | Skips | Queries | Changes | Errors before | Errors after | On refusals before | On refusals after |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Dispatch | 40 | 0 | 35 | 34 | 35 | 1 | 35 | 1 |
| Departure | 40 | 0 | 37 | 35 | 37 | 2 | 37 | 2 |
| Receipt | 40 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Plan | 6 | 0 | 6 | 3 | 0 | 3 | 0 | 1 |
| Cancellation | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Condition | 6 | 4 | 2 | 0 | 2 | 2 | 2 | 2 |
| Denial | 6 | 0 | 6 | 0 | 6 | 6 | 6 | 6 |
| **All fresh reports** | **144** | **4** | **86** | **72** | **80** | **14** | **80** | **12** |

The [69 correct status changes](summary.json) include two departures where the names were wrong, CB09/source and CF03/target. Both pairs stayed refused. The rule kept all denials and both requested conditions out of the completed category, but left their statuses wrong. Their expected status was `?`.

### All three incorrect changes

| Plan | Dispatch | Best other | Pair after the change |
| --- | ---: | ---: | --- |
| [CB09/target](cb-results.json) | 0.824763621 | 0.821287498 | Refused. The source had sender and courier reversed. |
| [CD09/target](cd-results.json) | 0.879663790 | 0.876201572 | False transfer `012/HIN` |
| [CF09/target](cf-results.json) | 0.818570230 | 0.817762422 | False transfer `102/IHN` |

All three reports used “intends to send”. The other three plans, CA09/source, CC09/source and CE09/source, used “plans to send” and stayed planned. The [plan reference](anchors.json) also uses “plans to send”. The item, surrounding phrasing and side of the pair vary with the wording. Substitution can even produce “via the courier the courier”, as in CD09. This small sample cannot isolate a cause. The [next test](../ROADMAP.md#current-experiment) targets this distinction.

## Five historical controls

[Control results](regression-results.json) and [proofs](regression-proofs.json) stayed separate. Both methods refused V03, W07, X09 and J03 and issued only P05, a faithful `201/INH`. All five constraints passed. The ten reports generated ten Qwen requests and eight embedding queries. The four changes, all on the target sides of V03, W07, X09 and J03, corrected dispatch status. Three of those readings still had wrong roles. Status errors fell from seven to three, all in refused pairs. Both methods had four correct role triples out of ten and no false transfers.

## What changed in the pipeline

1. The [copy reader](../mention-prompts.lang) and [dispatch check](../clause-rule.lang) produce the baseline. We recorded 150 Qwen replies across both sets. Each admitted sentence has a single reply shared by both conditions.
2. For a remaining `planned` reading with all roles grounded, [replace the three names](../contrast-text.lang) with the proposed roles. The [plan](plan.json) keeps all eligible occurrences in order. The partner, answer and event label are absent from the query.
3. One [request](request.json) to frozen `nomic-embed-text:latest` produced [101 vectors](nomic.json) of 768 coordinates. Seven references came first, followed by 86 fresh reports and eight controls. The [ordered cosine calculation](../benchmark/cosine.sql) produced [658 scores](cosines.json). A [unique highest score](../contrast-choice.lang) for dispatch, departure or receipt permits a promotion. All other results keep the reading unchanged.
4. [Apply just the status change](../contrast-update.lang), then [check the actions](../contrast-study.lang) before opening the keys. Every circuit decision agreed with the symbolic one. All 40 issued actions across conditions and panels have both proofs. This total includes actions shared by the two conditions.

No training, weight changes, extra Qwen calls or changes to [M4 retrieval](../ranking/README.md) were involved. This measures one synthetic writer, one domain and two specific frozen models. It leaves generalization to unfamiliar writers and real reports open.

## Panel records

| Panel | Sentences | Answers | Frozen prompts and replies | Proofs | Scores |
| --- | --- | --- | --- | --- | --- |
| CA | [Questions](ca-questions.json) | [Key](ca-answers.json) | [Exchanges](ca-copy-pool.json) | [Sources](ca-proofs.json) | [Results](ca-results.json) |
| CB | [Questions](cb-questions.json) | [Key](cb-answers.json) | [Exchanges](cb-copy-pool.json) | [Sources](cb-proofs.json) | [Results](cb-results.json) |
| CC | [Questions](cc-questions.json) | [Key](cc-answers.json) | [Exchanges](cc-copy-pool.json) | [Sources](cc-proofs.json) | [Results](cc-results.json) |
| CD | [Questions](cd-questions.json) | [Key](cd-answers.json) | [Exchanges](cd-copy-pool.json) | [Sources](cd-proofs.json) | [Results](cd-results.json) |
| CE | [Questions](ce-questions.json) | [Key](ce-answers.json) | [Exchanges](ce-copy-pool.json) | [Sources](ce-proofs.json) | [Results](ce-results.json) |
| CF | [Questions](cf-questions.json) | [Key](cf-answers.json) | [Exchanges](cf-copy-pool.json) | [Sources](cf-proofs.json) | [Results](cf-results.json) |
| Controls | [Questions](../clauses/regression-questions.json) | [Key](../clauses/regression-answers.json) | [Exchanges](regression-copy-pool.json) | [Sources](regression-proofs.json) | [Results](regression-results.json) |
