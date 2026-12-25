# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can a fixed, sentence-local check recover actual dispatches from the original joint reader's planned readings while leaving every role binding unchanged?

**Decision from the [single-request dispatch experiment](dispatch/README.md).** Keep the original joint reader. Explicit dispatch wording raised faithful transfers from 4 to 20 of 36, but introduced two false transfers and three approvals with reading errors. It also approved [J03](dispatch/README.md#regression-cases) with reversed roles. All 16 gains came from 18 original misses where only status was wrong. The revision lost nine previously correct role triples and gained one. We do not know how many of those 18 misses have enough explicit evidence to recognize dispatch safely.

Keep the [fixed circuit](neural/README.md), [original copy prompt](mention-prompts.lang), [mention extractor](mention-spans.lang), symbolic reference, both checkers and [M4 structured selector](ranking/README.md). No training or model edits.

**Next test.** Use the same original reply in both conditions. Add one deterministic check that can change only `planned` to `completed`. Require an affirmative past-tense dispatch clause with explicit evidence for the copied sender, courier and recipient. Record the supporting spans. Abstain on ambiguous, negated, future, conditional or cancelled shipments. The check sees one sentence and its reading, without the partner or key.

1. Freeze the permitted constructions, exclusions, proof obligations and a fresh paired bank before collection. Include direct dispatches, courier handoffs, matched future and cancellation wording, negation, receipts and role reversals. Keep V03, W07, X09, J03 and P05 as separate regressions.
2. Use one original request per admitted sentence. Compare the unchanged reader with the same replies plus the check. Report every status change and supporting span, faithful gains and losses by ID, both error counts and any role change.
3. Prefer the check only if it preserves every role and previous faithful transfer, adds faithful transfers on fresh positives, and increases neither false transfers nor approvals with reading errors. Require refusal of W07 and X09, refusal of mistaken V03 and J03 readings, and a faithful P05. Require full circuit agreement and both proofs for every issued action.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) improved recovery but made two false transfers. Keep the original reader and test dispatch evidence with roles fixed. [Replay 16 outputs](dispatch/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
