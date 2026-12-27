# Reusing a regression test across GitHub reports

**Question.** Can a frozen report representation carry a subsequently introduced family of values by computation in Rzk over the Dedekind interval? Can the same mechanism handle a fresh reading without a second model call? The [roadmap](../ROADMAP.md#current-experiment) sets the scope. All files, jobs and reports here are synthetic.

## Freeze order

1. Commit these cases, independent keys, prompt and rules before measurement. The [three roadmap reports](../ROADMAP.md#current-experiment) motivate the supplied panel. [Supplied bindings](supplied.json) are inputs, with one changed condition at a time. The current project is `pilot`. `other` is a separate repository with overlapping job names.
2. Save the supplied reports individually before pairing them or introducing the field. The encoder may see a single reading, its own metadata and an identifier for storage. It must never read routes or keys. Freeze the witnesses and their shared type definitions. The consumer must operate on these artifacts without consulting the reports. Use an independent structured implementation with the same information, policy and routes.
3. Add the source values and consumer. First use supplied readings. Require every permitted transfer, the correct reason class for every refusal or unknown, direct and composed agreement on surviving values and rejection of an intentionally wrong endpoint. Require computation on an additional payload absent at encoding. If a Dedekind computation cannot be exhibited, record the smallest obstruction and stop before model evaluation. Checking a proposed answer alone is insufficient.
4. Only after passing, collect one response per fresh report with the frozen reader, preserve the replies, encode them independently, freeze the encodings and reuse the same consumer. No prompt repair, resampling or feedback from the key. Score both arms and retain every error. End with a decision, including a tie.

## Independent cases

[Metadata](metadata.json) gives repository, job, attempt and the order of the three columns in a ticket view. The six possible orders permute trigger (t), expected behavior (e) and observation (o). These are supplied presentation choices. They make no claim about the order of phrases in prose. Report IDs and layout are never matching keys.

A [reading](prompt.txt) identifies the operation, format and input condition with a finite trigger code. Expected and observed outcomes are separate. `unknown` withholds evidence. The fresh cases are two panels of ten [reports](reports.json) by an independent writing agent given only [individual assignments](assignments.txt) and a writing brief. The agent received no prompt, model replies, pairing, metadata, routes or scoring rules. The parent checked the facts and changed only punctuation and capitalization on N02, N07, N12 and N16. [Reference readings](reference.json) reflect the assignments. They are reserved for scoring.

Each [panel](cases.json) lists A, C and the possible intermediates B. Score A to C once, then A to each B and A through each B to C. Never restart a lost value on the second hop. In the [key](key.json) C gives the direct answer. Each B gives the answer at B and the surviving values at C. The columns of the key are always in semantic order. The supplied panel has 19 destinations and 57 field decisions. The fresh panels have 34 destinations and 102 field decisions. Repeated routes share reports and are dependent observations.

## Policy

The source package is for headerless CSV import with no terminal newline, expecting the final record to be kept and observing it dropped. Its log belongs to the source job attempt. Bind it to A only, applying the same checks there as on arrival. A mistaken source reading cannot silently relabel evidence.

| Field | Required agreement, in order |
| --- | --- |
| Input file | Repository and trigger |
| Row assertion | Input conditions and expected outcome |
| Failure excerpt | Assertion conditions, observed outcome, job identity and attempt |

Check prerequisites in that order. The first mismatch refuses (n). The first unknown withholds (u). Otherwise carry (y). A refusal or unknown persists on later hops. Even matching missing jobs supply no evidence. An unrelated export, a different repository or a header changes the trigger context. A swapped reading preserves only the input. A passing observation preserves the assertion too. A different job or a retry cannot inherit the log.

## Reader and scoring

Use the shared Ollama service with `qwen3:4b-instruct-2507-q4_K_M`, digest `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`. Send [the prefix](prompt.txt) followed by just the report, with JSON output, temperature zero, seed 11, 4096 context tokens, at most 128 generated tokens, no streaming and a 60 second keep-alive. Invalid replies become unknown readings. A request failure is an operational error. Stop, preserve completed outputs and never retry an observed reply. Respect the shared server checks.

Report exact readings against the reference and exact decisions against the key separately. Count correct transfers with the right value, missed transfers, false transfers, refusals, withheld decisions, accepted transfers with a reading error, and unexpected checker failures. Use actual output values and destination positions. Inspect errors by report. Record calls, output sizes and elapsed time, including what was timed. A small synthetic tie gives evidence for checked reuse only. Do not infer open-domain accuracy or a speed advantage.
