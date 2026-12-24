# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M3 is active.** Can the frozen M2 pipeline construct the right paths in unseen domains when only the frame declaration, sentences and evidence change?

[M2 produced a mixed result](synthesis/README.md). On 18 fresh synthetic pairs, requiring agreement between paired and single-sentence readings gave 11 exact decisions, six of nine expected transfers and no false transfers. It withheld seven pairs, including five of six deliveries. Reading sentences separately without agreement gave two false transfers on [one reversed delivery](synthesis/results/false-grant-D25.json). Both proof checkers accepted them. Keep agreement as the primary method and count every withheld input.

**Next test.** Freeze the [two prompts and agreement rule](synthesis/FOLLOWUP.md), model settings, validation, scoring and proof code from M2. Prepare ownership and scheduling as new declarations and data. Freeze both sets of questions and separate reference labels before running either domain. Start with ownership.

1. For the same source, contrast a paraphrase, a reversal of roles, a status change and a change of identity evidence. Include both valid transfers and expected refusals. Keep reference readings, maps and answers out of the prompts.
2. Replay the supplied control and score the frozen methods per domain. Record exact readings, decisions, coverage, incorrect and missing transfers, and checker failures. List every domain-specific change, including any part that cannot be expressed by a declaration alone.
3. Look for useful transfers and explicit negative decisions in each domain. A false transfer, a domain with only abstentions or a required code change limits the generalization claim. Preserve the first results before considering any adaptations.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | Freeze the pipeline before testing unseen domains such as ownership and scheduling. Report per-domain results and every task-specific change required. Keep answer labels out of the input. |
| M4 | **Path-native retrieval** | Use path structure in candidate selection or ranking. Compare with frozen vectors and ordinary structured retrieval on the same inputs. Disable the path contribution in a matched run. Measure recall, false transfers, abstentions and cost. Report a null result if the path adds no benefit. |
| M5 | **Neural integration** | Test whether activation steering or a compiled circuit can reproduce a bounded part of the external computation without training. Compare against the exact circuit on held-out cases and retain independent checking. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) explains why this distinction matters. The field policy alone made the same decisions as the proof-checked runs. M4 asks what path structure itself can add to retrieval.
