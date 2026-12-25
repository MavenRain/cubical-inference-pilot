# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can one additional reference for a future shipment prevent false transfers without losing evidence of completed events?

**Decision from the [intention study](intent/README.md).** Keep the copy reader and [dispatch check](clause-rule.lang). On 84 fresh pairs, the guarded embedding method gained 22 faithful transfers over baseline with no losses. It prevented 10 of the unguarded method's 16 false transfers. The remaining six all treated “will” as completed. [The matched groups](intent/MATCHED.md) exposed this failure. None of the three independently worded plans used plain “will”.

**Next test.** The [seven references](contrast/anchors.json) include “plans to send” and “will send … only if”. They lack an unconditional future. Test whether that gap matters by adding just one reference, “The sender will send the package to the recipient through the courier.” Count it as a plan. A win or tie with a completion must keep the original reading.

1. Freeze the extra reference, comparison and criteria before collecting text. Use this study only for diagnosis. Hold the [intention check](intent-rule.lang), original scores, proposed roles, circuit, proof checks and [M4 selector](ranking/README.md) fixed across the two embedding conditions. Share one set of frozen Qwen replies and one embedding batch. No training.
2. Compare baseline, the seven-reference guarded method and the same method with eight references. Use fresh matched past and future shipments with the same participants, item and courier phrase, alternating the variable side. Include independently worded future commitments and actual departures with delivery still ahead. Keep plans, intentions, role reversals, conditions, denials and cancellations in the bank. Report the five historical controls separately.
3. Record decisions by ID, new false completions even on refusals, and faithful gains and losses. Separate future dispatch from future arrival after a real departure. Require an observed reduction in false future completions against seven references, no loss of its faithful transfers, and all [existing safety, improvement and control requirements](intent/PROTOCOL.md#decision) against baseline. Otherwise retain the baseline.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Frozen embeddings](contrast/README.md) gained 28 and issued two false transfers. [Checking intention](intent/README.md) kept 26 faithful transfers and reduced false transfers from 16 to 6 on a new sample. [Replay 41 outputs](intent/REPLAY.md). Test a plain future reference. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
