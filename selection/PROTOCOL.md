# Which two runs belong to the upgrade?

This M2 test uses one synthetic GitHub [issue](thread.md) with three
numbered CSV pastes. Append one [maintainer comment](comments.json)
at a time. Only that comment changes between versions. Freeze these
inputs, the [prompt](prompt.txt) and the [answer key](key.json) before
running either selector. The key is reserved for scoring.

The first and third pastes have identical contents. The second reverses
each row. All have the header `tag,tag`. Assume row order is fixed and
the upgrade is a single permutation of the columns. A plausible pair
from unrelated runs can satisfy every CSV constraint.

## Procedure

1. Parse each paste once. Require three distinct headings in order,
   exactly three fenced CSV blocks and the same header and two-row
   format as the [preceding study](../probes/PROTOCOL.md). Check each
   cell against the source line and field. Save the twelve values and
   their one-based lines and zero-based, half-open byte ranges. Share
   this catalog across both arms and all versions.
2. Compare a fixed selection of pastes 1 then 2 with frozen
   `qwen3:4b-instruct-2507-q4_K_M` (digest
   `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`).
   Use JSON mode, temperature 0, seed 11, 4096 context tokens and
   128 output tokens. Freeze the complete requests before generation.
   Send one isolated request per version in A, B, C order, without
   version ID, key, other comments, source coordinates or assertion.
   Keep the replies. No correction, retries, fallback or tuning.
3. Accept only a single JSON key `pair` with two distinct integer IDs
   from 1 through 3, old then upgraded, or an empty array to abstain.
   An invalid or unavailable reply withholds and receives no selection
   credit, including in the unresolved version. No key-based veto.
4. Use the existing [two-probe test](../probes/inference.rzk) on each
   selected pair. Require both rows to agree on exactly one permutation.
   Freeze each result including refusals and check each saved migration
   against its derivation. Only then introduce a fresh assertion on the
   second source column, with a value absent from the thread. Apply the
   [existing checked action](../migrations/lift.rzk) without access to
   the thread, model, selection or key.

## Scoring and stopping

Score exact ordered pairs on A and B and explicit abstention on C.
Report invalid readings separately. Score the two required placements,
misses, the required hold and false transfers. A wrong column counts
as a miss and a false transfer. Any placement on C is false. A correct
destination alone cannot earn pair credit. Report both arms.

Require two correct pairs, explicit abstention on C, two correct
placements with unchanged payload, a hold on C and zero false transfers.
If a selector fails, show its shortest failing version by UTF-8 byte
length, breaking ties by ID, and stop without changing the test. These
are three linked versions of one issue. They cannot establish general
accuracy or the behavior of a real importer.
