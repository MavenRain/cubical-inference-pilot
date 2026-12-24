# M2 experiment plan

## Question

Can a frozen instruction model supply the semantic inputs that the [M1 interpreter](../frames/README.md) needs to construct paths from sentence pairs? This is a development study with synthetic English and supplied evidence. It tests neither retrieval ranking nor generalization to new domains.

## Freeze before generation

Keep the [model request](../synthesis-prompt.lang), [validator](../synthesis-ground.lang), [score](../synthesis-score.lang), [questions](questions/) and [reference labels](labels/) together in a commit before live capture. Use the unmodified M1 declarations, interpreter and proof generators. The model gets no examples. Do not train, edit weights, retrieve examples or correct the answers.

Use the local Ollama model `qwen3:4b-instruct-2507-q4_K_M` (installed ID `0edcdef34593`). Use one independent structured generation per pair, with seed 11, temperature 0, a 4096-token context and up to 384 generated tokens. Save the exact system instruction, format and options once per batch, the user prompt per pair and the unedited response string. Never select among answers. Record any failed run or protocol change separately. A transport problem is an incomplete experiment. Invalid model text is an observation.

Give Qwen the frame name, available role and status words and the two sentences with their supplied keys, intervals and fields. Withhold case IDs, reference assignments, chosen statuses, mention order, correspondence, policy outcomes and proof text. The ordered array `forward` gives the zero-based position in the target of each source name, or -1 for absence, even if a role changes.

## Cases

Run the three familiar hiring [contrasts](questions/smoke.json) first. Hold H-42 and HR-17 fixed. Expect a transfer, a role conflict and a status refusal respectively. Keep these results separate.

Then run the 36 development pairs, 12 each in [hiring](questions/hiring.json), [loan](questions/loan.json) and [delivery](questions/delivery.json). There are 31 distinct sentence pairs. H08 to H10, L09 to L10 and D09 to D11 repeat wording to isolate changes in evidence. Each frame includes role reversal, a changed participant, a status change and permitted transfers. Only the development frames are in scope. Leave the M3 domains unseen.

The author specified the readings and the expected alignment, field values and refusal reasons before seeing model output. This is a separate reference for scoring, with no independent human adjudication. Run both arms through the same interpreter and both proof checkers. For the control, supply the reference proposals. A disagreement between the reference proposal and its specified decision invalidates the batch for investigation. Keep every case in the denominator.

## Interpretation

- Compare both endpoints and the correspondence exactly. Count pairs with role, mention, status or map errors separately. These counts can overlap. Missing components count as mismatches.
- Separate explicit model abstentions, invalid proposals, interpreter conflicts, checker failures and jointly checked alignments. A policy refusal within a checked alignment is a field decision. An expected conflict can be correct.
- Compare decisions by alignment or conflict reason and every field outcome, including transferred value or refusal reason and any named key. Count exact end-to-end cases only when both proposal and decision match. Report checked alignments built from wrong readings separately.
- Count transfers per case, field and value. A wrong value is both an incorrect transfer and a missing expected transfer. A rejected proposal or failed check cannot transfer a field. This can increase missing transfers.
- Use the smoke cases to diagnose the pipeline. Decide from the fresh cases whether checked transfers and correct negative decisions occur across the development frames, and identify the dominant errors. If errors prevent that demonstration or cause unsafe transfers, investigate them in M2 before testing new domains. Checker acceptance alone cannot establish semantic correctness.

No performance threshold or population accuracy claim is implied by this small, deliberately mixed sample.
