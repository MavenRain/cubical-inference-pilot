# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Current experiment

**M5 remains active.** Does the frozen dispatch check recover faithful transfers on reports written independently of its grammar?

**Decision from the [dispatch evidence experiment](clauses/README.md).** Prefer the check on the controlled shipment task. With one original reply per sentence, it raised faithful transfers from 6 to 20 of 36, lost none and changed no roles. Neither condition made a false transfer or approved a mistaken reading. The fresh bank deliberately included supported wording. The check fully repaired only one of [18 earlier misses](clauses/README.md#how-far-does-it-carry), and all 12 fresh conditional or negated sentences were still read as plans.

**Next test.** Keep the [check](clause-rule.lang), [copy prompt](mention-prompts.lang), [mention extractor](mention-spans.lang), [fixed circuit](neural/README.md), symbolic reference, both checkers and [M4 selector](ranking/README.md) unchanged. No training, model edits or new grammar rules.

1. Give a separate writer only the event facts and roles, with no access to the rule, templates or prior sentences. Include dispatches, courier departures, receipts, plans, cancellations, conditionals, denials and role swaps. Validate each pair against its facts independently of the reader. Freeze the authorship procedure, exclusions, fresh bank and keys before evaluation. Never select or rewrite cases by grammar coverage or model behavior.
2. Compare the original reader and the same replies with the check. Use one original request per admitted sentence. Include skipped sides in the totals. Report grammar coverage against the key roles separately from how often the check fires. Report faithful gains and losses by ID, both error counts and status errors even on refusals. Keep V03, W07, X09, J03 and P05 separate.
3. Extend the recommendation only if the check adds faithful transfers, preserves every prior success and role assignment, and increases neither false transfers nor approvals with reading errors. Require the [same regression outcomes and proof gates](clauses/PROTOCOL.md#decision-rule), including full circuit agreement. Otherwise keep the recommendation limited to controlled reports.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Completed with supplied bindings](frames/README.md). Reproduced existing cases and added hiring through data alone, with checked transfers and explicit refusals. |
| M2 | **Automatic path synthesis** | [Measured on 57 synthetic pairs](synthesis/README.md). Frozen Qwen proposed readings and the external circuit built witnesses. Agreement prevented the observed false transfers at a cost in coverage. [Replay all scores](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Measured in ownership and scheduling](domains/README.md). The frozen pipeline made useful transfers and explicit negative decisions in both. Agreement was exact on 23 of 48 pairs and withheld the rest. [Replay both domains](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Measured at one slot per field](ranking/README.md). Structured and path ranking recovered the same values and chose the same cards in all four conditions. The path preference added no gain here. [Replay all 16 runs](ranking/REPLAY.md). |
| M5 | **Neural integration** | [Fixed circuit verified](neural/README.md). [Copying beat numbering](mentions/README.md). [Separate status](status/README.md) admitted a reversal. The [direction check](direction/README.md) blocked a faithful transfer. [Explicit dispatch wording](dispatch/README.md) made two false transfers. [Checking dispatch with roles fixed](clauses/README.md) gained 14 faithful transfers without losses on controlled reports. Test independent wording. [Replay 17 outputs](clauses/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone. When an experiment finishes, link its reproducible results from the relevant row and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Deferred application work

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.

The [frozen benchmark](benchmark/README.md#results) found that the field policy alone made the same decisions as proof-checked runs. [M4](ranking/README.md) tested an earlier use of paths and also found no improvement over its structured baseline. Keep measuring what each component contributes.
