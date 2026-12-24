# M3 experiment plan

Can a frozen reader and path constructor transfer fields correctly in two new domains? Compare **ownership through sales** and **scheduling lessons**. The domains are new to this experiment. The base model may have seen similar language during pretraining.

## What stays fixed

Start from [M2 at 6be186f](https://github.com/MavenRain/cubical-inference-pilot/tree/6be186f934f057002dd3898e05359718f28ccdfe). Keep its [paired prompt](../synthesis-prompt.lang), [single-sentence prompt and agreement rule](../synthesis-readings.lang), supplied control, validation, mapping methods, interpreter, proof generators, checkers and [scoring rules](../synthesis/PROTOCOL.md#interpretation). Use the same model `qwen3:4b-instruct-2507-q4_K_M` (Ollama ID `0edcdef34593`), seed 11, temperature 0, context 4096 and output limit 384. No training, examples, prompt edits, corrections or selection between generations.

Freeze the declarations, questions, labels, this plan and the [offline batch list](../domains-study.lang) in one commit before running either domain. The new offline entry only groups the M2 verifier's results. No domain logic may enter the prompts, scorer or proof code. If a domain requires any such change, preserve the first result and describe the limitation.

1. Run the supplied control for all four batches in order. Each must match all 12 reference decisions, including the transferred values, refusal reasons and conflict types. Investigate a discrepancy before model capture.
2. Start with ownership, then run scheduling. Within each domain run batch A before B. For each batch use one paired request per case, then one isolated request per distinct sentence in first-occurrence order. Each batch has 12 pairs and 12 distinct sentences. Expect 96 requests overall. Save all prompts, settings and raw reply strings. A transport failure leaves an incomplete batch. Retain any failed attempts separately.
3. Capture takes only the frame declaration and questions. The paired request includes caller-supplied keys, intervals and fields. The single-sentence request excludes those and the other sentence. Neither sees case IDs, reference roles, chosen statuses, mention lists, maps, field policies, expected outcomes or proof text. Only control and scoring use the separate labels.
4. Use the saved recordings for label-free replay and scoring. Report every case, including malformed proposals and missing agreement. Preserve the first results before considering any later adaptations.

## Cases

| Batch | Questions | Separate labels |
| --- | --- | --- |
| Ownership A | [O11 to O34](../synthesis/questions/ownership-a.json) | [Reference](../synthesis/labels/ownership-a.json) |
| Ownership B | [O41 to O64](../synthesis/questions/ownership-b.json) | [Reference](../synthesis/labels/ownership-b.json) |
| Scheduling A | [S11 to S34](../synthesis/questions/scheduling-a.json) | [Reference](../synthesis/labels/scheduling-a.json) |
| Scheduling B | [S41 to S64](../synthesis/questions/scheduling-b.json) | [Reference](../synthesis/labels/scheduling-b.json) |

Each domain has six source sentences. A group shares the source and starts with a letter and a digit. Its final digit selects one contrast.

| Digit | Target | Reference outcome |
| --- | --- | --- |
| 1 | Same roles and state, new wording | Transfer both fields |
| 2 | Swap two roles in the paraphrase | Role conflict, no fields |
| 3 | Same people and roles, ineligible state | Transfer the stable field and refuse the event field |
| 4 | Exact wording of case 1, one change in evidence | Transfer only the stable field or refuse both |

In [ownership](../frames/ownership.json) the seller and buyer are parties to a sale, including intended parties in offers and cancellations. The inventory tag belongs to the catalog item. A bill of sale also requires the same sale ID and a completed sale. The fourth cases change the sale ID in groups 1, 3, 4 and 6, the item in group 2 and the catalog in group 5.

In [scheduling](../frames/scheduling.json) the organizer arranges a lesson, the instructor teaches and the student learns. Each pair of roles swaps twice. The agenda belongs to the lesson in its calendar. A room reservation also requires a scheduled booking with the same ID and exact interval. The fourth cases change the booking in groups 1 and 4, the calendar in group 2 and the lesson in group 5. Group 3 has overlapping intervals. Group 6 has disjoint intervals.

Each batch should have nine checked alignments, three role conflicts, 11 transfers and seven field refusals in the control. The author specified the readings, mention order, forward maps, evidence and decisions before generation. A private formatter expands the matched groups into the standard M2 files. The interpreter checks their consistency. There is no separate human adjudication.

## Interpretation

**Agreement is primary.** The paired reading with computed order and map must validate and match the isolated reading. A withheld pair earns no decision credit and every expected transfer on it is missing. Report exact readings and decisions together, decisions alone, coverage, correct and incorrect transfers, missing transfers, interpreter conflicts, field refusals and checker failures separately. Compare all other M2 methods per domain. Inspect every false grant and every accepted wrong reading. Check whether pairs 1 and 4 both receive the intended decisions.

Look for correct transfers and explicit negative decisions in each domain. Distinguish a role conflict from a refusal on an aligned pair and from withholding the whole pair. A false transfer, a domain with only abstentions or any required code change limits the claim. A well-typed witness cannot certify an English reading.

The 48 pairs have only 12 distinct sources and 36 distinct wording pairs. Stability across these matched contrasts cannot establish open-domain accuracy. The number of roles, wording and policies change together, so differences between domains do not isolate a cause.
