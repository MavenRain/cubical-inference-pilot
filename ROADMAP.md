# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can a separate event-status request recover more transfers from the same copied roles without approving incorrect readings?

**Decision from the [paired reader study](mentions/README.md).** Keep name copying. It recovered 6 of 24 valid transfers with no false transfers. Numbered mentions recovered 2 and made one false transfer. All three numbered approvals relied on mistaken readings, including the two matching actions. Both circuits agreed on all 96 decisions and both checkers accepted all nine issued actions. A proof remains conditional on the reading.

The [first M5 test](neural/README.md) established circuit agreement on 110,592 bounded inputs. Keep that fixed circuit, the symbolic reference, both checkers and the [M4 structured selector](ranking/README.md). No training or model edits.

**Next test.** Isolate event status. In ten of its 18 misses, the copy reader got every role right and at least one status wrong. It labeled 34 of 85 attempted completed events as planned.

1. Freeze a fresh balanced set, independent keys, both prompts and the decision rule. Distinguish a completed dispatch from confirmed receipt in the labels. Include explicit dispatch, receipt, future plans, cancellations and role swaps. State exactly which event the transfer requires.
2. Run the copy reader once. Keep its role bindings, unknown role assignments and extraction failures fixed. Compare its joint status with a separate, status-only call on the same sentence. Withhold the proposed roles, partner sentence and key from the status reader. Keep Qwen, the network, policy and proofs fixed.
3. Report status confusions, false approvals, misses, transfers with wrong readings and the cost in extra calls. Prefer the added request only for more exact transfers with faithful readings, no increase in false transfers or approvals with a reading error, exact circuit agreement and both proofs on every issued action.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbered mentions](mentions/README.md) on a new paired study. Keep copying and isolate event status next. [Replay all 18 outputs](mentions/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
