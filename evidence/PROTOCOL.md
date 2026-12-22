# Evidence-guided retrieval protocol

The [four-candidate experiment](../hybrid/README.md) missed tied descriptions and repeated events. Fix this follow-up before collecting new vectors or Qwen replies. Use one budget for both fields, with no tuning on the observed ranks.

## Bank

Build four groups with fresh names. Each group has 12 sources and 24 queries. Five sources A to E share one description across distinct parcels. Five sources F to J describe separate occurrences for a reusable parcel. In two groups the last four occurrences share their wording. K reuses a bare parcel ID under another carrier with interchanged roles. L disagrees with B on exactly one field. Use two receipt disputes and two tracking disputes across the groups.

Include paraphrases, missing identifiers, unseen identifiers, carrier mismatches, swapped participants, changed events and time windows, planned and cancelled events, and a query with parcel evidence alone. Construct the reference values and refusals independently of the retrieval policies. Each of 96 queries requests tracking and receipt, including when the role model abstains.

## Candidate policies

Every bounded method returns at most four distinct sources per query. Use one shared ordering of the source catalog, with earlier records winning ties. No policy can inspect a reference value or the answer key when choosing candidates.

1. **Vector** keeps the four highest frozen Nomic cosine scores on sentence text alone, rounded to billionths. Reuse the previous prefixes and scorer.
2. **Parcel** takes the first four records under the exact pair of carrier and parcel ID. Missing and unseen keys give an empty list. No vector computation is required.
3. **Guided** reserves one slot for the first source under that parcel key. If it already appears, leave the vector list unchanged. Otherwise keep the top three and append the reserved source. With no key hit, use the original vector list. Record any displacement, gain or loss.
4. **Occurrence** is an additional metadata control. Start with the parcel list. Reserve one slot by the same rule for the first record matching the complete public occurrence, including parcel, event ID, exact window and completed status. Keep the parcel list if there is no such match. This control also runs without vectors.

Candidate selection ignores role labels. Use the same downstream role alignment, tracking and receipt policies, catalog-wide dispute veto and proof obligations for all four methods. Outside sources can veto transfers but never provide values. Compare against an independent exhaustive field scan without the veto index. No retry or fallback to a larger budget.

## Measurements

First supply both sets of roles. Then hide query roles and use the existing frozen Qwen proposal and cyclic confirmation on the query sentence. Leave catalog roles and all evidence fixed. Report extraction abstentions separately and keep every request in the denominator. If the shared service cannot be used safely, report the deferred measurement.

Report correct and false transfers, wrong values, transfers on negatives, misses and correct refusals by field. Give paired changes relative to the other policies and identify failures on ties, repeated parcels, missing and unseen keys. Separate proposal counts, index construction, lookup, scoring, field checks and proof cost. Check the emitted transfers with Errand and Rzk. Archive the synthetic inputs and model responses for offline replay. These are controlled examples, with no claim of generalization to natural traffic.
