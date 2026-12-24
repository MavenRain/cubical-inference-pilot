# M4. Does a checked path improve the first choice?

**On this bank, no.** Structured matching recovered 20 transfers missed by cosine in the primary supplied-role run. Checking local transports before the cutoff selected exactly the same sources as structured matching across all four conditions. Turning off the path preference also left every source and decision unchanged.

[Replay the study](REPLAY.md) · [Frozen protocol](PROTOCOL.md) · [Scoring key](../ranking-key.lang) · [Roadmap](../ROADMAP.md#current-experiment)

## One slot per field

Each run uses the same 48 delivery cards and 96 questions. Rank every card for tracking and again for receipt. Take just the first card for each field. A refusal leaves the slot empty. Every arm applies the same final checks, including the catalog-wide dispute veto. Every positive transfer must pass both Errand and Rzk.

- **Vector** uses only frozen Nomic cosine to pick the card.
- **Structured** first prefers cards eligible under the complete graph, including roles, field availability, keys, event status, intervals, branch confirmations and disputes. Cosine breaks ties.
- **Path** first prefers a successful local transport, then applies the structured priorities. The compiler checks proposals before any winner is chosen, including those that lose.
- **Path off** constructs and checks the same proposals as Path but ignores their verdicts while ranking.

Every ranking breaks any remaining ties in original catalog order. The [input manifest](inputs.sha256), source key and plan were [committed before measurement](https://github.com/MavenRain/cubical-inference-pilot/tree/6734d488b7c013682784dbe16bc4eb60abb27b83/ranking). The bank is synthetic, with four repetitions of a common pattern and earlier results at another budget. It cannot estimate generalization to new text. There was no training, live model call or score fitting.

## Measurements

Each cell links to all 192 requests and gives **source hits / correct transfers / abstentions**. Candidate recall at one is the number of hits divided by the answerable count. A correct transfer needs both an allowed source and the right value. All 16 runs had **zero false transfers**. Each primary run correctly refused 92 requests. Each changed run correctly refused 108. The remaining abstentions are missed answers.

| Registry | Roles | Answerable | Vector | Structured | Path | Path off |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [Primary](primary-supplied.json) | Supplied | 100 | [80 / 80 / 112](primary-supplied-vector.json) | [100 / 100 / 92](primary-supplied-structured.json) | [100 / 100 / 92](primary-supplied-path.json) | [100 / 100 / 92](primary-supplied-off.json) |
| [Changed](field-supplied.json) | Supplied | 84 | [76 / 76 / 116](field-supplied-vector.json) | [84 / 84 / 108](field-supplied-structured.json) | [84 / 84 / 108](field-supplied-path.json) | [84 / 84 / 108](field-supplied-off.json) |
| [Primary](primary-qwen.json) | Frozen Qwen | 100 | [80 / 76 / 116](primary-qwen-vector.json) | [99 / 95 / 97](primary-qwen-structured.json) | [99 / 95 / 97](primary-qwen-path.json) | [99 / 95 / 97](primary-qwen-off.json) |
| [Changed](field-qwen.json) | Frozen Qwen | 84 | [76 / 72 / 120](field-qwen-vector.json) | [84 / 80 / 112](field-qwen-structured.json) | [84 / 80 / 112](field-qwen-path.json) | [84 / 80 / 112](field-qwen-off.json) |

### Which choices changed?

For each group A through D, switching from Vector to Structured moved questions 02 and 03 from card 12 to their like-numbered cards for both fields. Tracking on question 22 moved from card 01 to 03. These 20 changes all recovered answers. With Qwen, the same changes occurred except on `Q-D22`, giving 19 recoveries. Under the [second-branch changes](../branches/README.md#change-one-branch), only tracking on 02 and receipt on 03 changed per group, eight recoveries in each run. Each comparison file lists the exact IDs, fields and values in `vectorToStructured.sourceChanges`.

The [saved Qwen readings](../bridges/qwen.json) left eight questions unbound, covering 16 requests. We keep the cosine choice to measure recall and decline the transfer. In the primary run, `Q-A16`, `Q-B16`, `Q-C15` and `Q-D15` all chose the intended tracking source but lacked a binding. `Q-D22` also missed its source. The changed key removes that last tracking answer. This is how Path can achieve 84/84 candidate recall with only 80 correct transfers.

### Three decisions to inspect

1. **A better match.** For `Q-A02`, card `S-A12` has cosine 0.935227861 versus 0.925791141 for `S-A02`. The closer card fails the field match. Structured and Path both select `S-A02` and transfer [receipt R-A02](Q-A02-primary-receipt.json).
2. **A field-specific conflict.** Change the second branch's receipt. The original offer still reaches the path checker, which rejects that endpoint. The structured mask also blocks the receipt. Both rankers fall back to the best cosine among ineligible cards and refuse. [Tracking T-A02](Q-A02-field-tracking.json) still transfers. On `Q-A09`, changing the interval end by one second blocks the receipt even though the source stays the same.
3. **A catalog dispute.** On `Q-A01`, both `S-A01` and `S-A12` support local receipt transports. The values disagree. Both attempts are recorded, and the global veto withholds the receipt even with only one slot.

## Work before the cutoff

Every run considers 9,216 card and field pairs. Vector and Structured make no preselection proof checks. Each row below applies separately to Path and Path off. Their per-request trial records matched exactly. A loser is any checked card other than the selected one. A contradiction can also be a loser. Bytes count the complete generated Errand inputs, including repeated definitions.

| Registry and roles | Proposals | Losers | Contradictions | Routes | Shortcuts | Bytes | Final dual checks |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Primary, supplied | 124 | 16 | 0 | 292 | 48 | 3,946,540 | 100 |
| Changed, supplied | 124 | 28 | 16 | 292 | 48 | 3,946,540 | 84 |
| Primary, Qwen | 119 | 16 | 0 | 274 | 46 | 3,767,237 | 95 |
| Changed, Qwen | 119 | 27 | 15 | 274 | 46 | 3,767,237 | 80 |

A direct check counts as one route. Each final dual check is one field transfer validated by both checkers, which may process several transfers in a batch. See a [four-route receipt](Q-A11-primary-receipt.json), [two routes and three shortcuts](Q-A10-primary-qwen-receipt.json) and [a receipt that survives a tracking conflict](Q-A03-field-qwen-receipt.json).

### Elapsed seconds

| Registry and roles | Vector | Structured | Path | Path off |
| --- | ---: | ---: | ---: | ---: |
| Primary, supplied | 114.68 | 168.14 | 300.19 | 226.97 |
| Changed, supplied | 125.08 | 134.85 | 220.57 | 167.31 |
| Primary, Qwen | 83.28 | 134.28 | 200.71 | 116.70 |
| Changed, Qwen | 73.93 | 120.98 | 112.88 | 131.98 |

[One wall and CPU measurement per run](times.csv) on arm64 macOS 26.4, using `/usr/bin/time -p` around the [search command](REPLAY.md#run-one-ranking). The timer includes compiler startup, eight workers, repeated input and cache verification, preselection and final proof checks, and JSON output. It excludes earlier model calls, scoring and proof export. The rankings ran one at a time alongside other local work. In the last row, even Path and Path off with identical trial records differ by 19 seconds. Use the deterministic counts above to compare work. These timings cannot establish a speed advantage.

## What the tie means

[The selector laws](../ranking-equivalence.lang) separate three claims.

- **Ablation.** On the same candidate list, disabling the path bit gives exactly the structured selector.
- **Agreement.** When eligibility and local support coincide, the pairwise comparisons make the same choice for arbitrary signed scores. This covers confirmed support, absence and contradiction.
- **An eligible card against a vetoed card.** In either catalog order, an eligible card with a confirmed transport beats an ineligible card at any scores. This holds even when the ineligible card also has a local proof. Structured makes the same choice without trials.

When both cards are ineligible, a [checked counterexample](../ranking-equivalence.lang) shows that local success can change the selected source. The veto still blocks the transfer. These are conditional statements about the selector. The measured tie concerns the first choices and decisions in this bank. We did not measure the order of the other 47 cards.

**Decision.** Keep the structured first choice for this task and check accepted transfers. Local proof construction provides inspectable evidence, but it added no correct transfers here. With supplied roles, Structured already reached the ceiling. With the frozen readings, the remaining losses came from unbound roles. A proof establishes consistency with a reading, which may itself be wrong. [M5](../ROADMAP.md#current-experiment) tests whether a bounded part of the external computation can run alongside the frozen model.
