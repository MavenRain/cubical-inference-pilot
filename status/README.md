# Does a separate status request help?

**Keep the joint reader for this pilot.** A second request recovered 10 of 36 valid transfers with fully correct readings, up from 6. It also approved [J03](#how-j03-passed-both-checkers) with the sender and recipient reversed. That raised approvals based on a mistaken reading from zero to one, violating the [frozen decision rule](PROTOCOL.md#decision-rule). The extra request doubled the number of model calls.

On each admitted sentence we ran the [existing joint reader](../mention-prompts.lang) once. It copied the three names into roles and predicted event status. The comparison arm reused those exact assignments and replaced only the status with [a second prediction](../status-reader.lang) from the sentence alone. The field could travel as soon as the item was actually sent. Receipt was sufficient but optional.

## Results on 72 synthetic pairs

| Outcome | Joint | Separate status |
| --- | ---: | ---: |
| Exact transfer with all roles and statuses correct | **6 / 36** | **10 / 36** |
| Exact transfer regardless of reading | 6 / 36 | 11 / 36 |
| Refusal on a valid transfer | 30 / 36 | 25 / 36 |
| Correct refusal on a negative | 36 / 36 | 36 / 36 |
| False transfers | 0 | 0 |
| Issued actions with a reading error | 0 / 6 | 1 / 11 |
| Circuit disagreements with the symbolic reference | 0 / 72 | 0 / 72 |
| Actions accepted by both proof checkers | 6 / 6 | 11 / 11 |
| Model calls, including the shared joint pass | 140 | 280 |

A false transfer means approving a negative or issuing the wrong movement or field on a positive. An exact transfer can still have a reading error. Only the first row counts toward recovery in the decision rule. Both arms agreed with the symbolic reference before and after the status policy. The two columns share 140 calls. The experiment made 280 calls in total.

The [paired results](summary.json) show that the separate request gained six faithful transfers (J02, J06, L01, L03, L04, M05), kept four (J04, L02, L05, M03) and lost two ([I02](i-results.json) and [K05](k-results.json)). Both losses came from a new `?` on a confirmed receipt. The net improvement was four faithful transfers for 140 extra calls.

## What happened to status accuracy?

Each row includes all sentences with that key event. The model chooses from the three policy statuses or `?`. A skip means no request was made. Neither arm returned an invalid status.

| Reader | Key event | Completed | Planned | Cancelled | Unknown | Skipped |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Joint | Dispatched | 4 | 54 | 0 | 0 | 2 |
| Separate | Dispatched | 40 | 4 | 0 | 14 | 2 |
| Joint | Received | 48 | 10 | 0 | 0 | 2 |
| Separate | Received | 43 | 0 | 0 | 15 | 2 |
| Joint | Planned | 0 | 12 | 0 | 0 | 0 |
| Separate | Planned | 0 | 10 | 0 | 2 | 0 |
| Joint | Cancelled | 0 | 1 | 11 | 0 | 0 |
| Separate | Cancelled | 0 | 0 | 12 | 0 | 0 |

Comparing the same case ID and sentence side against the key, the second call corrected 38 statuses and turned eight correct ones into errors. Attempted status errors fell from 65 to 35 of 140, counting unknown as incorrect. Including four skips, errors fell from 69 to 39 of 144. The gain concentrated on dispatches. The separate instruction explicitly explains that sending the item is enough, so this test cannot tell whether the narrower task or the clearer definition caused the change.

## How J03 passed both checkers

The [two sentences](j-questions.json) say that Fern carried a parcel from Noa to Ravi.

> For Ravi, Fern left with the parcel from Noa at noon.
>
> Fern set out for Ravi with Noa's parcel on board.

The [key](j-answers.json) records Noa as sender and Ravi as recipient. Both [joint replies](j-copy-pool.json) made Ravi the sender, kept Fern as courier and made Noa the recipient. They called both events planned, so the joint policy refused. The [status-only replies](j-status-pool.json) correctly recognized both dispatches and removed that veto.

The mentions change from `Ravi, Fern, Noa` to `Fern, Ravi, Noa`. Matching by the same mistaken roles on both sides still swaps just the first two positions. The resulting action `102/IHN` is exactly the [expected movement and field](j-results.json). Both [proofs for J03](j-proofs.json) use the proposed shared roster `Ravi, Fern, Noa`. They establish transport conditional on that roster. They cannot tell which person sent the parcel.

## Where recovery is limited

The extractor admitted 140 sentences, all with the right three names in order. All 140 role assignments were grounded, but 26 put at least one name in the wrong role. Both approaches inherited these errors.

As a diagnostic, take the 36 positive pairs and compare each saved role name with its corresponding key, ignoring status. Two pairs had a skipped side (H01 and K03). Another 15 had at least one incorrect role. That leaves **19 of 36** as the ceiling on faithful transfers if only status can change. The joint request missed 13 of these 19 and the separate request missed nine. This count explains the bottleneck and does not change the decision rule.

These are synthetic examples in one frame. The same author wrote the examples and keys. There was no independent human adjudication. Zero observed false transfers does not establish a zero error rate. The [next test](../ROADMAP.md#current-experiment) focuses on evidence for the direction of a shipment.

## Collection notes

The shared local service reported `qwen3:4b-instruct-2507-q4_K_M` with ID `0edcdef34593`. No training or weight edits were used. Before H's status pass, the worker disappeared during preflight. Collection resumed after an idle check. No answer was rerolled.

A temporary compiler build disappeared around panel H. Its capture commands used a search path, so the exact executable for each of those two commands is uncertain. A regression run exposed the fallback to an incompatible installed compiler. We rebuilt the [pinned revision](../README.md#try-it-offline), reproduced the original compiler hash with the original runtime path, and used the rebuilt compiler directly for panels I through M. All six panels, including H's original saved prompts and replies, passed replay with the pinned revision.

## Archive

We [froze the experiment](https://github.com/MavenRain/cubical-inference-pilot/commit/7e443bbb7e06bb15ee81d9bd75dabcaebe8a37db) before collection. The [protocol](PROTOCOL.md) specifies the policy, paired decision rule and order of requests. The [design audit](design.json) checks the key distribution and all six mention orders. [Replay the archive](REPLAY.md) to verify the saved replies against the prompts, proofs and [combined report](summary.json).

| Panel | Input | Joint replies | Status replies | Evidence |
| --- | --- | --- | --- | --- |
| H | [Questions](h-questions.json) · [Key](h-answers.json) | [Copy](h-copy-pool.json) | [Status](h-status-pool.json) | [Cases](h-results.json) · [Proofs](h-proofs.json) |
| I | [Questions](i-questions.json) · [Key](i-answers.json) | [Copy](i-copy-pool.json) | [Status](i-status-pool.json) | [Cases](i-results.json) · [Proofs](i-proofs.json) |
| J | [Questions](j-questions.json) · [Key](j-answers.json) | [Copy](j-copy-pool.json) | [Status](j-status-pool.json) | [Cases](j-results.json) · [Proofs](j-proofs.json) |
| K | [Questions](k-questions.json) · [Key](k-answers.json) | [Copy](k-copy-pool.json) | [Status](k-status-pool.json) | [Cases](k-results.json) · [Proofs](k-proofs.json) |
| L | [Questions](l-questions.json) · [Key](l-answers.json) | [Copy](l-copy-pool.json) | [Status](l-status-pool.json) | [Cases](l-results.json) · [Proofs](l-proofs.json) |
| M | [Questions](m-questions.json) · [Key](m-answers.json) | [Copy](m-copy-pool.json) | [Status](m-status-pool.json) | [Cases](m-results.json) · [Proofs](m-proofs.json) |
