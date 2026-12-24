# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 is active.** Can a fixed neural circuit alongside frozen Qwen reproduce one exact operation, the change of coordinates between two three-person deliveries, without training?

**Decision from M4.** [Path-native retrieval](ranking/README.md) gave the same first choices and decisions as ordinary structured matching in all four comparisons. With supplied roles, both recovered 100 of 100 fields on the primary registry, up from 80 for cosine. With frozen Qwen roles, both transferred 95. Checking local paths before selection added work without improving recall here. Keep the structured selector and independent proof checks. The experiment used a familiar synthetic bank. The advantage of path ranking on other tasks remains open.

**Next test.** Compile the [delivery change of coordinates](alignment.lang) and its action on a three-slot payload into a small network with fixed weights. Feed it two proposed role assignments in mention order. Keep the exact circuit as a separate reference. A correct permutation can still carry a field under an incorrect reading.

1. Freeze the input encoding, weights, rejection rule and scoring criteria before evaluating fresh pairs. Give the network no expected permutation, field result or label. Keep Qwen frozen.
2. Test all 36 pairs of valid orders, missing or repeated assignments, and held-out sentences with renamed or swapped participants. Run the same readings through the network and the exact circuit. Include a control that keeps the original order.
3. Measure exact agreement on the permutation, transported payload and refusals. Score reading errors and end-to-end false transfers separately against independent labels. Require exact agreement on the bounded operation before substituting it in the pilot. Retain the proof checkers and report any counterexample.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | **Active.** Test whether a compiled circuit can reproduce a bounded part of the external computation without training. Compare against the exact circuit on held-out cases and retain independent checking. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
