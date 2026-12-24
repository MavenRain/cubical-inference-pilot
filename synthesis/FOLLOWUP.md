# M2 follow-up plan

## Why try a different division of work?

The [frozen paired run](https://github.com/MavenRain/cubical-inference-pilot/commit/e19608ba913953d01a5d17462eee5e5b8bfc2c33) got 2 of 36 development pairs fully right. It missed every expected transfer. The proposed index map differed from the reference in 31 pairs. See the [first protocol](PROTOCOL.md) for the questions, model and counting rules.

We explored two changes offline, using the very same saved strings. The first recomputes the map by name, keeping both supplied mention lists. The second also reads mention order off the sentence. Both require a well-shaped integer list, a name for every role and the original validation checks after reconstruction. They never change roles, status, evidence or the saved replies. These are separate [diagnostic commands](../synthesis-names.lang).

| Method on 36 development pairs | Exact end to end | Correct decisions | Correct transfers of 19 | Incorrect | Missing |
| --- | ---: | ---: | ---: | ---: | ---: |
| Original proposal | 2 | 3 | 0 | 0 | 19 |
| Compute the map | 14 | 16 | 6 | 1 | 13 |
| Compute order and map | 25 | 28 | 16 | 2 | 3 |

The last method exposed false grants on [H03](results/hiring-grounding.json) and [L04](results/loan-grounding.json). The two sentences switch employer and employee or lender and borrower. Qwen assigned the same roles to both. The [H03 witness](results/false-grant-H03.json) passed both checkers. The goal of the next comparison is to find out whether removing the other sentence from the prompt reduces these mistakes.

## Freeze before the second live run

Keep all paired recordings and scores. Use the same questions, labels, declarations, model tag, numerical settings, proof construction and checkers. Commit this plan and the new [prompt and composition logic](../synthesis-readings.lang) before requesting any single-sentence answers. No further training, demonstrations, per-frame prompt edits or retries to improve an answer.

1. Give Qwen just one sentence, the frame name and the role and state vocabularies. Omit the other sentence, the side, IDs, intervals, fields, policy, correspondence and labels. Ask only for the roles and status. Save one unedited response per distinct prompt in first-occurrence order within each batch. The three smoke cases use four prompts. The 36 development cases use 20 hiring, 22 loan and 20 delivery prompts.
2. Combine the isolated readings by exact sentence, derive mention order from unique token positions and derive the partial correspondence by name. Restore only the evidence supplied with the question. Score the resulting proposals through the original validator and interpreter. Count an explicit unknown, an invalid proposal and a conflict separately.
3. Also test a conservative rule. Require agreement between the isolated proposal and the original paired reading with order and map computed from text. Both must validate and match on both endpoints and the correspondence. Determine agreement before loading labels. Withhold any other case as `unconfirmed`. Award no decision credit and count all of its expected transfers as missing. Report agreement coverage and every false or missed transfer.
4. Compare the smoke test and each development frame separately. Check the fate of H03 and L04 and inspect every new false grant. Compare coverage as well as errors. A strategy that simply withholds every case gives no evidence of useful transfer.

This follow-up is exploratory. We selected the changes after seeing the paired results. Reading one sentence also changes the output format and removes evidence from the prompt, so we cannot attribute any difference to a single cause. The two readings use the same model and can share a mistake. Keep the M3 domains unseen. If a promising strategy emerges, its next test needs fresh wording before making claims about generalization.
