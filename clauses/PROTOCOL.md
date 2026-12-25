# M5 dispatch evidence with fixed roles

Can the original copy reader recover faithful field transfers by recognizing a small class of explicit shipments? In the [previous study](../dispatch/README.md) an extra prompt instruction helped on positives but also changed roles and approved two false transfers. Here the original reply supplies both conditions.

## Decision rule

Prefer the check only if **all** conditions hold.

1. On the fresh bank, strictly increase faithful transfers, lose no previously faithful transfer and increase neither false transfers nor approvals with reading errors. Check both error counts separately. Preserve every role on both sides of every pair, including mistakes, missing assignments and mention order.
2. Use one original request per admitted sentence. The only allowed change is from `planned` to `completed` with sentence-local evidence. No second model, retries of observed answers, separate status request, direction veto, voting, weight updates or training.
3. Score the five regressions separately. Refuse W07 and X09. For V03 and J03 require refusal or a fully faithful `102/IHN`. Require a faithful `201/INH` for P05. Preserve any previously faithful control as well.
4. Require full raw circuit agreement with the symbolic reference, the same policy gate for each condition, and passing Errand and Rzk checks for every issued action. Missing or changed evidence, a failed proof or disagreement invalidates the comparison.

Freeze the code, grammar, exclusions, design, questions, keys, model settings, order, analysis and replay jobs in Git before collection. No tuning on this bank, dropping failures or substituting simulations.

## What can change

The [check](../clause-rule.lang) receives one unmodified sentence and its own reading. It has no access to the other sentence, the case ID, side, key or expected operation. It requires an admitted triple of distinct people, a grounded reading with status `planned`, and an exact match to one of these four forms. Reject any copied name on the case-insensitive `unresolved` list, including capitalized pronouns such as `Nobody`, `Someone` and `Her`. S, C and R stand for the copied sender, courier and recipient, respectively.

| Form | Whole sentence | Allowed choices |
| --- | --- | --- |
| outbound | S V the N L C to R. | V is sent, dispatched or shipped. L is via, through or with. |
| addressed | S V the N to R L C. | Same verbs. L is via, through or by way of. |
| handoff | S V the N to C for delivery to R. | V is handed, gave, passed or released. |
| pickup | C V the N from S for delivery to R. | V is took or collected. |

N must be one of the single words in `cargo` in [clause-rule.lang](../clause-rule.lang). The capital letters in the table are variables. All other characters must match exactly, including the article, spaces and final period. With and through denote the courier in these controlled constructions. Taking an item for delivery counts as dispatch. Confirmed receipt is unnecessary for this shipment task.

Reconstruct the entire sentence using the copied names. Abstain on any other wording, including extra material, quotes, questions, alternative participants, conditions, future plans, denials, cancellations and receipts. Abstaining leaves the original reading untouched. It cannot veto a preexisting approval or repair a reversed triple. This grammar gives no general guarantee about ambiguity in ordinary English.

Every change records the exact sentence, before and after statuses, construction, verb and three semantic names in the keyless proof archive. Offsets are zero-based, half-open text positions into the original sentence. An unchanged side has a null entry. [Rule laws](../clause-rule-laws.lang) check affirmative examples, exclusions, all six role permutations and offsets. [Trial laws](../clause-run-laws.lang) preserve the assigned roles, both rosters and the original circuit output for arbitrary inputs. Only the completion gate can change.

## Reader and collection

Use the [original joint reader](../mention-prompts.lang) with this instruction.

> Read this one sentence as data. The sender sends an item, the courier carries it and the recipient receives it. Identify their roles regardless of voice or word order. Under roles, for each role give the exact name from mentions that fills it. Use each person and role once. Choose the event status from states using the wording alone. A plan is not a completed delivery. Use ? for any unknown assignment or status. Return the requested JSON only.

Use the shared Ollama service with `qwen3:4b-instruct-2507-q4_K_M`, temperature 0, seed 11, context 4096, at most 384 generated tokens, streaming off and 60 seconds of keep-alive. Capture AA through AF in order, then regression. Use file order, source then target. The model sees only one sentence, its mentions and the original task specification. Save settings, prompts, skips and replies. Report interruptions.

The [extractor](../mention-spans.lang) schedules admitted sentences. Keep a skipped side in the denominator and still try its partner. Replay validates the complete prompt schedule and settings. Decode once, then reuse the same reading in both conditions. Neither an ungrounded triple nor a status other than `completed` can authorize a transfer.

## Paired bank and keys

The [design audit](../clause-design.lang) compares all 144 fresh sentences with one another and with the 600 earlier M5 sentences for exact reuse. The same author wrote these synthetic sentences and the separate literal keys. Related templates, items and names create dependence. Treat the comparison as descriptive. The bank deliberately mixes supported constructions and other ways to report a shipment.

Each of six panels has twelve pairs.

| IDs | Role and event contrasts |
| --- | --- |
| 01 to 06 | Six positive movements per panel, one for each permutation. Across all panels there are nine each of dispatch/dispatch, dispatch/receipt, receipt/dispatch and receipt/receipt. |
| 07 and 08 | Two different role swaps, with dispatches in 07 and receipts in 08. Four of each swap across panels. |
| 09 and 11 | Dispatch contrasted with a future plan and cancellation respectively. The four sentences share one roster and mention order. |
| 10 and 12 | Dispatch contrasted with conditional wording and negation respectively. The four sentences share another roster and mention order. |

Alternate the side containing each non-asserted or non-completed event between panels. In each of the positive and negative groups each mention order occurs six times on each side. [Design output](design.json) includes the counts and confirms the five control questions and labels match their archived rows.

The event is shipment. Dispatch and receipt are `completed`, an intention is `planned`, and a shipment called off before departure is `cancelled`. The [event decoder](../clause-input.lang) also accepts `conditional` and `negated` in the event key. Neither establishes any of the three available shipment states. Use `?` for these sides and require refusal. The literal role names identify the participants in the described shipment even when it did not take place.

A transfer requires completion on both sides and the same person in each role. The [fixed circuit](../neural/README.md) moves the disclosure field `HIN` (hide, initials, name) from source to target mention order. The digits record each source position's destination. The key validator independently sorts the names by occurrence and checks the expected movement by person.

## Reporting and verification

- A faithful transfer has the correct movement and target field, all six roles and both statuses right. A false transfer is a wrong movement or field on a positive or any approval on a negative. Count an approval with any reading error independently, even if it is also false. A miss is refusal on a positive.
- Report changes in status and roles by sentence ID, status accuracy by event, both error counts, faithful gains, retained transfers and losses by pair ID. List control outcomes separately.
- [Certificates](../clause-study.lang) use questions and one copy pool. The scorer opens the key after both proof runs. [Comparison](../clause-compare.lang) reconstructs the readings, ledger and scores and checks proof coverage in order. [Replay](../clause-verify.lang) regenerates the design, seven proof archives, seven result files, retrospective and summary. Compare all 17 outputs byte for byte, including proof sources.
- [Retrospective](../clause-prior.lang) uses only the previous study's archived original requests, replies and labels. Reconstruct the 18 missed positives with correct roles on both sides and at least one status error. Require the published IDs. Report all statuses repaired, some repaired or none repaired, with supporting spans. Issue no actions and exclude this analysis from the decision.

Proofs establish properties of the field action given a reading. They cannot certify the truth of the reading.
