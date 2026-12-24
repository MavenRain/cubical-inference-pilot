# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M4 is active.** Can using a path before candidate selection recover more valid fields than frozen vectors or ordinary structured lookup with the same evidence?

[M3 transferred to both new domains](domains/README.md) without changing the inference pipeline. Agreement made 15 exact decisions on 24 ownership pairs and eight on 24 scheduling pairs. It withheld 25 pairs and transferred 25 of 44 expected values without a false transfer. Isolated readings recovered 11 more values in this study, but [failed on a reversed delivery in M2](synthesis/results/false-grant-D25.json). Keep reading errors separate from retrieval errors.

**Next test.** Give each requested field one candidate slot on the existing [branching delivery cases](branches/README.md). Start with supplied roles to isolate ranking. Freeze the catalog, queries, vector cache, registry, tie order and scoring key before the comparison. Keep the scoring key out of retrieval.

1. Rank by frozen cosine similarity, then compare with a structured ranker using the same roles, keys, state, intervals and registry graph. Include all routes and conflicts in the structured comparison.
2. Add one path contribution before the cutoff. Prefer candidates whose composed transports for the requested field agree across the required routes. Remove just that contribution in the matched run. Keep the same candidate budget, tie break and final field checks. Count the work to build paths even for candidates that lose.
3. Report candidate recall, correct and false transfers, abstentions and cost. Name the requests where the chosen source changes. Repeat with replayed model readings. If the path yields the same ranking or no measurable benefit over structured retrieval, report the null result.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | Use path structure in candidate selection or ranking. Compare with frozen vectors and ordinary structured retrieval on the same inputs. Disable the path contribution in a matched run. Measure recall, false transfers, abstentions and cost. Report a null result if the path adds no benefit. |
| M5 | **Neural integration** | Test whether activation steering or a compiled circuit can reproduce a bounded part of the external computation without training. Compare against the exact circuit on held-out cases and retain independent checking. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) explains why this distinction matters. The field policy alone made the same decisions as the proof-checked runs. M4 asks what path structure itself can add to retrieval.
