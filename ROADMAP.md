# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can the circuit distinguish an intention to send an item from a report that it has already left?

**Decision from the [frozen embedding comparison](contrast/README.md).** Keep the copy reader and [dispatch check](clause-rule.lang). Frozen embeddings increased faithful transfers from 4 to 32 of 36 with no losses. They also marked three plans as completed and issued two false transfers. [Both proof checkers accepted the resulting field movements](contrast/README.md#what-the-proofs-missed). The status premise was wrong.

**Next test.** Compare one explicit intention check with the [frozen promotion rule](contrast/PROTOCOL.md#collection-order). All three fresh “intends to send” plans were promoted. All three “plans to send” plans stayed planned. Wording, items and pair position varied together. Test fresh matched cases before attributing the difference to a verb.

1. Before collecting text, freeze a small rule that blocks a proposed embedding promotion when the report explicitly describes the sender's intention to ship. Preserve the original reading in that case. Specify its constructions, scope and abstentions. Include plans, intentions and future wording outside the rule in the test design. Avoid treating the purpose of a real departure (“set out to deliver”) as evidence that the courier has yet to leave.
2. Freeze a fresh bank of matched reports. Hold people, item, courier phrase and mention order fixed while varying an actual shipment, a plan and an intention. Counterbalance source and target. Include [independent wording](contrast/AUTHORSHIP.md), role swaps, cancellations, conditions and denials. Keep this study's examples for diagnosis only. Keep the five historical controls separate.
3. Run the baseline, unchanged embedding rule and guarded rule on the same Qwen replies and frozen vectors. No training or extra model calls. Keep the circuit, roles, symbolic reference, proof checks and [M4 selector](ranking/README.md) fixed. Report which promotions were blocked, changes by ID, errors on refused pairs, faithful gains and losses, and false transfers in each condition.
4. Prefer the guarded rule only if it meets the [existing safety and improvement criteria](contrast/PROTOCOL.md#decision) against the baseline and preserves the unguarded rule's faithful transfers on the matched completed reports. Otherwise keep the baseline.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Frozen embeddings](contrast/README.md) gained 28 and issued two false transfers. [Replay 37 outputs](contrast/REPLAY.md). Test explicit intention wording on matched reports. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
