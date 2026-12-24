# M4 experiment plan

Does comparing dependent transports **before** the first cutoff recover fields that ordinary structured retrieval misses? The comparison is on an existing synthetic benchmark. Its four-slot results are public. This is a new budget and an ablation on familiar data, not a held-out test.

## Frozen inputs

Use [the M3 revision](https://github.com/MavenRain/cubical-inference-pilot/tree/f2ca33abade66ca88c9a469db2b70f74ab1fee7d) and check [the input hashes](inputs.sha256) from the repository root with `shasum -a 256 -c ranking/inputs.sha256`. Use the original order of all 48 cards, 96 queries and both fields per query. Keep the same sealed Nomic cosine matrix, represented in signed billionths. Never sort by card ID.

1. Start with [supplied roles](../bridges/labeled.json) and the [full branching registry](../branches/registry.json). This is the primary comparison.
2. Repeat with the [second-branch intervention](../branches/field-registry.json) to test field-specific disagreement. Only the registry and answer key change.
3. Repeat both conditions with [blind queries](../bridges/blind.json) and [saved Qwen roles](../bridges/qwen.json). Do not repair a missing binding. Preserve the vector choice for measuring source recall in that case and withhold the transfer in every arm.

The registries each contain 156 rows. A source can be direct, resolved through a family of paths or unresolved. A missing branch, cycle or divergent parcel prevents a usable family. All branches matter, including shortcuts before a split and distinct prefixes through a join. See [the original cases](../branches/PROTOCOL.md). No training, new inference, score fitting, catalog rotation or extra retrieval evidence.

## Four rankings

Every request has **one slot**. Score all 48 candidates for each field. Prefer true to false, larger cosine to smaller, then the earlier card in the frozen catalog. Never refill the slot after a refusal.

| Arm | Descending priorities before the catalog tie break |
| --- | --- |
| Vector | Cosine |
| Structured | Graph eligibility, cosine |
| Path | Local transport agreement, graph eligibility, cosine |
| Path off | Graph eligibility, cosine, after doing the same path work as Path |

**Graph eligibility** uses ordinary record comparisons. Require compatible roles, an available value, the parcel key and, for a receipt, the completed event with its exact interval. Use the full graph with all confirmations and the catalog-wide dispute index. A disputed value cannot become eligible by hiding a different card outside the slot. This is deliberately a strong baseline.

**Local transport agreement** asks whether this source can carry this field to this query, independently of competing cards. Resolve the source identity, retain the original offered value before branch-specific masks, and try the source-to-query match. Construct a typed witness for each such proposal before taking the maximum, including losing candidates and contenders under a catalog dispute. Direct sources use the direct field witness. On a resolved family, compose the assignments, lift to the field and compare the complete routes and distinct shortcuts against the same endpoints. Check the resulting Errand terms. A conflicting endpoint cannot supply a positive bit. A broken checker or an unexplained failure invalidates the run. Path off disables only the bit used for ranking.

Every arm applies the same final checks to the selected card alone, including the full-catalog veto. Check every positive final transfer with both Errand and Rzk. Labels, expected sources and previous predictions must stay outside retrieval.

## Scoring and decision

The independent value keys are [primary](../bridges/key.json) and [intervention](../routes/field-key.json), defined in [bridge-gold](../bridge-gold.lang) and [route-gold](../route-gold.lang). There are 100 and 84 answerable fields respectively. Use [the source key](../ranking-key.lang) only on those fields. Within each group, questions 01 and 12 allow either card 01 or 12 for the undisputed field. Questions 02, 03 and 07 through 11 use the like-numbered card. Questions 13 through 18 use 11, question 22 uses 03 and question 24 uses 07. Other requests have no answer. The intervention can remove a value without adding an alternative source.

- Candidate recall at one counts selections in the allowed set on answerable fields, even if the subsequent decision abstains.
- A correct transfer requires the expected value and an allowed source. Count every other grant as false. Split abstentions into missed answers and correct refusals. Name source changes by query and field, including changes on unanswerable requests.
- Count ranking work, attempted path checks including losers and final checks. Measure elapsed cost separately from deterministic scores and state the measurement boundary.
- Compare Path with Structured and Path off at the same budget. An improvement requires more correct transfers without more false ones. Report even a tie or a loss. Check that disabling the bit reproduces Structured. Separate a path effect from a gain over cosine that structured matching already explains.

A proof checks consistency under a reading. It cannot certify that the reading is faithful or that the annotated source is the right one.
