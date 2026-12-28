# Retrieval protocol, fixed before embedding

**Unit of evaluation.** A maintainer wants one executable cache assertion
for the second preview of an unchanged file after a flag migration. A
source ticket comes with a reusable harness for its input and renderer.
Every harness supports both local and remote execution. Moving a check
does not imply that the source and target have the same bug.

[Eight synthetic reports and eight synthetic upgrades](tickets.json)
form one deliberately constructed comparison. Each upgrade has a close
wording match in its fixed pool of three. The [supplied readings](readings.json)
are per upgrade, source and execution profile. They name histories in
[M3](../config/mappings.json) for `preview.flag` to `render.flag`. Same
run vocabulary, independent scope. An upgrade can use different adapters
for different renderers and workers. Profile names alone never imply
a polarity. A history with no runs, no histories, or disagreement
within or between histories blocks transport. Keep every case.

## Order of operations

1. Commit this protocol, typed bank, rendered tickets and pools, readings
   and exact embedding request. Use the shared Nomic Embed Text model
   (`nomic-embed-text:latest`, local ID `0a109f422b47`) once on the
   whole bank. Prefix earlier reports with `search_document: ` and
   upgrades with `search_query: `. Exclude keys, pools, readings and
   maintainer requests. No training, text edits or second attempt based
   on rankings.
2. Freeze the raw response, request and response digests and the cosine
   matrix before adding requests. Use the project's SQLite cosine calculation
   in signed billionths. Rows follow upgrade order, columns follow archive
   order. The matrix contains all pairs. Only fixed pool members may win.
3. Supply one late request per upgrade and profile, 16 in total. Each
   specifies an old setting and expected behavior. Prepare a separate
   manual key from the readings and requests, covering all three sources
   per request, before prediction. Give each usable source its own expected
   new setting and behavior. Record null for each unusable source.
4. In exports without the key, freeze the three sets of first choices
   and the results of the shared release check. Score only after those
   predictions are committed. Preserve rejected attempts as holds.

## One ranking rule per method

* Cosine takes the highest similarity in the pool. It sees no request or
  evidence. Reuse this choice for both requests.
* Ordinary mapping first prefers candidates for which direct table
  lookup on the requested profile and old setting gives one supported
  assertion. Apply M3's independent ordinary lookup.
* Checked transport first prefers candidates for which M3's checked
  transport of the same assertion along the same histories computes a
  release. Normalize the actual terms. Do not look up old predictions.

Break ties in eligibility by larger cosine, then by earlier position in
the fixed pool. With no eligible candidate, nominate the cosine winner.
**Only the nominated ticket** can release. Look up its checked result
for this request and return exactly that assertion or hold, with no
fallback, repair or change of nominee. Ordinary lookup and checked
transport produce their own eligibility tables before this shared step.

## Score and stop

A correct reuse requires a qualified source and its exact expected
assertion. A correct hold requires an unanswerable request and no release.
A miss is an answerable request with no release. Any release from an
unqualified source or with the wrong assertion is a false release.
Count selection errors (unqualified nominee on an answerable request)
separately from transfer errors (result differs from the nominee's
own key, including a hold on a qualified source). Report all changes of
first choice, including changes between the two profiles of one upgrade.

Count support for using the requested field only with at least one
recovery over cosine, no loss of a correct cosine reuse and zero false
releases. Apply the same bar against ordinary mapping for a path-specific
gain. Report ties. Stop after this bank. These are paired synthetic
comparisons with supplied readings, not a population accuracy estimate.
