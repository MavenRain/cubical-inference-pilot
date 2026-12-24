# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied role bindings. [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M2 is active.** Can frozen Qwen propose the bindings and correspondences needed to construct the right paths from raw sentences and declared evidence?

[M1 passed](frames/README.md). The frozen interpreter matched all 168 comparisons on the existing loan and delivery records. Hiring needed two new JSON inputs and no code changes. All eight hiring cases matched the expected decisions. The experiment supplied every binding. We still need to measure how often the model gets them right.

**Next test.** Replay the three hiring contrasts from “Alice hired Bob.” Give frozen Qwen the sentence pairs, the frame vocabulary, event IDs and the source record ID. Keep the reference bindings, statuses, mention order, correspondences, expected decisions and proof text out of its input. Hold the supplied event ID constant across these three cases.

1. Ask for roles, mentions, event status and a proposed correspondence for each pair. Save the model identifier, prompt and unedited responses so the same proposals can be replayed offline.
2. Validate the proposals and use the exact interpreter to construct and check any witnesses. Expect a transfer for “Bob was hired by Alice”, a role conflict for “Bob hired Alice” and a field refusal for “Alice considered hiring Bob”.
3. Compare against independently prepared labels. Report wrong bindings, incorrect or missing transfers, abstentions and checker failures separately. Include the supplied-binding result as a control. Treat these known cases as a smoke test. Evaluate on fresh wording in the development frames before deciding M2, and keep the M3 domains unseen.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | From raw text and declared evidence, have frozen Qwen propose bindings and correspondences. Construct witnesses with the exact circuit. Score semantic errors, abstentions and checker failures separately against independent labels. |
| M3 | **Cross-domain generalization** | Freeze the pipeline before testing unseen domains such as ownership and scheduling. Report per-domain results and every task-specific change required. Keep answer labels out of the input. |
| M4 | **Path-native retrieval** | Use path structure in candidate selection or ranking. Compare with frozen vectors and ordinary structured retrieval on the same inputs. Disable the path contribution in a matched run. Measure recall, false transfers, abstentions and cost. Report a null result if the path adds no benefit. |
| M5 | **Neural integration** | Test whether activation steering or a compiled circuit can reproduce a bounded part of the external computation without training. Compare against the exact circuit on held-out cases and retain independent checking. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) explains why this distinction matters. The field policy alone made the same decisions as the proof-checked runs. M4 asks what path structure itself can add to retrieval.
