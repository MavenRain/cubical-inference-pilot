# Research roadmap

**Goal.** Turn unfamiliar text into typed semantic representations using frozen models and no training. A proposed alignment should say what changes, which fields can travel along a checked `Path` or `PathP`, and when the evidence is insufficient. The long-term target is a working construction in Dedekind cubical type theory.

**Primary application.** Help maintainers triage GitHub issues by identifying which parts of a previous bug report they can reuse and which claims need fresh evidence.

The [pilot](README.md) checks field transfers for [declarations](frames/README.md) with supplied or [model-proposed bindings](synthesis/README.md). [Errand checks univalent transport and Rzk checks a Dedekind line of presentations](GUIDE.md#the-two-claims). A well-typed witness can still start from a mistaken reading of a sentence. We need independent semantic labels as well as proof checks.

## Where we stand

**The bounded pilot works. The general embedding question is open.** All five [original experiments](https://github.com/MavenRain/cubical-inference-pilot/blob/cdda7cf36cf33ae29ec31cd8d4e7f5117d5aa98e/ROADMAP.md#milestones-in-order) have answers. The numbers below measure different tasks on synthetic data. They cannot be combined into a percentage of the goal.

A [saved delivery reading](GUIDE.md#reusing-the-field-action) can put a new row of disclosure settings in role order without another model call. [Tracking can follow a parcel while a receipt stays with its delivery](GUIDE.md#dependent-semantic-fields). This is useful even when the input is a paraphrase. We still supply the frame, identity evidence and rules for each field. The original [Dedekind line](presentation.rzk) displays an already chosen action at the boundary. In [OC08](rebind/README.md#one-spatula) the sentences exchanged sender and courier. Both checkers accepted the transfer under the mistaken reading.

Two lines of work have run their course for now. [Higher coherence](pentagons/README.md) and [provenance](collectors/README.md) clarified how declared routes and sources interact. Thirteen [delivery reading studies](#delivery-reading-studies) after the fixed circuit located real errors in Qwen's readings. Even perfect delivery readings would leave the next question open. Pause both lines here.

## Current experiment

**M5, neural integration. Can a frozen reader recover the evidence that made retrieval useful?** The [M4 comparison](reuse/README.md) recovered six more usable checks than cosine with supplied readings. Ordinary and checked retrieval agreed on every candidate. The open question is whether unfamiliar GitHub comments can supply the readings without exposing the late request.

**Next test.** Keep the eight upgrades, pools, vectors, old assertions, manual labels and ranking rules fixed. Replace the supplied readings with fresh synthetic migration notes, one per upgrade and source link. Give an independent writer only shuffled run facts and a writing brief. Keep local and remote scope, empty histories, disagreement and reversals. Include no trial IDs, expected answers or retrieval hints. Freeze the reader, schema, prompt and evaluation rule before seeing the wording.

Run frozen Qwen once per note alongside the existing checker, with no training, retries or late requests. Save the proposed profile, history boundaries and old-to-new settings, including explicit uncertainty. Missing or malformed evidence must withhold. Freeze these readings before attaching the 16 requests. Use only the inferred evidence in all three methods, including their shared release check. Keep the supplied readings and key outside prediction. Freeze the results before scoring.

**Decision rule.** Require at least one recovered reuse over cosine with the same inferred evidence, no loss of any correct cosine reuse under either inferred or supplied readings, and zero false releases. Report the three methods separately, candidate decision errors against the manual key, reading errors against the supplied facts, and losses relative to the M4 results. Separate reading, selection and transfer failures. Count a path-specific benefit only for a gain over equally informed ordinary lookup without a loss or false release. Record the result and stop after one comparison.

### Completed GitHub issue tests

[Regression check retrieval](reuse/README.md) passed the [M4 field-use rule](reuse/PROTOCOL.md#score-and-stop). On 16 requests across eight synthetic upgrades, both ordinary lookup and checked transport recovered all 13 justified checks. Cosine recovered seven. All methods held the three unanswerable requests. All six gains corrected source selection. Four upgrades changed winners with execution profile. The two evidence methods tied on all 48 candidates, leaving a path-specific accuracy gain unestablished. Text, vectors, pools and supplied mappings were frozen before the requests. [Replay](reuse/REPLAY.md).

[Configuration migration](config/README.md) passed the [M3 decision rule](config/PROTOCOL.md#decision). After the mappings were frozen, a new assertion moved through preserving and reversing upgrades. Checked transport and ordinary table lookup each made all 24 justified transfers and all 62 required holds. Names alone missed the 24 transfers. The [generalized rule](config/agreement.rzk) has a [proof of agreement with CSV](config/csv.rzk) and uses no configuration branch. The [release](config/soundness.rzk) and [converse](config/completeness.rzk) proofs concern the supplied mappings on one synthetic issue. Reading those mappings from natural language remains open. [Replay](config/REPLAY.md).

[Old export citations](old-citation/README.md) passed the [M2 reuse test](old-citation/PROTOCOL.md#decision) on known cases. Out of 12 justified citations per policy, single questions recovered nine and list questions recovered eleven. The two previous answers alone allowed one safe citation per policy. Both policies withheld all 12 unsafe citations and together preserved all 96 previous field decisions. Enumeration matched all 48 new decisions. The [proof](old-citation/soundness.rzk) checks support in the saved histories. The ambiguity in E survived even though the reference identifies one old paste. [Replay](old-citation/REPLAY.md).

**[List questions on a fresh issue](holdout/README.md).** Frozen Qwen read 16 independently drafted comments once each. Allowing a list gave 48/48 correct field decisions versus 43/48 with singles, retained all six control moves and made no false release. Each policy asked twice. The extension showed three claims instead of two. All five gains came from one simulated no in A. There was no list yes. Every survivor matched the full reference at 21/24 stages with the extension and 18/24 with singles. The wording closely followed the synthetic facts. [Results](holdout/results.json) · [Offline replay](holdout/REPLAY.md) · [Protocol](holdout/PROTOCOL.md).

**[One question about several claims](grouped/README.md).** The extended policy gave 84/84 correct field decisions versus 79/84 with single questions, all nine control moves and zero false releases. Both asked six questions. The extended policy showed ten claims instead of six. A simulated no rejected five unsupported assignments in one known case. Every survivor matched the full reference at 30/42 stages, up from 27/42. The proofs cover both starting columns and arbitrary payloads on the changed histories. [Results](grouped/results.json) · [Offline replay](grouped/REPLAY.md) · [Protocol](grouped/PROTOCOL.md).

**[One clarification](clarification/README.md).** Six questions cut missed answers from nine to five without a false release. The policy failed on three of nine required control moves. It matched raw acceptance on all 84 field decisions. Both checkers proved that tie for either starting column and any payload on these histories. A complete reference history survived at 42/42 stages after clarification and 39/42 with raw acceptance. The two known issues used supplied updates and simulated replies. [Results](clarification/results.json) · [Offline replay](clarification/REPLAY.md) · [Protocol](clarification/PROTOCOL.md).

**[Checking role support](grounding/README.md).** One new synthetic issue gave 16/16 correct separate readings and 48/48 correct field decisions. The frozen phrase check dropped nine of 15 correct roles, including both sides of a dispute. It got 11/24 complete stages and 42/48 field decisions right, with four premature answers and two missed answers. [Proofs](grounding/assertion-laws.rzk) show why identical filtered histories cannot recover the different required actions. Both Rzk modes replayed the supplied updates and fresh assertion. No inventions occurred on this issue, so the benefit against inventions remains unmeasured here. [Results](grounding/results.json) · [Offline replay](grounding/REPLAY.md) · [Protocol](grounding/PROTOCOL.md).

**[Recognizing a dispute](disputes/README.md).** Six pairs on one synthetic issue gave 3/3 exact dispute targets with separate readings and 0/3 together. Both invented five roles. Separate readings got 31/36 field decisions and 15/18 complete stages right. Together the figures were 24/36 and 6/18. A [proof](disputes/assertion-laws.rzk) shows that the joint histories for compatible B and disputed C coincide. Both Rzk modes replayed the saved stages and fresh assertion. Separate readings cost twice as many calls. The later events were supplied. [Results](disputes/results.json) · [Offline replay](disputes/REPLAY.md) · [Protocol](disputes/PROTOCOL.md).

**[Updating a saved history](updates/README.md).** A supplied dispute preserved all six states and all 12 field decisions across two histories of one synthetic issue. A new label caused the role reader to give two premature answers. The pair reader missed two justified answers under a conservative refusal policy. An explicit correction released both fields in the disputed case. Both Rzk modes checked the update and the later assertion in separate replays. The test used no issue text or new model calls. [Results](updates/results.json) · [Offline replay](updates/REPLAY.md) · [Protocol](updates/PROTOCOL.md).

**[Reading partial evidence](stated/README.md).** On six independently worded versions of one synthetic issue, the role reader preserved exact claims and sets in 5/6 cases. It invented no roles, gave all 12 field decisions correctly and failed to refuse the conflict in F. The pair reader invented two roles and gave two false placements and one false citation. Asking for known roles recovered one placement and did not increase correct citations. Both Rzk modes replayed the transfers from frozen plans. A correct transfer under the recorded evidence cannot certify that reading. [Results](stated/results.json) · [Offline replay](stated/REPLAY.md) · [Protocol](stated/PROTOCOL.md).

**[Transport under partial evidence](partial/README.md).** On all 64 assignments of supplied roles for the same three pastes, the checked sets matched an independent enumeration. Agreement placed a new assertion in 29/29 justified cases and cited the correct upgraded paste in 27/27. Requiring a unique pair gave 24/29 placements and 24/27 citations. Neither gave false advice. Both Rzk modes replayed all 128 queries without the source or the key. The cases share one synthetic issue and assume a fixed column permutation. No language model read the roles in this step. [Offline replay](partial/REPLAY.md) · [Protocol](partial/PROTOCOL.md).

**[Selecting the upgrade runs](selection/README.md).** On three versions of one synthetic issue, frozen Qwen identified both ordered pairs and explicitly abstained on the unresolved version. The saved migrations placed a new `TeAL` assertion twice and held once, with zero false transfers. Taking the first two pastes produced two false transfers. In [B](selection/README.md#smallest-failure) the wrong pair satisfied both probes. The proof checks the selected evidence under the permutation assumption. It cannot certify the maintainer's words. The comments named the roles directly and the baseline ignored prose. [Replay](selection/REPLAY.md) · [Frozen protocol](selection/PROTOCOL.md).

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
| M2 | **Automatic path synthesis** | [Frozen Qwen and an external circuit](synthesis/README.md) were tested on 57 pairs. Agreement gave 11 exact decisions on 18 fresh pairs and withheld seven. Six of nine expected values transferred, with no false transfer. [Replay](synthesis/REPLAY.md). The [fresh issue](holdout/README.md) tested clarification. [Old export citations](old-citation/README.md) tested reuse of saved histories. |
| M3 | **Cross-domain generalization** | [Two new declarations](domains/README.md) worked with the frozen pipeline. Agreement gave 15 of 24 exact decisions on ownership and 8 of 24 on scheduling, withholding the other 25. [Replay](domains/REPLAY.md). [Configuration transfer](config/README.md) reused the CSV agreement rule on a different kind of issue. |
| M4 | **Path-native retrieval** | [Primary bank with frozen readings](ranking/README.md) gave 76 correct transfers out of 100 with cosine and 95 with either structured or path ranking. The path preference changed no first choices in four conditions. Every method checked final transfers. [Replay](ranking/REPLAY.md). | On [GitHub upgrades](reuse/README.md), using the requested profile corrected six source choices over cosine. Ordinary and checked rankings tied. [Replay](reuse/REPLAY.md).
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
