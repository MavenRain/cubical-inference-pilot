# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can a frozen reader point to evidence that the proposed actor has already acted before we promote a report from planned to completed?

**Decision from the [sender study](sender/README.md).** Keep the copy reader and [dispatch check](clause-rule.lang). On 96 fresh pairs, checking the proposed sender’s verb cut false transfers from 18 to 5 and kept all 23 faithful transfers. The baseline made two faithful transfers and no false ones. Five commitments outside the rule still passed, and two role swaps caused false completions on refused pairs. [The basket example](sender/README.md#one-basket-two-identical-proofs) shows why checking a transfer cannot establish that the event took place.

**Next test.** Require positive evidence for promotions. Give frozen Qwen the original sentence and fixed proposed roles for each distinct report [Guarded](sender/PROTOCOL.md#one-change) would promote. Ask for one event, its actor and an exact quote asserting completed dispatch, departure or receipt. Otherwise abstain. Check the quote against the source, bind the actor to the event’s required role, and keep the original planned reading on failure. Never change roles or add promotions.

1. Freeze the prompt, evidence type, checks and criteria before writing. Compare baseline, Guarded and Guarded with the evidence requirement on the same initial readings and eight scores. Keep both proof checks, the circuit and M4 selector fixed. No training.
2. Use fresh matched and independently worded pairs. Separate actual dispatch from arranging, promising or scheduling it. Include unfamiliar expressions, genuine departures with delivery pending, swapped roles, conditions, cancellations and denials. Reserve the current reports for diagnosis.
3. Count additional calls and abstentions, audit quotes against independent labels, and report gains, losses and false completions even on refusals. Require fewer false future completions than Guarded, preserve every faithful Guarded transfer and meet the [baseline and five control criteria](sender/PROTOCOL.md#decision). Otherwise keep the baseline.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Frozen embeddings](contrast/README.md) gained 28 and issued two false transfers. [Checking intention](intent/README.md) kept 26 faithful transfers and reduced false transfers from 16 to 6 on a new sample. [One future reference](future/README.md) kept 23 faithful transfers and reduced false transfers from 11 to 4 on another sample. [Checking the sender](sender/README.md) kept 23 faithful transfers and cut false transfers from 18 to 5 on 96 fresh pairs. [Replay 48 outputs](sender/REPLAY.md). Test explicit evidence of completion. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
