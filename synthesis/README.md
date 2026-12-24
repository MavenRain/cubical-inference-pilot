# M2. Automatic path synthesis

Can frozen Qwen turn two sentences into a checked field transfer? **Yes, in a bounded experiment with supplied evidence.** On 18 fresh pairs, requiring two readings to agree yielded 11 decisions. All 11 matched the reference, including the bindings, statuses, correspondence and field decisions. The system withheld seven pairs. It transferred six of nine expected values and no incorrect values.

The most important failure was [D25](results/false-grant-D25.json). Both checkers accepted a tracking number and receipt for a reversed delivery when the model read the sentences separately. Agreement withheld that case. The two readings can still share an error.

[Replay offline](REPLAY.md) · [All counts](results/summary.json) · [Inputs and recordings](#data) · [Research decision](../ROADMAP.md#current-experiment)

## Results

The supplied control gives the interpreter the reference bindings. The paired prompt asks for both readings, mention order and an index map. Two variants keep that answer's roles and statuses and compute the map, or both order and map. The isolated prompt asks for roles and status one sentence at a time. Agreement requires both the isolated reading and the paired reading with computed order and map to validate and match.

**Exact** requires the complete proposal and the decision to match. **Right decisions** includes correct conflicts and refusals even when a reading was wrong. **Withheld** counts model abstentions, invalid proposals or missing agreement. A conflict, such as a role reversal, is a decision. **Checked** counts aligned pairs that passed both checkers. **Wrong input** counts checked pairs with a wrong reading. The last three columns count individual fields, so they can exceed the number of pairs.

### Fresh wording, 18 pairs and 9 expected transfers

| Method | Exact | Right decisions | Withheld | Checked | Wrong input | Right transfers | False | Missing |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Supplied | 18 | 18 | 0 | 9 | 0 | 9 | 0 | 0 |
| Paired | 2 | 3 | 15 | 2 | 1 | 2 | 0 | 7 |
| Compute map | 13 | 14 | 3 | 9 | 2 | 8 | 1 | 1 |
| Compute order and map | 14 | 15 | 2 | 10 | 2 | 9 | 1 | 0 |
| Isolated | 13 | 15 | 1 | 8 | 1 | 6 | 2 | 3 |
| Agreement | 11 | 11 | 7 | 7 | 0 | 6 | 0 | 3 |

Agreement confirmed five of six hiring pairs, five of six loan pairs and just one of six delivery pairs. It produced seven checked alignments with two field refusals, plus four correct conflicts. It preserved both expected hiring transfers, both loan transfers and two of five delivery transfers. It made **no confirmed negative decision on a fresh delivery**. A withheld pair earns no decision credit, and every expected transfer on it counts as missing.

### Development, 36 pairs and 19 expected transfers

| Method | Exact | Right decisions | Withheld | Checked | Wrong input | Right transfers | False | Missing |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Supplied | 36 | 36 | 0 | 27 | 0 | 19 | 0 | 0 |
| Paired | 2 | 3 | 33 | 3 | 1 | 0 | 0 | 19 |
| Compute map | 14 | 16 | 19 | 14 | 3 | 6 | 1 | 13 |
| Compute order and map | 25 | 28 | 6 | 26 | 5 | 16 | 2 | 3 |
| Isolated | 36 | 36 | 0 | 27 | 0 | 19 | 0 | 0 |
| Agreement | 25 | 25 | 11 | 21 | 0 | 15 | 0 | 4 |

There were **zero checker failures** across all methods and batches. Each paired variant had the same one explicit model abstention in development. All other withheld proposals outside the agreement method were invalid. The [summary](results/summary.json) separates these counts from interpreter conflicts (`alignmentAbstentions`), field refusals and failures.

## What changed

The [first frozen run](https://github.com/MavenRain/cubical-inference-pilot/commit/e19608ba913953d01a5d17462eee5e5b8bfc2c33) asked Qwen for roles, statuses, mention order and a numerical correspondence in one structured answer. On the three [familiar hiring contrasts](questions/smoke.json) Qwen got every role right. It proposed the wrong map twice and called the source “considered” once. It got 0 of 3 pairs exactly right and 1 decision right. That last [proof](results/considered.json) checks, and the refusal is right, even though the source reading is wrong.

For the 36 development pairs, the raw proposals contained 8 role errors, 13 mention-order errors, 3 status errors and 31 map errors. These are overlapping counts of pairs. Computing only the map recovered some cases and allowed a false grant on L04. Computing mention order as well recovered more, but also let two false grants through.

- **H03.** The source says “Eli employed Pia as a cook.” The target says “Eli was hired as a cook by Pia.” [Qwen kept Eli as employer](replies/hiring.json) in both. Once the circuit supplied the order and map, the [checked result](results/false-grant-H03.json) carried HR-63. The [reference](labels/hiring.json) requires a role conflict.
- **L04.** “Rita has a loan from Yuri” became “Yuri took out a loan from Rita.” The [paired answer](replies/loan.json) still made Yuri the lender and the [derived path](results/loan-grounding.json) carried AG-44.

The [second freeze](https://github.com/MavenRain/cubical-inference-pilot/commit/ccf2b38bc462484577674332d205e4e80a85f24b) asks Qwen to assign roles and status to one sentence at a time. It removes the other sentence, the external evidence and the indexing task from the prompt. The [circuit](../synthesis-readings.lang) locates each proposed name exactly once, orders the mentions, matches names across sentences and attaches the caller's evidence. The unchanged [M1 interpreter](../frames/README.md) then decides which fields may move. Both reversals became explicit role conflicts. The isolated method also got all three smoke cases right. Agreement confirmed S01 and S02 and withheld S03.

This design changes several things together. These results cannot identify which prompt change caused the improvement. Agreement requires the paired reading with derived order and map to match the isolated one. The same model produced both, so a shared mistake can pass.

## Why the fresh results matter

We [froze the fresh questions and labels](https://github.com/MavenRain/cubical-inference-pilot/commit/4032e6e2c4e5c6a3f5840551f162547629313135) after the development comparison. The model saw fresh names and phrasings in the same three frames. Each frame uses two sources with three targets apiece. No prompts, policies or examples were changed in response to this check.

- **L25.** “Arun owes Mae the balance on a cash loan.” In the target, “Mae took out a cash loan from Arun yesterday.” The [paired answer](replies/loan-check.json) kept Mae as lender. Both ways of computing the map allowed AG-82 through. The isolated reading caught the reversal. Agreement withheld the pair.
- **D24 and D25.** “Courier Leah brought Hugo the book that Omar sent.” The isolated reading got this source right. For both “Hugo got Omar's book from courier Leah” and “Omar got Hugo's book from courier Leah”, [Qwen made the subject the sender](sentences/delivery-check.json). That lost both valid transfers on D24 and [granted T-82 and R-82 on D25](results/false-grant-D25.json). The possessive is a cue to the sender in these synthetic labels. It could also denote ownership. The recipient is explicit in both sentences.
- **D22, D23 and D26.** Isolated readings gave the expected conflict reasons on D22 and D26 despite role errors. D23 assigned Sasha two roles, so validation rejected it and lost one valid tracking number. Together with D24 and D25, those cases explain the gap between 36 exact development pairs and [one exact fresh delivery](results/delivery-check-isolated.json).

The [predeclared agreement test](CHECK.md) retained useful transfers in each frame without an observed false grant. We will carry that rule into [M3](../ROADMAP.md#current-experiment) and measure coverage as well as errors. The result is a reason to test generalization. It gives no guarantee on unfamiliar text.

## What the witnesses mean

The passive hiring pair reproduces the [M1 proof bundle](../frames/results/passive.json) byte for byte. The [planned delivery D07](results/planned-D07.json) changes the order from sender, courier, recipient to courier, recipient, sender. The forward map is `[2,0,1]`. The parcel keys support tracking number T-57. The trip is only planned, so the receipt is refused.

[Errand](../frame-errand.lang) recomputes the decision and checks the dependent transport. [Rzk](../frame-rzk.lang) checks a Dedekind line of presentations and the cells for granted fields. Its proof does not independently evaluate the field policy. Neither checker verifies the reading of the sentence or the real-world identity of an event.

The input still includes a declared frame, distinct single-token names, keys, time intervals when relevant and source values. The labels were specified before generation by the author of these synthetic examples, with no separate human adjudication. The results concern these bounded English examples. They say nothing yet about open-domain accuracy, ranking quality or whether the same circuit can run inside the model.

## Data

The [original plan](PROTOCOL.md), [follow-up](FOLLOWUP.md) and [fresh check](CHECK.md) record what was frozen at each stage. We used one local `qwen3:4b-instruct-2507-q4_K_M` model (Ollama ID `0edcdef34593`), seed 11, temperature 0, context 4096 and a 384-token response limit. There were 57 paired requests and 90 single-sentence requests. Repeated isolated prompts share a response within a batch. Each recording stores the prompts, settings and raw reply strings. The 36 development cases contain 31 distinct wording pairs. Some repeat the text while changing the evidence.

The case links below open the questions. Scores include the supplied control and original paired method, both map variants, and the isolated and agreement methods in separate files. Each row links to the reference labels used only for control and scoring.

| Cases | Reference | Paired replies | Isolated replies | Paired scores | Map scores | Isolated scores |
| --- | --- | --- | --- | --- | --- | --- |
| [Smoke](questions/smoke.json) | [Labels](labels/smoke.json) | [Pairs](replies/smoke.json) | [Sentences](sentences/smoke.json) | [Control and paired](results/smoke.json) | [Maps](results/smoke-grounding.json) | [Isolated and agreement](results/smoke-isolated.json) |
| [Hiring](questions/hiring.json) | [Labels](labels/hiring.json) | [Pairs](replies/hiring.json) | [Sentences](sentences/hiring.json) | [Control and paired](results/hiring.json) | [Maps](results/hiring-grounding.json) | [Isolated and agreement](results/hiring-isolated.json) |
| [Loan](questions/loan.json) | [Labels](labels/loan.json) | [Pairs](replies/loan.json) | [Sentences](sentences/loan.json) | [Control and paired](results/loan.json) | [Maps](results/loan-grounding.json) | [Isolated and agreement](results/loan-isolated.json) |
| [Delivery](questions/delivery.json) | [Labels](labels/delivery.json) | [Pairs](replies/delivery.json) | [Sentences](sentences/delivery.json) | [Control and paired](results/delivery.json) | [Maps](results/delivery-grounding.json) | [Isolated and agreement](results/delivery-isolated.json) |
| [Fresh hiring](questions/hiring-check.json) | [Labels](labels/hiring-check.json) | [Pairs](replies/hiring-check.json) | [Sentences](sentences/hiring-check.json) | [Control and paired](results/hiring-check.json) | [Maps](results/hiring-check-grounding.json) | [Isolated and agreement](results/hiring-check-isolated.json) |
| [Fresh loan](questions/loan-check.json) | [Labels](labels/loan-check.json) | [Pairs](replies/loan-check.json) | [Sentences](sentences/loan-check.json) | [Control and paired](results/loan-check.json) | [Maps](results/loan-check-grounding.json) | [Isolated and agreement](results/loan-check-isolated.json) |
| [Fresh delivery](questions/delivery-check.json) | [Labels](labels/delivery-check.json) | [Pairs](replies/delivery-check.json) | [Sentences](sentences/delivery-check.json) | [Control and paired](results/delivery-check.json) | [Maps](results/delivery-check-grounding.json) | [Isolated and agreement](results/delivery-check-isolated.json) |
