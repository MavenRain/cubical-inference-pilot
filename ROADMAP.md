# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

**Primary application.** Help maintainers triage GitHub issues by identifying which parts of a previous bug report they can reuse and which claims need fresh evidence.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Where we stand

**The bounded pilot works. The general embedding question is open.** All five [original experiments](https://github.com/MavenRain/cubical-inference-pilot/blob/cdda7cf36cf33ae29ec31cd8d4e7f5117d5aa98e/ROADMAP.md#milestones-in-order) have answers. The numbers below measure different tasks on synthetic data. They cannot be combined into a percentage of the goal.

A [saved delivery reading](GUIDE.md#reusing-the-field-action) can put a new row of disclosure settings in role order without another model call. [Tracking can follow a parcel while a receipt stays with its delivery](GUIDE.md#dependent-semantic-fields). This is useful even when the input is a paraphrase. We still supply the frame, identity evidence and rules for each field. The original [Dedekind line](presentation.rzk) displays an already chosen action at the boundary. In [OC08](rebind/README.md#one-spatula) the sentences exchanged sender and courier. Both checkers accepted the transfer under the mistaken reading.

Two lines of work have run their course for now. [Higher coherence](pentagons/README.md) and [provenance](collectors/README.md) clarified how declared routes and sources interact. Thirteen [delivery reading studies](#delivery-reading-studies) after the fixed circuit located real errors in Qwen's readings. Even perfect delivery readings would leave the next question open. Pause both lines here.

## Current experiment

**Which pasted results belong to the reported change?** Continue [M2, automatic path synthesis](#milestones-in-order). The [two-row study](probes/README.md) showed that deterministic parsing can supply the cells. Stop asking Qwen to transcribe CSV. The next uncertainty is whether the discussion identifies the right evidence.

**Next test.** Freeze one small synthetic GitHub thread with three numbered `tag,tag` pastes. A maintainer's comment should identify which pair belongs to the upgrade and which paste came from an unrelated run. Construct a matched version where the relevant pair changes while the blocks stay fixed, and an unresolved version where no pair is justified. Include a case where the wrong pair also fits a permutation but would move the assertion to the wrong column.

Parse every paste once. Compare a fixed first-two-blocks rule with one frozen Qwen request per version to select only the before and after block IDs or abstain. Give neither reader the held-out key. Keep the span checks and two-probe rule, freeze the resulting migrations and transport a new assertion. Score selected pairs and final placements separately.

**Decision rule.** Require correct pair selection and placement in both resolved versions, abstention on the unresolved one and zero false transfers. If selection fails, show the smallest counterexample and stop. Do not tune on this thread. This test concerns the meaning of a maintainer's correction. It cannot validate the importer's behavior.

### Completed GitHub issue tests

**[Automatic witnesses from GitHub pastes](probes/README.md).** We removed supplied column identities. For eight structured synthetic comments, the parser grounded 64/64 cells and made 4/4 justified placements. Frozen Qwen grounded 8/64 cells and made 1/4. Five replies included headers, one generation was incomplete and one request timed out. Both arms held all four controls with zero false transfers. Qwen's refusals all followed failed readings. [P05](probes/README.md#smallest-failure) was the smallest failure. We stopped without tuning. Both Rzk modes verified the saved witnesses and later transported `retain KiWi` without the reports. The proof assumes a fixed two-column permutation and starts from the encoded observations. [Replay and checker limits](probes/REPLAY.md). [Original protocol](probes/PROTOCOL.md).

**[Same endpoints, different migrations](migrations/README.md).** Both Rzk checkers and the structured baseline matched 48/48 decisions across 24 linked routes. They placed 24 assertions and withheld 24. A pair of connected Dedekind paths retains the two log snapshots at its shared point. [No predictor](migrations/separation.rzk) using just these endpoints or this square's straight diagonal can recover both answers. The logs determine the position. The [determinacy proof](migrations/determinacy.rzk) rules out a second valid destination. This leaves open how to obtain trustworthy observations from a report. [Replay](migrations/REPLAY.md).

[Encode once. Transport something new.](tickets/README.md) used these three synthetic reports about one headerless importer.

| Source | Report |
| --- | --- |
| A. Original issue | If the file has no final newline, import drops the last row. I expected every row to load. |
| B. Possible duplicate | Only the first of two records shows up. Both should be there. Adding a newline at the end fixes it. |
| C. Maintainer comment | The reader should keep the last record at EOF. Without a trailing newline I can reproduce the missing row. |

Rzk computed a new test input, assertion and log decision on previously frozen views. A retry preserved the first two but could not inherit the log. The path and structured implementations each matched 57/57 supplied and 102/102 fresh field decisions. Qwen matched 20/20 synthetic readings. [Replay the study](tickets/REPLAY.md) or see the [original plan](https://github.com/MavenRain/cubical-inference-pilot/blob/554b8af4650668f2cffe69c56c763123a485dcc5/ROADMAP.md#current-experiment).

[For the original ticket lift](tickets/extent.rzk), any two witnesses with the same endpoints act identically on every new role family. Only the policy at intermediate tickets changes what survives. That limitation motivated the subsequent migration test.

## Milestones in order

| ID | Research milestone | Evidence for a decision |
| --- | --- | --- |
| M1 | **Generic semantic frames** | [Hiring through data alone](frames/README.md) gave all eight expected decisions with supplied bindings. |
| M2 | **Automatic path synthesis** | [Frozen Qwen and an external circuit](synthesis/README.md) were tested on 57 pairs. Agreement gave 11 exact decisions on 18 fresh pairs and withheld seven. Six of nine expected values transferred, with no false transfer. [Replay](synthesis/REPLAY.md). |
| M3 | **Cross-domain generalization** | [Two new declarations](domains/README.md) worked with the frozen pipeline. Agreement gave 15 of 24 exact decisions on ownership and 8 of 24 on scheduling, withholding the other 25. [Replay](domains/REPLAY.md). |
| M4 | **Path-native retrieval** | [Primary bank with frozen readings](ranking/README.md) gave 76 correct transfers out of 100 with cosine and 95 with either structured or path ranking. The path preference changed no first choices in four conditions. Every method checked final transfers. [Replay](ranking/REPLAY.md). |
| M5 | **Neural integration** | [The fixed network alongside Qwen](neural/README.md) matched the symbolic operation on 972 transfers and 109,620 refusals. With frozen readings it made 13 of 18 required transfers and refused all 18 negatives. The network runs outside Qwen. [Replay](neural/REPLAY.md). |

## How to choose the next step

For an open-ended request, start with the current experiment. State which milestone the work advances and what observation would change the decision. If an idea cannot test that question or remove a concrete blocker, defer it.

Keep one active milestone or integration test. When an experiment finishes, link its reproducible results from the relevant row or the integration test and update **Current experiment** with the decision, remaining uncertainty and next test. A negative result is useful evidence. Record it before choosing whether to revise the approach or advance. Change the agreed order only through an explicit project decision.

## Delivery reading studies

The [full study record](https://github.com/MavenRain/cubical-inference-pilot/blob/568a770e58736edc6edd3231cae86592ad7311fa/ROADMAP.md#milestones-in-order) preserves the individual comparisons. Compare methods within a study. Samples and controls vary across studies.

- [Mentions](mentions/README.md), [status](status/README.md), [direction](direction/README.md), [dispatch](dispatch/README.md), [role preservation](clauses/README.md) and [independent wording](reports/README.md) tested how the reading changed with the question and the report.
- [Frozen embeddings](contrast/README.md), [intention](intent/README.md), [future reference](future/README.md), [sender](sender/README.md), [quotations](quote/README.md) and [named actions](named/README.md) tested evidence of completion.
- [Checking both roles again](rebind/README.md) improved faithful transfers from 19 to 22 on matched pairs and reduced them from 19 to 18 on independent reports. Across 96 fresh pairs false transfers fell from four to one. Keep Named as the delivery reference under the [original decision rule](rebind/PROTOCOL.md#decision).

## Deferred application work

The [single sender choice](https://github.com/MavenRain/cubical-inference-pilot/blob/568a770e58736edc6edd3231cae86592ad7311fa/ROADMAP.md#current-experiment) targets duplicate role assignments. Resume it only by explicit request or if that error blocks the active test.

[Common operators behind distinct collectors](collectors/README.md#deferred-experiment) remains a useful provenance experiment. Resume it if explicitly requested or if an active test needs it. Earlier study guides describe their own follow-ups. This roadmap sets the project priority.
