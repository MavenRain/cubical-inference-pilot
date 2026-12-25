# Recognizing dispatch without changing roles

**Use the check for these controlled shipment reports.** It recovered 14 additional faithful transfers, kept all six previous successes and changed no role assignments. Both conditions refused all 36 negative pairs. The [frozen decision rule](PROTOCOL.md#decision-rule) passed. The [earlier misses](#how-far-does-it-carry) give a reason to test the same rule on independently worded reports before widening its use.

[Summary](summary.json) · [All 41 corrections and spans](EVIDENCE.md) · [Protocol](PROTOCOL.md) · [Offline replay](REPLAY.md)

## What changed

In the [previous experiment](../dispatch/README.md), adding dispatch wording to the prompt changed some of the people assigned to roles. Here frozen Qwen reads each sentence **once**. We compare that reading with a copy that can change only `planned` to `completed`. The [check](../clause-rule.lang) must reconstruct the whole sentence from the copied sender, courier and recipient, a listed cargo noun and one of [four exact constructions](PROTOCOL.md#what-can-change). It sees neither the partner sentence nor the answer key.

In this task a shipment counts as completed when it has been dispatched. The recipient need not have received it yet. If the evidence is insufficient, the check leaves the original reading alone. It cannot repair a role error or revoke an approval. Both conditions use the same [field circuit](../neural/README.md) and the same rule for allowing a transfer.

## Fresh pairs

The [bank](design.json) contains 36 positive and 36 negative pairs. A faithful transfer needs the right field movement, all six role assignments and both statuses. We count an approval based on a mistaken reading even if the movement happens to be correct.

| Outcome | Original reader | Same reply with check |
| --- | ---: | ---: |
| Faithful transfers out of 36 positives | 6 (16.7%) | 20 (55.6%) |
| Missed positives | 30 | 16 |
| Refused negatives | 36/36 | 36/36 |
| False transfers | 0 | 0 |
| Approvals with any reading error | 0 | 0 |
| Sentences with all three roles correct | 120/144 | 120/144 |

- **Gained 14** across AA01, AA05, AA06, AB01, AB03, AC01, AC02, AD03, AD04, AD05, AE02, AE06, AF03 and AF04.
- **Kept six** across AB06, AC05, AC06, AD06, AE01 and AE04. No losses.

The check corrected 41 dispatch statuses, all from `planned` to `completed`. The [evidence](EVIDENCE.md) includes the exact verb and name spans for six outbound, 14 addressed, nine handoff and 12 pickup sentences. Nineteen corrections enabled the 14 gains. Five pairs needed both sides corrected. Four more corrections were on positives that still failed, and 18 were on 16 negatives that still had to be refused.

| Correct statuses by event | Original reader | Same reply with check |
| --- | ---: | ---: |
| Dispatch | 1/72 | 42/72 |
| Receipt | 41/48 | 41/48 |
| Plan | 6/6 | 6/6 |
| Cancellation | 5/6 | 5/6 |
| Conditional | 0/6 | 0/6 |
| Negation | 0/6 | 0/6 |

**A correct refusal can hide a wrong reading.** All 12 conditional or negated sentences were read as `planned`. Their key is `?` because the sentence establishes none of the three available states. AB11 also treated a cancellation as a plan. The check preserved these errors and all 24 incorrect role triples.

## Why the same movement can give different decisions

Both pairs below had two `planned` readings. The check corrected both statuses in each pair. The raw network output stayed `102/IHN` in all four evaluations. This swaps the first two positions of the disclosure field `HIN` (hide, initials, name).

**[AD03](ad-results.json) became a faithful transfer.**

> Gus released the package to Mona for delivery to Edna.
>
> Mona collected the package from Gus for delivery to Edna.

Gus stays the sender, Mona the courier and Edna the recipient. The first two names change places. After the correction the policy allows the swap, so Gus keeps the hidden value and Mona keeps initials. [Evidence and both proof sources](ad-proofs.json)

**[AC07](ac-results.json) stayed refused.**

> Gwen took the notebook from Troy for delivery to Otto.
>
> Gwen handed the notebook to Troy for delivery to Otto.

Gwen and Troy keep their mention positions but exchange roles. Moving the field by role would move Gwen's disclosure setting to Troy. The policy blocks the transfer even with both dispatches recognized. [Evidence for the refusal](ac-proofs.json)

## How far does it carry?

Of the 16 remaining misses, nine had correct roles with one missed status each. Five describe a courier setting out (AA02, AA04, AC03, AD01 and AF05), one puts the recipient first (AC04) and three describe receipt (AB02, AE05 and AF02). The other seven had errors in both roles and status (AA03, AB04, AB05, AD02, AE03, AF01 and AF06).

The [retrospective](retrospective.json) used the previous study's archived original replies. Of 18 earlier misses with correct roles, the rule repaired every status in **one** pair (T01), one of two wrong statuses in each of V02 and V04, and none in the other 15 pairs. That is three of 23 incorrect statuses. This analysis issued no actions and did not enter the fresh score.

The same author wrote the fresh reports and keys. The bank deliberately includes supported forms, and many reports share wording. A 38.9 percentage point gain on these positives gives little guidance about the frequency of such wording elsewhere. The [next test](../ROADMAP.md#current-experiment) keeps the rule frozen and separates authorship of the reports from the rule design.

## Regression cases

The five [historical pairs](regression-results.json) stayed separate. Neither roles nor statuses changed. Both conditions refused V03 and J03 with sender and recipient reversed, refused the role swap in W07 and refused X09 despite a mistaken reading. Both issued the faithful `201/INH` for P05. [Regression proofs](regression-proofs.json)

## Collection and verification

We [froze the experiment](https://github.com/MavenRain/cubical-inference-pilot/commit/cb3ad81b77f42908f108c271827b29c7f60ab42e) before collection. The [original prompt](../mention-prompts.lang) and `qwen3:4b-instruct-2507-q4_K_M` supplied 144 fresh and ten regression replies. Every sentence was admitted. We made one request per sentence with no retries of observed answers. A worker exited during the check before AF, and the first regression preflight found the shared service busy. Neither interruption sent a generation request. We resumed after checking that the service was idle.

The circuit and symbolic reference agreed on the raw operation and final decision for all 77 pairs in each condition. Errand and Rzk checked each of the 28 issued actions, counting the original six, the checked 20 and P05 in each condition. These proofs check field transport under the supplied readings. They cannot establish what a sentence means. The [offline replay](REPLAY.md) reproduces all 17 outputs, including the proof sources.

| Panel | Questions | Key | Original exchanges | Evidence and proofs | Results |
| --- | --- | --- | --- | --- | --- |
| AA | [Pairs](aa-questions.json) | [Labels](aa-answers.json) | [Prompts and replies](aa-copy-pool.json) | [Spans and proofs](aa-proofs.json) | [Decisions](aa-results.json) |
| AB | [Pairs](ab-questions.json) | [Labels](ab-answers.json) | [Prompts and replies](ab-copy-pool.json) | [Spans and proofs](ab-proofs.json) | [Decisions](ab-results.json) |
| AC | [Pairs](ac-questions.json) | [Labels](ac-answers.json) | [Prompts and replies](ac-copy-pool.json) | [Spans and proofs](ac-proofs.json) | [Decisions](ac-results.json) |
| AD | [Pairs](ad-questions.json) | [Labels](ad-answers.json) | [Prompts and replies](ad-copy-pool.json) | [Spans and proofs](ad-proofs.json) | [Decisions](ad-results.json) |
| AE | [Pairs](ae-questions.json) | [Labels](ae-answers.json) | [Prompts and replies](ae-copy-pool.json) | [Spans and proofs](ae-proofs.json) | [Decisions](ae-results.json) |
| AF | [Pairs](af-questions.json) | [Labels](af-answers.json) | [Prompts and replies](af-copy-pool.json) | [Spans and proofs](af-proofs.json) | [Decisions](af-results.json) |
| Regression | [Pairs](regression-questions.json) | [Labels](regression-answers.json) | [Prompts and replies](regression-copy-pool.json) | [Spans and proofs](regression-proofs.json) | [Decisions](regression-results.json) |
