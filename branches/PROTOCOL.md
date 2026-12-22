# Branching retrieval protocol

Use the [existing delivery bank](../bridges/README.md) with 48 source cards, 96 queries and 192 requested fields. Keep the original catalog order, both sets of query roles, sealed Nomic scores and shared shortlist of four. No training or new inference. The only new evidence is a synthetic registry.

## Primary comparison

Each group has two direct cards and ten labelled cards. Give every labelled card a valid first route. The second route can agree, end elsewhere, merge or fail. Maximal depth stays at four entries, including the terminal. Visit every branch. A claim before a split counts once. After a merge count each distinct prefix that reaches a claim.

| Suffix | Graph shape | Expected decision |
|---|---|---|
| 01, 07 | Explicit parcel | Keep |
| 02 | Two different terminals, one parcel | Keep |
| 03 | Two relays joining at one terminal, with claims on both relays | Keep |
| 04 | One missing terminal | Reject |
| 05 | Different terminal parcels | Reject |
| 06 | Second relay points to the source | Reject |
| 08 | One hop before a split, shared terminal | Keep |
| 09 | Two disjoint paths of three entries | Keep |
| 10 | Shortcut before the split and after the join | Keep |
| 11 | Two successive binary decisions and a common terminal | Keep four paths |
| 12 | Two different terminals, one parcel | Keep in the dispute index |

1. Project each relay to its first target and run the previous linear format through role-aware retrieval. This intervention removes evidence available only through the second target. An unreachable row cannot participate.
2. On the full graph run the role index, frozen vectors and guided vectors. Retain the full-catalog dispute check. Compare with an exhaustive scan.
3. Use the original [key](../bridges/key.json) with 64 tracking numbers, 36 receipts and 92 refusals. Report all wrong values, false accepts and abstentions. Compare individual predictions with the scan. Report all policies with supplied roles and with the frozen Qwen replay. Verify every proposed transfer in the bounded runs with Errand and Rzk.

## Perturb one branch

At each 02 change the second terminal's receipt value, at 03 the second relay's tracking number and at 09 the second endpoint's interval end by one second. Confirm the correct corresponding values on the first route. Keep all edges, parcels, source cards and queries fixed. Expect exactly the same unavailable fields as in the [earlier field intervention](../routes/field-key.json). Run the role index and the exhaustive reference against that key (56 tracking, 28 receipts, 108 refusals). Identify every change relative to the primary answers.

Check both successor orders, two distinct paths through a shared suffix, missing and cyclic secondary edges, duplicate targets, invalid marks, disagreements confined to one field and tampered proof boundaries. Require stable outputs under equivalent graph permutations.

## Proof size

Hold the query and parcel fixed at Q-A10. Vary the number of complete four-entry paths through the same three layers from one to two, four and eight. Measure the byte lengths of the exported, type-checked Errand and Rzk programs for each field. Include a final eight-path case with direct claims at every relay. Count supporting sources separately from proof comparisons. These are repeated synthetic observations, with no population inference.
