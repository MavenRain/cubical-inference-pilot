# Multi-hop evaluation protocol

This is a controlled intervention on the [identity bridge bank](../bridges/README.md). Keep the 48 source cards, 96 questions, role assignments, frozen Qwen transcript, 144 Nomic embeddings and retrieval width of four. Do no training, new sampling, threshold fitting or search over orderings. Report supplied roles and frozen Qwen replay separately. A single shortlist serves both fields. Use the full admitted catalog for the existing field dispute check.

## Primary registry

Each of the four groups repeats this design. Count registry entries visited, including the terminal, so one hop corresponds to the original direct registration. A shortcut is an additional assignment on a nonterminal entry. The graph has one successor per nonterminal and a maximum of four visits. Different issuer and code pairs may reuse local codes.

| Source suffix | Registry structure | Expected treatment |
|---|---|---|
| 01, 07 | Explicit parcel on card | Keep |
| 02 | Two entries, shortcut at root | Keep |
| 03, 09 | Three entries, shortcut at middle | Keep |
| 04 | Plausible shortcut, missing successor | Reject |
| 05 | Plausible shortcut and different terminal parcel | Reject |
| 06 | Plausible shortcut on a two-entry cycle | Reject |
| 08 | Two entries, no shortcut | Keep |
| 10 | Four entries, shortcuts at all three relays | Keep |
| 11 | Four entries, no shortcut | Keep |
| 12 | Two entries, shortcut at root | Keep as independent disputed-field evidence |

Use only parcel claims in the primary registry. Compare with the unchanged [answer key](../bridges/key.json) covering 64 tracking values, 36 receipts and 92 refusals.

1. Run the previous single-hop role-aware retriever on just the assignments at the source marks. This intentionally discards successors and hides downstream contradictions. It measures the effect of missing information. The single-hop format has no way to declare a continuation.
2. Run multi-hop role-aware lookup, frozen vector ranking, and guided vector retrieval. Apply the same identity gate in all three cases. A masked card can consume a vector slot.
3. Compare with an exhaustive scan of admitted sources. Score each query and field, including abstentions. Report correct values, missed answers, wrong values, false accepts and correct refusals. Run both compilers for every proposed transfer in the four bounded conditions. Count a supporting source once per query and field, including multiple witnesses.

## Field intervention

Repeat role-aware lookup with the same graph and three pairs of additional field confirmations per group. On 02 the root contradicts the terminal receipt value. On 03 the terminal contradicts the intermediate tracking number. On 09 the intermediate receipt has a different interval end. No confirmation may invent an answer. Only the affected field should disappear.

Relative to the primary key, withhold the receipts for questions 02 and 09 and the tracking numbers for 03 and 22 in every group. Question 22 already lacks an eligible receipt. This leaves 56 tracking values, 28 receipts and 108 refusals. Evaluate against a separate fixed key and check that each change is confined to its stated field.

## Checks before interpreting the results

Require replayable fixtures, exact checker receipts, matching query order and scores recomputed from the checked decisions. Test malformed registries, duplicates, wrong slips and record IDs, cycles, missing successors and excessive depth separately. Change a forwarded mark, parcel, tracking number, occurrence and square in generated examples. Each compiler must reject all five changes. These are related synthetic requests and support no estimate of accuracy on independent real-world data.

## Separate tie-order check

Added after the primary run, before running the sensitivity check. Reuse [all six earlier rotations](../bridges/README.md#what-if-the-ties-break-differently) including the original order. Only the first six cards of each group move. Their text is identical. Require an exact match of the embedding request bytes before reusing the matrix. With the primary registry, score role-aware lookup, plain vectors and guided retrieval on all six orders with both role inputs. Report each policy result and compare it with offset zero. No rotation selects the published order. These extra policy runs do not add to the dual verification counts.
