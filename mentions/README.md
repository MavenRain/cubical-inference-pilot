# Should Qwen label numbered mentions?

**Keep copying names by role.** On the same 48 delivery pairs, copying recovered 6 of 24 valid transfers and refused all 24 negatives. Assigning roles to numbered mentions recovered 2 and approved one negative. It failed both parts of the [decision rule](PROTOCOL.md#decision).

[Measured comparison](summary.json) · [Replay all 18 outputs](REPLAY.md) · [Input hashes](inputs.sha256) · [Freeze commit](https://github.com/MavenRain/cubical-inference-pilot/commit/16cf4adf96e95640bb3a8b92b3c820812740edee)

## What each reader did

| End-to-end result | Copy names | Label mentions |
| --- | ---: | ---: |
| Exact transfers out of 24 | 6 | 2 |
| Missed transfers | 18 | 22 |
| Correct refusals out of 24 | 24 | 23 |
| False transfers | 0 | 1 |
| Issued transfers with a reading error | 0 of 6 | 3 of 3 |
| Network disagreements with the symbolic reference | 0 of 48 | 0 of 48 |

Both readers recovered D04. Only copying recovered D08, D10, E07, F11 and G04. Only numbering recovered F05. Neither recovered the other 17 positives. Errand and Rzk checked all nine issued actions across the two arms.

### Why a checked action can be wrong

In [G01](g-questions.json) the names appear in the same order in both sentences.

> Lina got the tools that Jade delivered from Nils.
>
> Lina received Jade's tools by courier Nils.

The [key](g-answers.json) swaps sender and courier. The [copy reader](g-copy-pool.json) identified that change and the policy refused. The [numbered reader](g-numbered-pool.json) labeled Jade the sender and Nils the courier both times. Its [identity transfer](g-numbered-results.json) passed [both checks](g-numbered-proofs.json). The proofs establish the action under the proposed roles. The first sentence contradicts those roles.

Even the two correct numbered actions came from incorrect readings. In [D04](d-numbered-results.json) and [F05](f-numbered-results.json) the same sender and courier reversal on both sides preserved the movement and payload. All six correct copy actions had faithful readings on both sides.

## Where coverage was lost

The [extractor](../mention-spans.lang) found the exact ordered names on 89 of 96 sentences. It skipped four and admitted three wrong triples. In [G07](g-numbered-results.json), for example, a capitalized place, Riga, displaced lowercase `milo` twice. An incorrect status blocked the otherwise matching movement. The extractor never used the key. Both readers saw the same 92 admitted sentences, including the wrong triples.

| Among 92 attempted readings per arm | Copy names | Label mentions |
| --- | ---: | ---: |
| Failed grounding | 3 | 3 |
| Wrong roles despite successful grounding | 6 | 48 |
| Any role error | 9 | 51 |
| Status error | 34 | 38 |
| Any role or status error | 37 | 67 |

Role and status errors can overlap. The [summary](summary.json) separates these attempted counts from totals over all 96 sentences, which count each skip as a missing reading. Both arms had seven ungrounded sides including skips. Numbering gave no grounding gain.

### Follow-up diagnosis

After scoring, we compared each saved reading with its keyed roles and status. **Every status error on an attempted sentence was a completed event labeled planned.** Copying did this on 34 of 85 completed sentences and numbering on 38 of 85. Both recognized all four plans and three cancellations that reached Qwen.

Of the 18 copy misses, ten had correct roles on both sides and at least one wrong status (D01, E02, E05, E09, E11, F02, F10, G02, G06 and G10). F05 had only a role error. Seven had both kinds of error, counting a skipped side in both. To reproduce that split, take positive cases with a network refusal and compare each side's `roles` and `status` with the corresponding key. Group by whether either side differs in each field.

The [D01 reply](d-copy-pool.json) calls “Kel mailed a sketch through courier Veda to Hollis” planned. The study counts an asserted dispatch as completed. Dispatch alone does not establish receipt. The [next test](../ROADMAP.md#current-experiment) isolates status classification and makes that distinction explicit.

## Scope and evidence

We froze the code, prompts, protocol and separately written keys before live collection. The [design audit](design.json) checks 96 distinct synthetic sentences, all six changes of order, three kinds of swaps, changed participants, plans and cancellations. Keys share an author with the examples. The audit establishes internal balance and alignment, without independent human adjudication. These results apply to this sample and prompt pair. The [earlier M5 study](../neural/README.md) used other sentences and instructions.

The shared local Ollama service reported `qwen3:4b-instruct-2507-q4_K_M` with ID `0edcdef34593`. It produced 184 saved replies. Before F's numbered pass, the worker disappeared during the service check. Collection resumed after two clear idle checks. No request from that pass had been sent and no answer was rerolled. No training or weight changes were involved.

| Panel | Input | Copy names | Label mentions |
| --- | --- | --- | --- |
| D | [Questions](d-questions.json) · [Key](d-answers.json) | [Pool](d-copy-pool.json) · [Cases](d-copy-results.json) · [Proofs](d-copy-proofs.json) | [Pool](d-numbered-pool.json) · [Cases](d-numbered-results.json) · [Proofs](d-numbered-proofs.json) |
| E | [Questions](e-questions.json) · [Key](e-answers.json) | [Pool](e-copy-pool.json) · [Cases](e-copy-results.json) · [Proofs](e-copy-proofs.json) | [Pool](e-numbered-pool.json) · [Cases](e-numbered-results.json) · [Proofs](e-numbered-proofs.json) |
| F | [Questions](f-questions.json) · [Key](f-answers.json) | [Pool](f-copy-pool.json) · [Cases](f-copy-results.json) · [Proofs](f-copy-proofs.json) | [Pool](f-numbered-pool.json) · [Cases](f-numbered-results.json) · [Proofs](f-numbered-proofs.json) |
| G | [Questions](g-questions.json) · [Key](g-answers.json) | [Pool](g-copy-pool.json) · [Cases](g-copy-results.json) · [Proofs](g-copy-proofs.json) | [Pool](g-numbered-pool.json) · [Cases](g-numbered-results.json) · [Proofs](g-numbered-proofs.json) |
