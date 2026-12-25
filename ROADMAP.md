# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can checking the proposed sender's verb block future shipments while preserving transfers for couriers already en route?

**Decision from the [future reference study](future/README.md).** Keep the copy reader and [dispatch check](clause-rule.lang). Adding one future reference reduced false transfers from 11 to 4 on 96 fresh pairs and kept all 23 faithful transfers. The baseline made three faithful transfers and no false ones. The remaining errors involved three instances of “is going to send” and one “will dispatch”. One false dispatch had both a higher winning score and a larger margin than a faithful one. [Compare the scores](future/README.md#where-similarity-failed).

**Next test.** Extend the [intention check](intent-rule.lang) on Eight with one rule. Cancel a proposed promotion when the report starts with the proposed sender followed by “will”, “is going to” or “is to” and then “send”, “ship” or “dispatch”. Keep the original reading and roles in that case. Future arrival after a real departure should leave the departure intact.

1. Freeze the rule and criteria before writing. Compare baseline, Eight and Eight with this check using one set of Qwen replies and the same eight reference scores. Hold the fixed circuit, both proof checks and the [M4 selector](ranking/README.md) constant. No training.
2. Use fresh matched reports and independently worded reports. Contrast a sender promising dispatch with a courier who has left and will deliver later. Include commitments outside the rule, role reversals, plans, cancellations, conditions and denials. Keep this study for diagnosis only and report the five controls separately.
3. Count false completions on refusals as well as approvals. Report gains and losses by ID and separate the two kinds of future event. Require fewer false future completions than Eight, no loss of its faithful transfers, and all [baseline safety, improvement and control criteria](future/PROTOCOL.md#decision). Otherwise retain the baseline.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Frozen embeddings](contrast/README.md) gained 28 and issued two false transfers. [Checking intention](intent/README.md) kept 26 faithful transfers and reduced false transfers from 16 to 6 on a new sample. [One future reference](future/README.md) kept 23 faithful transfers and reduced false transfers from 11 to 4 on another sample. [Replay 48 outputs](future/REPLAY.md). Test the proposed sender’s verb. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
