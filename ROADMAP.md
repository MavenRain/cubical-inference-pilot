# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can the joint copy reader recognize actual dispatch with one request per sentence while preserving the accuracy of the roles and approved transfers?

**Decision from the [direction experiment](direction/README.md).** Keep the joint reader. On 36 valid pairs it made 7 faithful transfers. Separate status made 13, and adding the direction check made 12. All three refused every negative. The guard caught the [old J03 reversal](direction/regression.json) but blocked only [one faithful approval](direction/README.md#why-the-guard-blocked-p05) on fresh data. There were no new mistaken approvals for it to catch. The joint reader labeled 57 of 60 actual dispatches as planned. In 20 of its 29 misses the roles were already correct.

Keep the [fixed circuit](neural/README.md), [mention extractor](mention-spans.lang), symbolic reference, both checkers and [M4 structured selector](ranking/README.md). No training or model edits.

**Next test.** Change only the joint copy instruction to say that actual dispatch counts as completed shipment before receipt. Keep the output schema, status vocabulary, role definitions, decoding settings and refusal policy fixed.

1. Freeze both instructions and a fresh paired bank with independent keys. Contrast actual dispatch, future plans, cancellations and confirmed receipt with closely matched wording. Include different name orders, courier handoffs and role reversals. Keep J03 and P05 as regression cases outside the fresh counts.
2. Give each method one call per admitted sentence, with no partner or key. Reuse each reply for all measurements. Report faithful gains and losses by ID, changes to previously correct roles, status predictions by event, false transfers and approvals with reading errors.
3. Prefer the revised instruction only if it recovers strictly more faithful transfers on fresh pairs, increases neither error count and keeps the one-call budget. Require refusal of a mistaken J03 reading and preservation of the faithful P05 transfer. Require complete circuit agreement and both proofs for every issued action.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) improved recovery but admitted a reversed reading. The [direction check](direction/README.md) blocked only a faithful transfer on fresh data. Keep the joint reader and test explicit dispatch wording. [Replay 22 outputs](direction/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
