# Can an issue supply a migration witness?

This is a small synthetic GitHub issue thread about an importer upgrade.
Treat each of its eight reproduction comments as a separate claim. Do
not pool rows across comments. Each paste has the same header `tag,tag`.
There are no column identifiers. The only candidate behaviors are the
two fixed permutations of the columns with row order fixed.

## Before either reader runs

Freeze [the fact cards](assignments.txt), [reports](reports.json),
[expected observations](reference.json), [transfer key](key.json) and
[one prompt](prompt.txt). The key names the destination of the **second**
source column, or `hold`. The new assertion and its literal will be
introduced only after freezing the witnesses from both readers.

A separate writing agent had only a formatting brief and the individual
synthetic reproduction facts. We asked the same writer to vary prose
placement and spacing after a first draft placed all rows on the same
four lines. This happened before freezing, with no reader output. We
checked the revised reports against the cards. The writer had no access
to the repository, comparison, extraction prompt or answer key. The CSV
layout and values are controlled. Only the surrounding wording and
spacing are independent.

## Read once, check, freeze, then transport

1. Read the same comments with a direct parser and frozen
   `qwen3:4b-instruct-2507-q4_K_M` (digest
   `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`).
   Send the prompt plus one numbered comment per request, with no ID,
   examples, reference or key. Use JSON mode, temperature 0, seed 11,
   4096 context tokens and 128 output tokens. Save the exact requests
   before generation. Keep every reply. No resampling, correction or
   parser fallback.
2. Each comment has one contiguous six-line block per heading. Expect the
   heading on its own line, an opening CSV fence, the header, two data
   rows and a closing fence. Rows contain two unquoted ASCII words
   separated by one comma. Either word can be empty. Use one-based
   source lines including blank lines. A cell span is the cited line
   plus the left or right field in the row. Expand each to zero-based
   half-open byte offsets within that original line, excluding the
   displayed number and separator. Preserve a missing field as a
   zero-width span. Require exact phase, row order, location and text
   for all eight cells before using a reading. Never infer from a
   partially correct extraction.
3. Require two distinct nonempty source values in opposite orders. Test
   each candidate against **both** pairs of rows. Derive a checked
   migration only if exactly one order agrees. Repeated values, row
   disagreement, omissions and changed values must all withhold.
   Freeze the complete witness set including refusals before defining
   the new assertion. Apply the same [checked action](../migrations/README.md)
   to both sets without returning to the text or model.
4. Compare with the independent key only in evaluation. Score exact raw
   literals and locations separately (64 cells and eight reports per
   reader). A malformed extraction earns no cell credit. Count full
   grounded reports as well. For each justified move, count a correct
   destination with the intact payload as a hit. Count every missed
   required move, including any wrong placement. Count every emitted
   wrong or unsupported placement as a false transfer. Count controls
   withheld separately, even when extraction fails.

Require both orders on all four supported cases, all four controls held
and zero false transfers. Report any extraction failure separately. If a
reader or evidence fails, show its smallest failing report by UTF-8 byte
length, breaking ties by ID, and stop without tuning on this set. A tie
with parsing supplies no evidence of an accuracy advantage. These probes
test consistency with a fixed permutation. They cannot establish what
an arbitrary importer does on unseen inputs.
