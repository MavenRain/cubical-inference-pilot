# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for selected loans and deliveries using hand-written frames. [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M1 is active.** Can we add hiring as a third frame by writing a declaration and fixtures alone?

1. Describe the roles, event status, field owners and allowed transformations for loans and deliveries. Use the separate [loan and delivery comparisons](alignment.lang) as a reference. Use supplied bindings to isolate the interpreter from extraction. Start with the [existing alignment cases](GUIDE.md#automatic-alignment) and [dependent fields](GUIDE.md#dependent-semantic-fields).
2. Run both frames through one interpreter. Check role order, field transport and refusals against the existing examples. Keep the case where a parcel's tracking number transfers but a different delivery's receipt must stay behind.
3. Freeze the interpreter. Add a hiring declaration with employer, employee and a hiring record ID indexed by the event. Compare “Alice hired Bob” with “Bob was hired by Alice.” Given the same event evidence, carry the field across the wording change. Refuse the same-event transfer for “Bob hired Alice” and “Alice considered hiring Bob.”

Record the declarations, commands, expected and actual outcomes, checked witnesses and any required code changes. If hiring needs a new interpreter branch or a hand-written proof for that frame, record the limitation and keep M1 open. Hiring will be a development example, so reserve other domains for the generalization test.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | Reproduce the existing cases and add a third frame through data alone, with checked transfers and explicit refusals. |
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
