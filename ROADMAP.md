# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can asking for just the sender resolve duplicate role assignments without overriding correct readings?

**Decision from the [sender and courier comparison](rebind/README.md).** Keep Named as the research reference. Rebound asked for both roles again. It improved faithful transfers from 19 to 22 on matched pairs and prevented three false transfers. On independently worded pairs it fixed no reversals, introduced two and lost OA04. Across the fresh pairs, faithful transfers rose from 38 to 40 and false transfers fell from four to one. The [decision rule](rebind/PROTOCOL.md#decision) required gains in both samples.

**Remaining error.** On [four independent receipts](rebind/README.md#when-the-courier-owns-the-item) where the courier owned the item, the role reader returned the correct sender twice. The invalid replies preserved three misses and a false transfer on OC08. The [two new reversals](rebind/README.md#why-both-assignments-passed-completion-review) were on departures where the courier owned the item. Enforcing distinct names still leaves the question of who did what.

**Next test.** Compare Named with one sender choice before masking.

1. Freeze the prompt and rule before fresh writing. On each distinct grounded report, ask frozen Qwen to select the sender from the two non-recipient candidates in mention order or abstain. Require an exact full quotation. Derive the courier as the remaining candidate. Keep the original assignment on abstention, invalid output or a failed quotation. Hide the first assignment, partner, status, labels and scores. Keep the recipient and initial status fixed.
2. Use fresh matched and independently worded receipts and departures. Vary who owns the item, candidate order and whether the report explicitly names who sent it. Include genuine role exchanges, promises, denials and completed shipments after arrangements. Use old cases for diagnosis and the five controls only.
3. Share the initial readings and recompute affected masks, evidence, circuit decisions and proofs. Report gains and damage by ID, owner, event and candidate order, including calls and abstentions. Require fewer sender and courier reversals and more faithful transfers in each fresh sample. Preserve every faithful Named transfer and all control checks. Allow no new false transfers, approvals with reading errors or false completions. Otherwise keep Named.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Frozen embeddings](contrast/README.md) gained 28 and issued two false transfers. [Checking intention](intent/README.md) kept 26 faithful transfers and reduced false transfers from 16 to 6 on a new sample. [One future reference](future/README.md) kept 23 faithful transfers and reduced false transfers from 11 to 4 on another sample. [Checking the sender](sender/README.md) kept 23 faithful transfers and cut false transfers from 18 to 5 on 96 fresh pairs. [Replay 48 outputs](sender/REPLAY.md). [Requiring quotations](quote/README.md) cut false transfers from 24 to 6 and faithful transfers from 27 to 25 on a fresh sample. [Replay 51 outputs](quote/REPLAY.md). [Naming the actors](named/README.md) passed the decision rule with 29 faithful transfers and no false ones on 96 fresh pairs. [Replay 53 outputs](named/REPLAY.md). [Checking both roles](rebind/README.md) gained three faithful transfers on matched reports and lost one on independent wording. [Replay 53 outputs](rebind/REPLAY.md). Keep Named and test a single sender choice. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
