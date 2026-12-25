# Does a shipment direction check catch mistaken approvals?

**Keep the joint reader for this pilot.** Separate status made 13 faithful transfers out of 36 valid pairs, up from 7. Adding the direction check reduced that to 12. The check stopped the old J03 error. On fresh data it blocked one faithful transfer and no mistaken approvals.

The [frozen rule](PROTOCOL.md#decision-rule) required at least one newly blocked mistake. The separate method made no mistaken approvals here, so the study could not establish whether the guard catches them on new examples. The earlier [status experiment](../status/README.md) documented one such error. These results leave the unguarded second request promising, with twice the calls and an unresolved risk.

## Results on 72 fresh synthetic pairs

The [copy reader](../mention-prompts.lang) proposed three roles and a status for each sentence. The second method kept the same roles and took the status from a [text-only request](../status-reader.lang). The [guard](../direction-rule.lang) used those same replies and could veto a transfer if a name after “from” contradicted the sender or a name after “for” contradicted the recipient.

| Outcome | Joint | Separate status | Separate with guard |
| --- | ---: | ---: | ---: |
| Faithful transfers | **7 / 36** | **13 / 36** | **12 / 36** |
| Refusals on valid pairs | 29 | 23 | 24 |
| Correct refusals on negatives | 36 / 36 | 36 / 36 | 36 / 36 |
| False transfers | 0 | 0 | 0 |
| Approvals with any reading error | 0 | 0 | 0 |
| Circuit disagreements, before or after policy | 0 | 0 | 0 |
| Issued actions accepted by both checkers | 7 / 7 | 13 / 13 | 12 / 12 |
| Model calls including the shared joint pass | 144 | 288 | 288 |

A faithful transfer requires the exact movement and field, all six roles and both statuses correct. All 32 issued actions across conditions met that standard. The same action can appear in more than one column. The guard used no additional requests. The entire run made 288 calls to `qwen3:4b-instruct-2507-q4_K_M` on the shared Ollama service. All 144 sentences had the expected candidate names. There were no skipped sentences, service interruptions or repeated calls.

The [paired records](summary.json) show nine gains from separate status (N01, O01, P02, Q02, Q06, R03, R05, S03, S06). Three previous approvals disappeared ([P01](p-results.json), [Q03](q-results.json), [R04](r-results.json)). All three had a confirmed receipt on the target side that the second request labeled `?`. The guard lost one more approval, P05.

## Why the guard blocked P05

> Moss waited for Evan's parcel and accepted it from Joan, the courier.

The subject received a parcel sent by Evan and handed over by Joan. Qwen [assigned all three roles correctly on both sides](p-results.json). The phrase “from Joan” describes the last handoff. The [screen](p-screen.json) treated Joan as the original sender and suppressed the correct `201/INH` transfer. Both original methods had issued it and [both checkers had accepted it](p-proofs.json).

The rule flagged 17 pairs, eight on the source and nine on the target. Separate status already refused 16. Only P05 changed the decision. The other 12 separate approvals survived, all faithful.

- **Reversed roles.** Qwen exchanged sender and recipient with the courier unchanged in 11 pairs, always on just one side. All 11 were already refused. The guard flagged 10 of those pairs. It never had a fresh approval with both sides reversed to test.
- **No comparison.** N11, O05, Q03 and R05 had no resolved cue on either side. [S11](s-screen.json) had a sender cue on an unbound side and no cue on the other side. O05 and R05 were faithful approvals. All five decisions stayed unchanged.
- **Ambiguous cues.** [R02](r-screen.json) named two people after “from” and [S06](s-screen.json) named two after “for”. The check abstained on those markers. Both transfers survived.

## What the J03 regression establishes

The [original J03 readings](../status/j-results.json) reversed Noa and Ravi on both sides. The two mistakes canceled in the field movement. The separate method issued the expected `102/IHN`, and both proofs passed under the proposed roles. The [replayed screen](j-screen.json) found contradictions in both sentences. The [regression](regression.json) now requires refusal. J03 contributed zero cases or calls to the fresh comparison.

Errand checks the univalent `PathP` and Rzk checks the Dedekind presentation. These checks validate the action given the readings. The independent keys tell us whether the readings matched the intended shipment. One author wrote the synthetic questions and keys without independent human adjudication.

## Where recovery was lost

This follow-up count explains the result. It does not affect the decision rule. In each panel's results, match the source and target entries in `events` to the statuses in `joint.cases` and `separate.cases` by ID. The guard inherits the separate statuses.

| Key event | Sentences | Joint predictions | Separate predictions |
| --- | ---: | --- | --- |
| Dispatched | 60 | 3 completed, 57 planned | 34 completed, 9 planned, 17 unknown |
| Received | 60 | 47 completed, 13 planned | 40 completed, 20 unknown |
| Planned | 12 | 12 planned | 12 planned |
| Cancelled | 12 | 12 cancelled | 12 cancelled |

The joint reader treated **every dispatch in the 36 valid pairs as planned**. Its seven faithful transfers all described receipt on both sides. In 27 valid pairs the copied roles were completely correct, leaving 20 misses attributable to status alone. Separate status reduced those misses to 14. The other nine valid pairs had a role error that replacing status alone could never fix.

The [next M5 test](../ROADMAP.md#current-experiment) isolates one change to the joint instruction. Make explicit that actual dispatch counts as completed shipment even before receipt. Measure any gain alongside changes to the roles, false transfers and mistaken approvals on fresh data.

## Inspect the evidence

The [protocol commit](https://github.com/MavenRain/cubical-inference-pilot/commit/1a60b07ee1ac0fe706c2e498e99a468c20a3dee1) froze the rule, scoring, questions and keys before collection. The [design audit](design.json) verifies the paired bank and its separation from earlier sentences. [Replay the study](REPLAY.md) to verify the [report](summary.json) and regenerate the proofs.

| Panel | Input | Joint replies | Status replies | Results and proofs |
| --- | --- | --- | --- | --- |
| N | [Questions](n-questions.json) · [Key](n-answers.json) | [Copy](n-copy-pool.json) | [Status](n-status-pool.json) | [Cases](n-results.json) · [Proofs](n-proofs.json) · [Guard](n-screen.json) |
| O | [Questions](o-questions.json) · [Key](o-answers.json) | [Copy](o-copy-pool.json) | [Status](o-status-pool.json) | [Cases](o-results.json) · [Proofs](o-proofs.json) · [Guard](o-screen.json) |
| P | [Questions](p-questions.json) · [Key](p-answers.json) | [Copy](p-copy-pool.json) | [Status](p-status-pool.json) | [Cases](p-results.json) · [Proofs](p-proofs.json) · [Guard](p-screen.json) |
| Q | [Questions](q-questions.json) · [Key](q-answers.json) | [Copy](q-copy-pool.json) | [Status](q-status-pool.json) | [Cases](q-results.json) · [Proofs](q-proofs.json) · [Guard](q-screen.json) |
| R | [Questions](r-questions.json) · [Key](r-answers.json) | [Copy](r-copy-pool.json) | [Status](r-status-pool.json) | [Cases](r-results.json) · [Proofs](r-proofs.json) · [Guard](r-screen.json) |
| S | [Questions](s-questions.json) · [Key](s-answers.json) | [Copy](s-copy-pool.json) | [Status](s-status-pool.json) | [Cases](s-results.json) · [Proofs](s-proofs.json) · [Guard](s-screen.json) |
