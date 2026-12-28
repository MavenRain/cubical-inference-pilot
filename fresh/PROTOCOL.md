# Prospective M5 comparison

## Decision before any rankings

Keep the [two fixed search policies](../scan/PROTOCOL.md). Compare
once on eight new synthetic upgrade reports, eight archive tickets,
three sources per upgrade and two requests per upgrade. A request
asks for one check on the second preview of an unchanged input, on
either a local machine or a remote worker. The earlier search bank
is excluded. Archive letters are slots in this bank only.

A correct release names a source in the pool and matches its supported
flag and cache outcome. A hold is correct when no source can justify a
check. Count every other hold as a miss and every incorrect release as
a false release. Require zero false releases at both limits, retention
of every earlier correct reuse by request ID, and no unseen evidence.
Failure rules out adoption. At two reads, prefer more correct reuses
at equal or lower read cost, or equal reuses at lower cost. An exact
tie favors cosine. If a gain requires more reads, report a tradeoff.
No prompt changes, retries to improve a reading or post hoc changes
to pools, labels or rules.

## Independent reference

Run the [two preview implementations](../fresh-preview.lang) on a cold
cache and again with the first call's cache. Run every old and new
setting, even when a monitor omits a row. The direct comparison sees
rendered output and cache events on both calls. Require a unique
matching new setting for each old setting and agreement over every
run and history. Check coverage separately. No histories, an empty
history, a dropped observation or disagreement requires a hold.
An empty recording cannot acquire a label from another source or
from the other machine.

Seal a reference for both old settings before ranking. Prepare the
16 requested old settings separately before reading comments.
Their file has SHA-256
`aa4708dc1b7a0677f8a6ced9d7eb90610cff61596df07f6e12e8017137adae0d`. Use
the actual old cache outcome for each request. Keep the chosen
settings and expectations out of all reader inputs until its replies,
profiles and Rzk histories are frozen. Seal the selected key before
ranking and exclude reference files and fixture code from prediction.

The recorder runs the preview implementations separately and writes
four observations per complete run, with one deliberate omission in
each incomplete run. Only opaque preview identifiers scoped to that
run enter the CI reader. It receives no mapping, request answer or
reference label. The reference and recorder share only the executable
fixture and run plan. The two checks can therefore
share a fixture bug. Keep the reference independent of observation
matching, proposal extraction and the transport implementation.

## Frozen inputs and order

1. Freeze the pools, run plans, writing facts and [original reader
   prompt](../notes/prompt.txt). Keep reports and comments independent
   of rankings. Retain the first wording for each item. Give the
   writer only shuffled facts and a brief.
2. Use the [original model request](../notes-reader.lang). One comment
   per call to `qwen3:4b-instruct-2507-q4_K_M`, JSON mode, temperature
   zero, seed 11, context 4096, output limit 448. Keep the first
   attempt for each of 24 comments. A failed attempt supplies no
   reading. Keep the model blind to ticket labels, paired reports,
   requests and executions. Freeze the decoded readings.
3. Embed the eight archive reports and eight upgrade reports once in a
   single batch with `nomic-embed-text:latest` and the [same prefixes](../reuse-bank.lang).
   Record calls and elapsed time for the two models separately. Timing
   includes service overhead and any loading within a measured call.
4. Introduce the late requests. Compute the original checked proposals
   and cross-check ordinary lookup. Cosine ranks by descending saved
   similarity. The model order puts candidates with a proposed assertion
   first. Ties use cosine, then original pool position. Freeze both full
   permutations before opening any attachment for search.
5. Use the [existing CI reader](../ci-read.lang) on one selected source
   and profile at a time. A checked hold alone allows opening the second
   attachment. Stop on success or after two holds. Count each visit,
   including repeated opens across requests. The two-read total includes
   the first visit once. Model costs, replay and grading are separate.
6. Freeze evidence, proof computations, logs and both limits' results
   before grading. Replay each request with only its inspected files.
   Score once, record the decision and reassess M5.
