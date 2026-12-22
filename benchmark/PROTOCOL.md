# Frozen retrieval protocol

Which value, if any, can a stored delivery supply to a query? Run both tracking and receipt retrieval for every query. Compare the returned **value**, including its field kind, with a separately written answer key. A person can handle more than one parcel. A parcel can appear in more than one delivery. The same tracking number can therefore be correct for several source records.

## Split and inputs

* [Data](../bench-corpus.lang) contains 8 calibration sources with 12 queries and 16 test sources with 32 queries. No person occurs in both splits. The test bank has 24 answerable tracking requests and 16 answerable receipt requests.
* [Answers](../bench-gold.lang) are fixed separately. Neither the encoder nor the retrieval procedures take the key as input. Calibrate on the first bank only. Hold the second bank out of threshold selection.
* The experiment starts from **supplied roles and evidence**. Each mention must occur exactly once. This controls for extraction quality. Planned and cancelled requests can have role assignments without a completed event.
* [Embedding input](../bench-input.lang) uses frozen Nomic with `search_document: ` and `search_query: ` prefixes. Encode the sentence by itself and with the same roles and non-payload evidence the path method uses. Omit record IDs, answer values and labels. Each embedding is shared between both field requests.

## Decision rules

Use exact cosine over all sources in the same split. Round to billionths before comparison. Break ties by the earlier source in the file. Report the following rules for each field.

1. Choose the nearest sentence and transfer its value.
2. Choose the nearest annotated sentence and transfer its value.
3. For each encoding separately, accept the nearest value only when its score meets the calibrated minimum. Try each distinct calibration winner score and a reject-all cutoff of 1,000,000,001. Maximize correct decisions including correct refusals, then minimize false transfers, then prefer the higher cutoff.
4. Check the top annotated candidate with the field policy, without falling back to another candidate.
5. Scan all candidates with the field policy. Compare the decisions with and without fresh proof checking to isolate the cost of certificates. Treat conflicting eligible values as an error.

## Measures

* Coverage is all transfers divided by all requests. Recall is correct transfers divided by answerable requests.
* A false transfer is either the wrong value on an answerable request or any value on a request that should be refused. Report both components, plus false transfers per issued answer. Leave ratios with zero denominators undefined.
* Distinguish a missed answer from a correct refusal. Count each request once, including when multiple sources yield the same value.
* Report work counts and measured replay cost separately. Distinguish indexing, numerical search, policy checks and proof verification. Include the setup and exclusions of each timing. No training or weight editing.

These are small, constructed cases. Comparisons concern the fixed records and supplied evidence. A passing certificate checks the transformation under those assumptions. It cannot establish the truth of an event in the world.
