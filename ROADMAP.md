# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can a check on shipment direction catch mistaken roles that still yield a correct field movement?

**Decision from the [event-status experiment](status/README.md).** Keep the joint reader. With the same copied roles, a separate status request raised faithful transfers from 6 to 10 of 36 and doubled calls from 140 to 280. Neither arm made a false transfer. The extra call also let through [J03](status/README.md#how-j03-passed-both-checkers), where both readings reversed the sender and recipient. That failed the precommitted limit on approvals with reading errors. Both checkers accepted all 17 actions under the proposed readings. Only 19 of the 36 positives had all six roles correct.

Keep the [fixed circuit](neural/README.md), the [copy reader](mentions/README.md), symbolic reference, both checkers and the [M4 structured selector](ranking/README.md). No training or model edits.

**Next test.** Compare the joint baseline, separate status alone and the same separate predictions with a sentence-level direction check.

1. Freeze a small rule that vetoes a proposed sender or recipient contradicted by explicit shipment cues such as “from” and “for”. Do not rewrite the roles. Freeze how ambiguous and missing cues are treated. Use J03 as a regression case outside the measurements.
2. Freeze fresh paired examples and independent keys. Include reversals in one or both sentences, valid dispatches and receipts, plans, cancellations and phrases where the same words describe a place or time. Reuse each model reply across conditions. Keep the direction check blind to the partner and key.
3. Report which mistaken and faithful approvals the check blocks, including cases with no usable cue. Prefer the guarded method only if it blocks a mistaken approval on fresh data, makes more faithful transfers than the joint baseline and increases neither false transfers nor approvals with reading errors over that baseline. Require exact circuit agreement, both proofs for every issued action and no calls beyond the separate arm.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbered mentions](mentions/README.md). [Separate status](status/README.md) gained four faithful transfers but also approved a mistaken reading. Keep the joint reader and test direction checks. [Replay 14 outputs](status/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
