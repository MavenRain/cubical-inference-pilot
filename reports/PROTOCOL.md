# M5 transfer to independently written reports

Does the frozen [dispatch check](../clause-rule.lang) add faithful transfers when someone else chooses the wording? Extend its use beyond the [earlier controlled reports](../clauses/README.md) only if all of the gates below pass. A null or negative result leaves the recommendation there.

## Writing and review

The [first snapshot](https://github.com/MavenRain/cubical-inference-pilot/commit/53caf8bbd53e18414be9c6ea75906ee727965d8e) fixes the [writing procedure](AUTHORSHIP.md), facts, ticket order and [key generator](../report-key.lang). One independent GPT-6.1-sol writer received a fresh context, the neutral brief and 144 separate facts. It returned one [submission](wording.json). It saw neither Qwen's task nor the research code, phrase patterns, evaluation labels or pair IDs. The roles on the writing cards are facts to express. Qwen receives none of the cards.

The evaluating agent read tickets 101 through 244 against all 144 event, item and role assignments before applying the check or collecting reader responses. The reviewer accepted all of them on the first pass, with zero replacements, corrections or exclusions. For example, a shipment sent to one named person with another is read in the stated three-role shipping context. This convention leaves some ambiguity in everyday English. Only one reviewer reviewed the text against the facts, so we have no estimate of agreement between reviewers.

[Validation](validation.json) reproduces both sides of all 72 pairs, including their names, events, mention positions and expected output. The [design audit](design.json) checks those movements again by person. It found no exact repetitions in the 144 sentences or matches among the 744 earlier ones. The writer chose the surface order, so the positive movements are unbalanced and none is identity. No case was selected by its phrasing, extraction, model answer or expected movement.

## Paired comparison

Freeze the complete implementation, questions, labels and this protocol in a second Git snapshot before the first Qwen request. Keep the [original copy prompt](../mention-prompts.lang), [admission policy](../mention-spans.lang), [four constructions](../clauses/PROTOCOL.md#what-can-change), [fixed circuit](../neural/README.md), symbolic reference and both proof checkers. No weight or prompt changes, training, new rules, direction veto, voting or separate status call. The [M4 selector](../ranking/README.md) is unchanged.

Use shared Ollama with `qwen3:4b-instruct-2507-q4_K_M`, model ID prefix `0edcdef34593`, temperature 0, seed 11, context 4096, at most 384 generated tokens, no streaming and a 60 second keep-alive. Run BA, BB, BC, BD, BE, BF, then the five [historical controls](../clauses/regression-questions.json) in their original order. Within a panel use file order, source then target. Check service availability before each batch and report interruptions. Do not retry an observed answer.

One unchanged request per admitted sentence supplies both conditions. Preserve skips and their partners. The check sees only the original sentence and its proposed reading. It may upgrade `planned` to `completed` with explicit evidence. It can neither move a name nor deny a prior approval. The network output is reused. Only two completed reports with identical people in every role can transfer. Dispatch, departure and receipt count as completed. Plans and cancellations have their own states. The status for a condition or denial is `?`.

## What to count

Use the [existing paired definitions](../clause-metrics.lang). A faithful transfer requires a correct movement and disclosure field, all six role assignments and both statuses. A false transfer is a wrong operation on a positive or any approval on a negative. Count approvals with any mistaken reading independently. Preserve all 36 positives and 36 negatives in the comparison. Report faithful gains, losses, skips and changes by ID. Count correct role triples on all 144 sentences.

The [coverage audit](../report-coverage.lang) reads frozen questions and scored records. It splits the scorer's dispatch category into 40 plain dispatches and 40 departures. It reports the following counts separately for each event.

1. `grammarWithKeyRoles` applies the exact whole-sentence [grammar](../clause-rule.lang) with the assigned sender, courier and recipient. It uses neither the extractor decision nor Qwen's status.
2. `eligibleWithKeyRoles` also requires the frozen extractor and name checks. The two measures can differ on a skipped sentence.
3. `fired` counts actual status changes. Count any wrong roles or wrong statuses on those changes separately. A supported sentence already read as completed needs no change.

For status errors on refusals, count sides that were requested, have the wrong status and belong to a pair refused by that condition. Count skipped sides separately. The original summary reports status matches over all sides, including skips in the denominator. The coverage report preserves every sentence ID and each pair's decision in both conditions.

## Decision

Extend the recommendation only under the [same gates](../clauses/PROTOCOL.md#decision-rule). Require a strict gain in faithful transfers, no loss of any previously faithful pair, no role changes including incorrect bindings, and no increase in either error count. Require both W07 and X09 refused, each of V03 and J03 refused or a faithful `102/IHN`, a faithful `201/INH` on P05, and preservation of previous faithful controls. Score controls separately. Require one request per admitted sentence, full circuit agreement, matching proof IDs and successful Errand and Rzk proofs for every issued action. A missing proof, replay mismatch or invalid comparison invalidates the study.

Treat the results as descriptive. The writing task is synthetic, the event mix is fixed and the single writer can reuse phrasing. The proofs concern transport given a reading. Semantic accuracy comes from comparing readings with the independent facts.
