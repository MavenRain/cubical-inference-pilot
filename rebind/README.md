# M5 sender and courier comparison

**Keep Named as the research reference.** Asking Qwen to read the sender and courier a second time helped on matched sentences and hurt on independently written reports. Rebound gained three faithful transfers and prevented three false ones on the matched sample. It lost one faithful transfer and corrected no reversal on the independent sample. The [frozen rule](PROTOCOL.md#decision) requires gains on both samples and preservation of each faithful transfer.

| Sample | Should transfer / refuse | Faithful, Named to Rebound | False, Named to Rebound | Reversal occurrences, Named to Rebound |
| --- | ---: | ---: | ---: | ---: |
| Matched | 28 / 20 | 19 → 22 | 3 → 0 | 6 → 0 |
| Independently written | 24 / 24 | 19 → 18 | 1 → 1 | 6 → 8 |
| **Fresh total** | **52 / 44** | **38 → 40** | **4 → 1** | **12 → 8** |
| Historical controls, separate | 3 / 2 | 1 → 1 | 0 → 0 | 0 → 0 |

Transfers count pairs. Reversals count individual reports with the correct recipient and an exchanged sender and courier. The [decision](summary.json), [paired outcomes](transfers.json), [all 202 report occurrences](EVIDENCE.md) and [offline replay](REPLAY.md) are available together.

## Outcomes by pair

| Effect of Rebound | Pair IDs |
| --- | --- |
| Gained a faithful transfer | [NA09, NA10](na-results.json), [NB05](nb-results.json) |
| Prevented a false transfer | [NA03, NA07](na-results.json), [NB11](nb-results.json) |
| Lost a faithful transfer | [OA04](oa-results.json) |
| Damaged a reading on a pair both refused | [OD11](od-results.json) |
| Still made a false transfer | [OC08](oc-results.json) |

All four false transfers by Named were real sender and courier exchanges. Both methods refused all ten commitments, ten denials and four exchanges involving the recipient. Both methods recorded zero false completions. The [final statuses](observations.json) were identical on every report. All approvals with a reading error were false transfers. There were no additional cases where the action happened to be right despite a wrong reading.

## A checked transfer can still be false

### One metronome

[NA03](na-questions.json) pairs “Noel received Ivan's metronome through Kara.” with “Kara sent the metronome to Noel through Ivan.” Under the [ownership convention](PROTOCOL.md#fresh-sample), Ivan sent the item in the first report and Kara in the second.

Named assigned Kara as sender on both sides and issued `120/NHI`. The [proofs](na-proofs.json) check that the supplied mapping carries the disclosure settings from hide name, show initials, show name to show name, hide name, show initials. Rebound corrected the first reading. Its [circuit and symbolic selector](na-results.json) agreed on refusal. The selector refused the transfer even though the circuit could compute a permutation.

### One spatula

[OC08](oc-questions.json) gives the harder case.

> Owen sent the spatula to Kent through Molly.

> Kent received the spatula Molly sent through its owner, Owen.

The [key](oc-answers.json) exchanges Owen and Molly. The initial reading put Owen in the sender role both times. In the second report the role reader quoted the whole sentence and returned Molly for **both** roles. The [decision](role-votes.json) rejected that answer as `wrong-names`, preserving the reversal. Both methods issued `201/INH`. Their [Errand and Rzk proof sources](oc-proofs.json) are byte-identical for this pair.

## When the courier owns the item

There were six independently worded receipts in which the courier owned the item. Four had a sender and courier reversal. For each of those four, the role reader supplied the correct sender twice.

| Report | Returned twice | Labeled courier | Pair outcome with both methods |
| --- | --- | --- | --- |
| [OB02/source](ob-answers.json) | Iris | Ned | Missed transfer |
| [OC02/target](oc-answers.json) | Craig | Megan | Missed transfer |
| [OC05/target](oc-answers.json) | Britta | Alvin | Missed transfer |
| [OC08/target](oc-answers.json) | Molly | Owen | False transfer |

See the [writing cards](assignments.json), [raw replies](role-replies.json) and [role decisions](role-votes.json). The same name appeared twice in one more fresh reply, [OD08/source](od-results.json), whose initial assignment was already correct. A repeated name was never used to change a reading.

The other two initial reversals in the independent sample also survived. [OA11/source](oa-results.json) kept the original reading. [OB07/target](ob-results.json) gave “its owner” in place of a name. Among six independently written departures where the courier owned the item, reversals went from zero to two, OA04/target and OD11/target. The labeled sender appeared first among the candidates in OA04 and second in OD11. These small groups suggest what to test next. They do not establish a general effect of ownership or name order.

## Why both assignments passed completion review

All five revised planned readings passed completion review under both assignments. [The two sets of replies](named.json) show how much the evidence can depend on the roles already in the question.

| Report | Named review | Rebound review |
| --- | --- | --- |
| NA07/source | Lena dispatched | Lena departed |
| NB05/target | Thea dispatched | Thea departed |
| NB11/target | Ida dispatched | Ida departed |
| OA04/target | Seth dispatched | Wanda dispatched |
| OD11/target | Vic departed | Vic dispatched |

In [OA04](oa-questions.json) the writer said, “Seth sent the bowtie with its owner, Wanda, who has left and still needs to deliver it to Eva.” The [role reader](role-replies.json) copied the entire report exactly and assigned Wanda as sender. The follow-up accepted “Seth sent the bowtie with its owner, Wanda” as evidence that Wanda dispatched it. Her name is present. The verb still belongs to Seth.

In [OD11](od-questions.json), Vic owns the guitar and carries it after Ingrid sends it. Both reviews quoted the full sentence and named Vic. The [second review](named-votes.json) switched Vic's action from departure to dispatch. Checking a name inside a quotation doesn't establish what that person did.

## What changed

[Named](../named/README.md) reads the three roles and the event status. A completed reading can proceed without an embedding query. For an eligible planned reading, eight frozen reference documents, the existing intention and sender checks and a question about a named actor can establish completion.

**Rebound** asks one extra [question](../rebind-prompt.lang) before masking, even on reports already marked completed. Qwen sees the report and two candidates in mention order. The first assignment, partner, status, scores and labels are hidden. [Only a complete reversal with an exact copy of the entire report](../rebind-rule.lang) exchanges sender and courier. The recipient and initial status stay fixed. A changed assignment gets a new mask, scores and completion decision when eligible.

Both methods share the first reading and reuse identical evidence. Both run the same frozen circuit, symbolic check, field transport and M4 selector. No training or threshold changes were involved. Errand and Rzk [check different claims](../GUIDE.md#the-two-claims) about the supplied reading. Neither establishes who actually sent or carried the item.

### Design and decision rule

The [design commit](https://github.com/MavenRain/cubical-inference-pilot/commit/a699adbfb13f38162674c7b18811782cc6bc80aa) fixed the [protocol](PROTOCOL.md), rule, role prompt, matched panels and individual writing cards. A [blinded writer](AUTHORSHIP.md) received the 96 individual cards in ticket order. The [review](REVIEW.md) accepted the first submission unchanged. The [second commit](https://github.com/MavenRain/cubical-inference-pilot/commit/0cf76c4d21471e99a0290c071e2b53f6f63ba977) froze all wording, labels, scoring and replay before collecting any replies.

The 12 [matched groups](matched.json) each vary one report against one partner used four times. The [independent sample](wording.json) uses fresh wording for both sides. Across the two samples, 52 pairs should transfer and 44 should be refused. Those 44 include 20 true sender and courier exchanges, four other exchanges, ten future commitments and ten denials. Eight positive pairs include an actual dispatch after earlier arrangements.

A **faithful transfer** requires the expected action and correct readings on both sides. A **false transfer** issues the wrong action or acts on a pair that requires refusal. An approval with a reading error can overlap either a false transfer or a correct action. Refusals count in the report-level diagnostics.

To adopt Rebound we required strictly fewer sender and courier reversals and strictly more faithful transfers in **each** fresh sample. Every faithful Named transfer had to survive. A single new false transfer, approval with a reading error or false completion would fail the rule, even if another error disappeared. The five historical controls had to pass separately.

## Coverage and cost

The [coverage report](coverage.json) counts every repeated partner in the reading totals and counts each shared model request once. Vector and evidence columns show Named requests plus extra requests needed to evaluate changed assignments.

| Sample | Report occurrences | Copy calls | Role calls | Vector queries | Named evidence calls |
| --- | ---: | ---: | ---: | ---: | ---: |
| Matched | 96 | 60 | 57 | 40 + 3 | 34 + 3 |
| Independent | 96 | 93 | 91 | 67 + 2 | 56 + 2 |
| Controls | 10 | 10 | 10 | 8 + 0 | 4 + 0 |
| **All** | **202** | **163** | **158** | **115 + 5** | **94 + 5** |

The shared comparison used 420 Qwen calls in total. The extra role pass and its affected evidence checks cost 163 calls, including controls. A [single Nomic request](request.json) embedded eight references and 120 queries. The [binding](binding.json) records the request and response hashes. Of 129 proposed completions across the two schedules, 123 passed evidence review. The 99 distinct [evidence calls](named.json) produced 93 accepted replies, five abstentions and one actor mismatch.

Three independent reports were skipped at extraction. Five more distinct reports lacked assigned roles. Of 158 distinct [role replies](role-replies.json), 136 retained the initial roles explicitly, eight reversed them and 14 returned invalid names. No role reply abstained, was malformed or failed the quotation check after passing the name check. Thirty-six repeated occurrences reused a reply. All eight reversals were distinct.

All [five controls](regression-results.json) passed. Both methods refused W07, X09, V03 and J03 and made the required faithful `201/INH` transfer on P05. The rule allows refusal on V03 and J03. They still count as missed valid transfers.

[Replay the study](REPLAY.md) to check the 414 manifest entries and regenerate 53 outputs, including proofs for all 85 issued actions across both methods and controls. The [model settings](PROTOCOL.md#collection-order) were fixed. Collection completed without interruption or retry of an observed answer. A new model run can still produce different replies.

## Remaining misses and next test

The [case differences](transfers.json) and [individual readings](EVIDENCE.md) separate the remaining failures.

| Missed valid pairs | Roles only | Status only | Both | Total |
| --- | ---: | ---: | ---: | ---: |
| Named | 9 | 1 | 4 | 14 |
| Rebound | 7 | 1 | 4 | 12 |

Six of Named's misses involved the specific sender and courier reversal. Seven involved other role errors. In particular, all six matched receipts missed by both methods begin with a phrase naming the courier. In three the recipient was wrong, and in three the roster was missing. This check requires an assigned roster and freezes the recipient, so it cannot fix either problem. Four also had a status error on the repeated partner. OA06, an actual dispatch after arrangements, was the only miss due to status alone.

This is one synthetic study with one blinded writing agent, a repeated partner in each matched group and a narrow interpretation of ownership. It cannot establish accuracy on natural reports. Changing the answer format might prevent duplicate names while leaving the confusion about ownership intact, or even replace an invalid answer with a confident wrong one.

**Next M5 test.** Compare Named with a single choice of sender from the two candidates, allowing abstention. Derive the courier as the remaining candidate, require the original quotation and keep the same checks. Test on fresh matched and independently worded reports, especially receipts and departures where the courier owns the item. The [roadmap](../ROADMAP.md#current-experiment) gives the adoption criteria.
