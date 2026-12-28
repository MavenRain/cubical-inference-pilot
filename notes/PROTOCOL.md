# M5 protocol frozen before writing

Use one comparison against [M4](../reuse/README.md) at local base
`c90c63a`. Only the reading step is new. Keep the eight upgrades, eight
earlier tickets, three-source pools, embedding matrix, 16 late requests,
manual candidate key and first-choice policy. No training, new embeddings,
second attempts, prompt search or post-hoc adjustment.

## Inputs and order

1. Expand M4's [readings](../reuse/readings.json) using the original
   [tables](../config/mappings.json). Preserve local and remote scope,
   history order, run order, repeated runs, both columns and empty
   histories. Discard the arbitrary run names. Freeze the shuffled
   [link index](links.json), [writing facts](facts.txt),
   [reference readings](reference.json), [writer brief](brief.txt),
   [prompt](prompt.txt), reader, output contract, transfer and decision rule.
2. Use a fresh writer with no conversation history. Supply only the
   brief and shuffled facts for A through X. Retain the first wording
   for every link, including ambiguities. The writer does not see the
   code, example notes, prompt, pairings, requests or answer key. Freeze
   the 24 comments and generated requests before reading them with Qwen.
3. Send one comment at a time to the shared local
   `qwen3:4b-instruct-2507-q4_K_M` model (installed ID `0edcdef34593`).
   Use JSON mode, temperature 0, seed 11, context 4096 and output limit
   448. Only the prompt and one unlabelled comment enter the model.
   No ticket text, letter, other comment, reference or late request.
   Record each attempt in order. Count a timeout or incomplete generation
   as attempted, with no usable reading. If capture stops, preserve the
   prefix and continue only with unattempted IDs.
4. Freeze the first replies, decoded readings and generated Rzk histories
   before attaching the 16 requests. Isolate prediction from reference
   readings, the manual key, M4 predictions and original mapping files.
   Give both evidence methods the same inferred data. Apply the shared
   checked release to cosine as well. Save all three nominees, all
   candidate decisions and final predictions before scoring.

## Reading contract

The executable schema is [notes-reading.lang](../notes-reading.lang).
The response must be one object with exactly `local` and `remote` keys.
Each profile is null for explicit uncertainty, or a list of zero to two
histories. Each history is a list of zero to two runs. Each run must
have exactly the two Boolean fields `off` and `on`. A field gives the
new flag for that old setting. Require a bijection. Keep an empty
list of histories distinct from a history with no runs.

An invalid envelope invalidates both profiles. A malformed profile
invalidates that profile, including any apparently usable runs in it.
Keep invalidity, uncertainty and reported absence distinct in the archive.
Give an invalid or uncertain profile no histories at the proof boundary.
An empty history or disagreement within or across histories blocks release.
Repeated observations are retained. Slot names in generated terms
identify positions within each profile. They carry no M4 meanings.

## Scoring and stopping rule

* Compare every profile to the reference in order. Report exact matches,
  explicit uncertainty, invalid readings and well-formed mismatches.
  A harmless extra run still counts as a reading error. Measure both
  candidate methods against [all 48 manual labels](../reuse/expected.json).
* Reuse [M4 scoring](../reuse/PROTOCOL.md#score-and-stop). A correct
  release matches the manual label for the nominated ticket, including
  the flag and payload. Report missed reuses, correct holds, unsafe
  releases, selection errors, end-to-end transfer errors and all first
  choices. Show lost and gained reuses for each method versus its M4 run.
  Separate a wrong reading from a failure to transport according to
  that reading. An error can affect more than one count.
* For each evidence method require a gain on at least one request over
  cosine with the same inferred readings, no loss of a correct cosine
  reuse under either supplied or inferred readings and zero false
  releases. Count a path advantage only for at least one recovery
  over equally informed ordinary lookup with no lost reuse or false
  release. A tie gives no such evidence. Evaluate the [decision
  rule](../notes-decision.lang) once. Keep all cases and stop.

This measures the joint effect of independent wording and model
interpretation on a known synthetic bank. The reference records what
the writer was asked to say. Inspect wording discrepancies separately.
No reference check is permitted to repair predictions.
