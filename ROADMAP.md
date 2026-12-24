# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can frozen Qwen assign roles directly to mentions and recover more valid transfers without increasing false transfers?

**Decision from the first M5 test.** The [fixed neural circuit](neural/README.md) matched the symbolic change of coordinates and disclosure action on all 110,592 bounded inputs and all 36 held-out pairs. It can serve as a checked alternative for this operation. Keep the symbolic reference, both proof checkers and the structured selector from [M4](ranking/README.md). No Qwen weights changed.

The [held-out study](neural/summary.json) recovered 13 of 18 transfers and refused all 18 negatives. Qwen made errors on 14 of 72 sentences, including ten readings that failed name grounding. All five misses involved reading errors. In a separate [fixed-reply control](neural/control-results.json), two false transfers passed both checkers. Agreement on the computation still leaves the quality of the proposed reading open.

**Next test.** Compare name copying with assigning roles to numbered mentions on a new, balanced delivery set.

1. Freeze a text-only mention extractor, both prompts, the scoring rule and independent keys before collection. Show both readers the same candidate mentions in order. Let one return names by role and the other return a role for each mention. Allow unknowns and score extraction failures.
2. Keep Qwen, the network, refusal policy and proof checks fixed. Include all six changes of order, participant swaps, changed names and incomplete events. Do not repair a bad assignment into a permutation.
3. Compare grounding failures, role and status errors, misses and false transfers. Prefer the new reader only if it increases correct transfers without increasing false transfers, with exact circuit agreement and both proofs on every issued transfer.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). It matched the symbolic arm on all 110,592 bounded inputs and all 36 new pairs. The next test targets the frozen reader. [Replay the comparison](neural/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
