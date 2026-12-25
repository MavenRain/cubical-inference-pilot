# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Can a frozen embedding model recover shipment status across different phrasings without moving a name or authorizing an incorrect transfer?

**Decision from the [independent writing study](reports/README.md).** Keep the dispatch check for this task. It gained one faithful transfer (6 to 7 of 36), preserved all six previous successes and every role assignment, and introduced no false transfers or approvals with reading errors. It matched only [four of 80 dispatches and departures](reports/coverage.json) even with the assigned roles. Of 29 misses, 25 had every role right. The gain from one synthetic writer is small compared with the [14 on controlled reports](clauses/README.md).

**Next test.** Compare the current reader plus [dispatch check](clause-rule.lang) with the same readings plus one frozen embedding comparison for reports still marked `planned`. Keep the copy prompt, mention extractor, original roles, [fixed circuit](neural/README.md), symbolic reference, both checkers and [M4 selector](ranking/README.md) unchanged. No training or additional Qwen calls.

1. Before collecting fresh text, freeze the embedding model and settings, role substitution and a small set of contrast sentences describing actual dispatch, departure, receipt, plans, cancellations, conditions and denials. Replace the three proposed names with their roles for this comparison only. Allow a change to `completed` only if a completed event strictly wins by cosine similarity. Abstain on missing roles or ties. Never read a partner or an answer key to make this decision.
2. Freeze a fresh, independently written bank and keys using the [same separation of writing and evaluation](reports/AUTHORSHIP.md). Include role swaps, plans, cancellations, conditions and denials. Use the same Qwen observations in both conditions. Archive vectors and scores for offline replay. Report changes by ID, calls, skips, per-event status errors including refusals, faithful gains and losses, false transfers and approvals with reading errors.
3. Prefer the addition only for a strict faithful gain with no losses, no role changes, no increase in either transfer error count and no new false completion of a plan, cancellation, condition or denial. Require the [same control outcomes, circuit agreement and proofs](reports/PROTOCOL.md#decision). Keep the five controls separate. Otherwise retain the current check.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. [Independent wording](reports/README.md) gained one. [Replay 31 outputs](reports/REPLAY.md). Test frozen embedding evidence for status. |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
