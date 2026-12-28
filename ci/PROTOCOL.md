# M5 protocol for CI attachments

Freeze the reader, comparison and [control expectations](#controls)
before generating attachments. The original Qwen study and its errors
are known. This is a single test of independent evidence on the same
synthetic GitHub bank, with no model calls, training, reranking,
additional writing or new embeddings.

## What the reader can see

1. Generate one JSON file per source link from the
   [run tables](../config/mappings.json) and
   [run assignments](../reuse/readings.json). Use the existing 24
   candidate links. Do not read requests, predictions or the manual key.
   Shuffle the observations by a fixed permutation, interleave runs
   and reuse opaque preview identifiers across runs and tickets.
   No mapping label, result or expected setting goes into the file.
2. The reader sees just the attachments and the source roster. Require
   the source in each file to match its link. Histories are separate
   entries in each local or remote list. A history names all its runs.
   Run names have meaning only inside that history. Preserve the
   original bound of two histories and two runs in each.
3. For each run require exactly one row at each combination of
   `preview.flag` or `render.flag` and Boolean false or true. Match
   preview identifiers exactly and require a bijection. A missing,
   duplicate, ambiguous, undeclared or unmatched observation invalidates
   the whole profile. No other run, history, profile or ticket can
   supply a row. An invalid source invalidates the attachment.
   Preserve empty and conflicting histories. Neither can authorize a
   release. Save the inferred evidence and freeze the checked terms
   before attaching the [16 requests](../reuse/requests.json).

## Controls

Use the same reader on separate small attachments. Require two sources
that reuse identifiers to recover opposite local directions. Include
a complete remote profile that disagrees with a local profile. Check
a conflict within a history, a conflict between histories, no histories
and an empty history alongside a complete one. Each must hold. Omit a
row even though its token occurs in another run, omit a declared run,
duplicate a row, use ambiguous tokens, leave one token unmatched,
and add an undeclared run. Each malformed profile must hold while its
valid remote counterpart survives. A wrong source must be rejected.
Check both starting settings for each profile.

## Decision rule

Use every [original first choice](../notes/predictions.json) for cosine,
ordinary lookup and checked transport. Measure the trace alone at the
same source and profile. For the second policy keep an original proposal
only when the trace supports the same flag and cache expectation. A hold
stays held. No replacement source or repaired assertion.

Freeze both outputs and proof cases before grading against the
[manual key](../reuse/expected.json). The combined policy must preserve
the same eight correct reuses for each evidence method and four for
cosine, introduce no new assertions and have no false releases. It must
reject unsupported controls. Compare the trace alone on all 48
candidates and the same selected sources. List correct checks lost to
requiring a model proposal. Prefer the trace alone on a tie. Stop
after this comparison, including on failure.

The attachments are synthetic observations derived from known run
facts. The test measures whether the evidence can be recovered and
reused. It cannot establish that a real CI system supplies complete
observations, that matching identifiers are trustworthy, or that
checked transport improves on an ordinary lookup.
