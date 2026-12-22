# Checked identity bridges

This follow-up to [evidence-guided retrieval](../evidence/README.md) fixes the design before collecting new model outputs. Ask whether sentence proposals recover verifiable evidence missed by a literal key lookup, and how much of the same gain a stronger metadata index can recover.

## Inputs and trust

Use four groups, each with twelve independent source records and 24 questions. Supply the catalog roles and public evidence. Give the query a canonical parcel key except in the missing-evidence control. A stored record has either a direct parcel or a local label. Linked records omit the canonical parcel entirely. An external manifest contains observations of the issuer, local code, slip, source ID and assigned parcel. It contains no tracking or receipt values.

Require exactly one row for the issuer and local code. Check the slip and source ID against that row. Reject a missing row, any duplicate key, a mismatched slip or a mismatched source. Do not use the query to choose among alternatives. The manifest is trusted as a statement of assignments. A path checks the consequence of such a statement. It cannot authenticate the issuer or establish physical truth.

Per group, use two direct records and ten local labels. Two labels reuse the same code under different issuers. Include an unregistered label, a conflicting registration and a bad slip or misattributed source. Add a linked record disputing one direct record on exactly one field. Split the disputes evenly between tracking and receipt. Five deliveries of a reusable container share a parcel, with different couriers and events. The fifth is beyond a four-record parcel prefix.

Include exact events, paraphrases, swapped roles, missing evidence, a different carrier, an alternative ambiguous assignment, a shifted time window, a different event, planned and cancelled events and tracking-only requests. Ask for both fields even if one lacks sufficient evidence. Define the answer table by case independently of the retriever and registry lookup.

## Candidate policies

All bounded policies share one list of up to four sources across both fields. Use catalog order to break ties. Never use field values or the answer table for selection.

1. **Direct** indexes only explicit parcels. Start with the first four matching records. Reserve one place for the first matching complete occurrence, following the previous experiment.
2. **Alias** uses the same index after admitting independently registered labels.
3. **Vector** takes the top four frozen Nomic text cosine scores over the entire raw catalog, rounded to billionths. An unverified record still consumes a slot when proposed.
4. **Guided** starts with vector ranking and reserves one place for the first alias-indexed exact occurrence, falling back to the first matching parcel record if needed.
5. **Roles** adds the participant roles to both alias index keys. This control uses bindings at selection time. It gives no candidates for unbound queries.

A reservation preserves an existing position, otherwise it keeps up to three earlier candidates and appends the reserved source. With no hit it leaves the base unchanged. Refuse unresolved identities under every method. Apply the same role, parcel, completed occurrence and catalog-wide conflict checks. A source outside the list can veto but cannot supply an answer. Compare against an unrestricted scan of all admitted sources. No retries with a wider budget.

## Evaluation

First use supplied roles. Then hide query roles and replay frozen Qwen proposals with the existing cyclic confirmation. Retain all 192 requests in the denominator. If the shared service cannot be used safely, report the deferred measurements. No training, tuning or weight edits.

Report correct transfers, incorrect values, false accepts, misses, correct refusals and participant binding errors. Record which requests change, especially for crowded parcels, ambiguous links and unavailable evidence. Measure candidate work, index, scoring and proof costs separately. Save frozen inputs for offline replay. For every accepted bounded source, check the dependent transfer in Errand and Rzk. For aliases, connect the recorded assignment to the index path in both programs. Exercise mismatched endpoints and malformed inputs. These examples make no claim about generalization to real traffic.
