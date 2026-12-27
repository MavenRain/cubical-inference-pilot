# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

**Primary application.** Help maintainers triage GitHub issues by identifying which parts of a previous bug report they can reuse and which claims need fresh evidence.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Where we stand

**The bounded pilot works. The general embedding question is open.** All five [original experiments](https://github.com/MavenRain/cubical-inference-pilot/blob/cdda7cf36cf33ae29ec31cd8d4e7f5117d5aa98e/ROADMAP.md#milestones-in-order) have answers. The numbers below measure different tasks on synthetic data. They cannot be combined into a percentage of the goal.

A [saved delivery reading](GUIDE.md#reusing-the-field-action) can put a new row of disclosure settings in role order without another model call. [Tracking can follow a parcel while a receipt stays with its delivery](GUIDE.md#dependent-semantic-fields). This is useful even when the input is a paraphrase. We still supply the frame, identity evidence and rules for each field. The current [Dedekind line](presentation.rzk) displays an already chosen action at the boundary. In [OC08](rebind/README.md#one-spatula) the sentences exchanged sender and courier. Both checkers accepted the transfer under the mistaken reading.

Two lines of work have run their course for now. [Higher coherence](pentagons/README.md) and [provenance](collectors/README.md) clarified how declared routes and sources interact. Thirteen [delivery reading studies](#delivery-reading-studies) after the fixed circuit located real errors in Qwen's readings. Even perfect delivery readings would leave the next question open. Pause both lines here.

## Current experiment

**Encode once. Transport something new.** When a GitHub issue resembles an earlier bug report, which parts of the earlier regression test and its evidence can a maintainer reuse?

Use three synthetic reports about a headerless CSV importer in one repository. Each report links to the same failing CI job in the first case.

| Source | Report |
| --- | --- |
| A. Original issue | If the file has no final newline, import drops the last row. I expected every row to load. |
| B. Possible duplicate | Only the first of two records shows up. Both should be there. Adding a newline at the end fixes it. |
| C. Maintainer comment | The reader should keep the last record at EOF. Without a trailing newline I can reproduce the missing row. |

**Encode once.** Start with supplied readings. Encode each report separately, preserving its trigger, expected behavior, observed behavior, repository and job evidence. Save typed endpoints and a witness to a common presentation. Freeze the encodings before pairing reports. Keep duplicate labels, partner text and answers out of the encoder.

**Introduce a new field.** After the freeze, attach a regression test and its evidence to A only. The field's type depends on the role it accompanies.

| Role | New value supplied at A | Required agreement |
| --- | --- | --- |
| Trigger | A two-record file containing `a`, a newline and `b` with no final newline | Same import operation, format and input condition |
| Expected behavior | An assertion that both rows, `a` and `b`, are returned in order | Same trigger and expected behavior |
| Observed behavior | A log excerpt showing the missing row | Same trigger, expectation and observation, with evidence of the exact same CI job attempt |

Use one generic operation on the saved witnesses and source values. It must compute the destination over the Dedekind interval without raw text, a model call, a supplied destination or code for each pair. Report any steps that need Errand separately. A proof of a separately computed answer is insufficient.

**Test direct transfer from A to C against transfer through B.** Change only B in each control. Direct transfer to C must still carry all three values.

| B's report or evidence | What can travel through B |
| --- | --- |
| Original report, same job attempt | All three values, identical to direct transfer |
| Same failure on a different CI job | Input and assertion. Refuse to attribute A's log to another job. |
| Same report with no job identity | Input and assertion. Withhold the log because the job is unknown. |
| “Without a final newline, I expected CSV import to skip the last row, but it kept it.” | Input only |
| “CSV export leaves off the final newline. All rows are present.” | Nothing |

**Stop and decide.** Freeze cases, rules and independent answers before evaluation. Require all expected transfers and refusals with supplied readings, agreement on every permitted route and rejection of a deliberately corrupted endpoint. If this fails or only Errand computes the result, record the smallest obstruction and stop. Otherwise repeat with frozen Qwen reading each fresh report once. Compare with structured matching given identical readings, evidence and rules. Report correct, missed and false transfers, refusals, abstentions, checker failures and cost separately. A tie supports checked reuse without establishing an accuracy gain.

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
