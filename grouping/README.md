# Retrieval under certified changes of grouping

One source can be returned four times because its route was written four ways. In this experiment, proof checking determines which presentations can share a result. The frozen embedding still determines the score.

**In each of three synthetic banks, 60 of 96 queries had the right ordered top four before grouping. All 96 matched after grouping.** The reference has one entry per distinct history. The original frozen bank has one per source. Those two targets differ in the paired experiment.

## Try it offline

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Run from the repository root. No model server or training is required.

```sh
langc run grouping.lang search grouping/example.json
langc run grouping.lang search grouping/paired.json
langc run grouping.lang benchmark
```

The proof commands run locally and can take several minutes. You can also inspect the saved [single-history result](result.json), [paired result](paired-result.json), [compact study](study.json) and [full per-query audit](audit.json).

### One source, two histories

Query Q-A11 gives S-A11 a cosine score of 945770496 in billionths. Every presentation of that card inherits exactly that score. Here are the top four in the two example searches.

| Search | First | Second | Third | Fourth |
|---|---|---|---|---|
| [Mixed presentations](example.json), expanded | S-A11/three | S-A11/three | S-A11/three | S-A11/three |
| Mixed presentations, grouped | S-A11/three | S-A10 | S-A07 | S-A09 |
| [Both histories](paired.json), grouped | S-A11/three | S-A11/four | S-A10 | S-A07 |

The first route in the shorter history goes through D-A11 and X-A11 to Z-A11. The longer one also visits G-A11. The relay X-A11 → G-A11 has permutation `abc`. It preserves the field order while changing the registered location. Both histories reach Z-A11 with order `cab` and carry the same underlying card.

Try replacing that relay with a pause.

```sh
langc run grouping.lang search grouping/forged.json
```

This [request](forged.json) contains one valid presentation and one forgery. The whole request fails with exit code 3, reason `uncertified-presentation` on standard error and empty standard output.

## Measured results

The [bank generator](../group-bank.lang) uses S-A11, S-B11, S-C11 and S-D11 from the same 48 sources used in [branching retrieval](../branches/README.md). The other 44 sources keep one entry each. Each selected source has four branches per history. Three handoffs give two ordinary groupings and four single-pause forms per branch. Four handoffs give five ordinary groupings and six single-pause forms. The benchmark varies all four branches together, taking six or eleven presentations per history. The search command also accepts mixtures across branches.

| Bank | Expanded entries | Reference entries | Grouped entries | Pairs merged correctly | Pairs kept separate correctly | False merges using source ID alone |
|---|---:|---:|---:|---:|---:|---:|
| Three handoffs | 68 | 48 | 48 | 60 | 2,218 | 0 |
| Four handoffs | 88 | 48 | 48 | 220 | 3,608 | 0 |
| Both histories | 112 | 52 | 52 | 280 | 5,936 | 264 |

The certified grouping had **zero false merges and zero false splits** in all three banks. The census counts unordered pairs of input entries. For example, the paired bank has four sources with six presentations of one history and eleven of the other. Grouping by source ID merges 4 × 6 × 11 cross-history pairs incorrectly. The expected labels come from the construction of the bank. The grouping key uses the card and checked journey.

### Ranking and evidence

Each cell counts queries whose ordered prefix is an exact match, including the integer scores. Each comparison uses the same 96 queries. The first two rows hold separately in all three banks.

| Comparison | Top 1 | Top 2 | Top 3 | Top 4 |
|---|---:|---:|---:|---:|
| Expanded vs. one per history | 96 | 68 | 64 | 60 |
| Grouped vs. one per history | 96 | 96 | 96 | 96 |
| One per history vs. frozen sources, either single history | 96 | 96 | 96 | 96 |
| One per history vs. frozen sources, both histories | 96 | 68 | 64 | 60 |

Before grouping, 36 shortlists had a repeated history, consuming 96 extra slots out of 384 in each bank. Grouping removed all of those repetitions. In the paired bank, 36 shortlists still contain two distinct histories of a source. This displaces one other source in each of those lists. The last two rows compare source IDs after stripping the history label.

The evidence policy runs twice, once with supplied role assignments and once with [recorded Qwen assignments](../bridges/qwen.json). The following counts compare the expanded lists with the reference in **each** bank.

| Role assignments | Tracking evidence changed | Receipt evidence changed | Status or value changed |
|---|---:|---:|---:|
| Supplied | 28 / 96 | 8 / 96 | 0 / 192 |
| Qwen replay | 24 / 96 | 8 / 96 | 0 / 192 |

After grouping, all evidence matched the corresponding history reference under both role assignments. For example, Q-A11 still returns T-A07 and R-A11, but the first example now cites S-A11 once instead of four times. A decision counts the field status and value. Evidence also includes the ordered hits and their transfer records. These results measure stability on synthetic inputs. They show no gain in answer accuracy.

### Proof volume

Across eight families and 32 branches the two proof commands emitted **9,435,932 bytes**. The manifest counts both complete JSON bundle lines per family, including UTF-8 source text, reports, repeated support code and trailing newlines. This excludes the separate context check and process overhead. The same checked families serve every query and all three scenarios in a benchmark run.

## Reproduce the checks

```sh
langc check --json group-context.lang
langc check --json group-context-laws.lang
langc check --json group-proof-laws.lang
langc check --json group-catalog-laws.lang
langc check --json group-rank-laws.lang
langc check --json group-frozen-laws.lang
langc run group-frozen.lang audit
langc run grouping.lang benchmark --queries
langc run group-oracle.lang check three grouping/audit.json
langc run group-oracle.lang check four grouping/audit.json
langc run group-oracle.lang check paired grouping/audit.json
langc run group-full-scan.lang check
```

The frozen replay checks 48 sources and 96 queries. The three ranking replays should each return `"confirmed":96`. The [full scan](../group-full-scan.lang) regenerates the certificates, inserts every candidate and checks all four positions in all three views. It should print `{"four":96,"paired":96,"three":96}`. See the [protocol](PROTOCOL.md) for how to submit a new presentation, inspect its proof inputs and interpret the comparisons.

```sh
langc run group-tests.lang checks
langc run group-tests.lang snapshots
langc run group-tests.lang benchmark
langc run group-tests.lang oracle
langc run group-controls.lang inputs
langc run group-controls.lang reports
langc run group-controls.lang stress
```

The seven suites contain 40 runtime checks. They cover exact regeneration, malformed requests, changed proof metadata, a single changed score, missing evidence, branch substitutions and forged pauses. The largest case gives each of the eight histories 32 presentations. It checks all 44,850 pairs of the resulting 300 entries and retains 52 histories.

## Next experiment

**Rank distinct sources and return their checked histories together.** In the paired bank, preserving both histories still changes the top four sources for 36 queries. Give each source one ranking slot and attach every distinct checked history to it. Measure how often the original four sources return, how many histories survive and whether conflicting evidence or a hit at the cutoff changes a field decision.
