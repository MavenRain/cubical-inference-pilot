# Reproduce the column migration study

Use a clean checkout and the [pinned Errand build](../README.md#try-it-offline) at commit `2d780b6979a82f694330d180a5b9863e51c69ec1`. Put its `build/langc` and [Rzk 0.11.5](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) on `PATH`. Run from the repository root. There is no server, network or model dependency during replay.

```text
langc run migration-verify.lang verify
```

Expected output

```json
{"comparisons":8,"corruptionsRejected":4,"proofRuns":2}
```

[The driver](../migration-verify.lang) runs eight byte comparisons and checks the full proof suite with both `nbe` and `classic`. It then requires two specific type errors per checker. Missing executables, timeouts, parser errors and panics fail verification.

## Freeze order

1. [The issue, log observations, routes, key and encoded witnesses](https://github.com/MavenRain/cubical-inference-pilot/tree/1b0b5a6131805dad963d1f4adc3573ccd6a78bf3/migrations) preceded the payload definitions.
2. [The consumer, structured implementation and queries](https://github.com/MavenRain/cubical-inference-pilot/tree/b660b32215f2dc5fe153c209af91fc8eb040ad16/migrations) preceded the full measurement. Small development probes exercised both output formats. No measured result changed the fixtures or decision rule.
3. The first full run produced matching traces and matching position files. The Errand compiler accepted the scorer laws but refused native execution of a list of predicates. Applying those same predicates explicitly fixed JSON reporting. We reran the scorer on the saved trace and checked the reporting law. Later tests strengthened the equality and round-trip checks without changing the transfer operation.

## Inspect the eight comparisons

Each command writes its answer to standard output. The [saved declarations](saved.rzk) come from `logs.txt` alone. The [plan](plan.rzk) comes from `routes.txt` alone.

| Command | Expected file |
| --- | --- |
| `langc run migration-input.lang save` | `migrations/saved.rzk` |
| `langc run migration-route.lang plan` | `migrations/plan.rzk` |
| `langc run migration-run.lang nbe` | `migrations/trace.txt` |
| `langc run migration-run.lang classic` | `migrations/trace.txt` |
| `langc run migration-observe.lang structuredTrace` | `migrations/trace.txt` |
| `langc run migration-observe.lang grade` | `migrations/key.txt` |
| `langc run migration-baseline.lang baseline` | `migrations/key.txt` |
| `langc run migration-score.lang score` | `migrations/results.json` |

The [reader](../migration-observe.lang) removes progress prefixes from the two checker formats. It verifies query order, cardinality, constructor, position and literal. A malformed result or altered payload fails the run. The [scorer](../migration-score.lang) compares valid results against the key, counting wrong positions, missed transfers, false transfers and correct decisions. The baseline uses the same observations to compose ordinary column lookups. It shares the query order and formatting code with the Rzk arm.

The normalized [trace](trace.txt) contains 96 lines and 4,668 bytes. The [position key](key.txt) contains 24 lines and 396 bytes. Single wall-clock observations of the four trace and baseline commands were 1.16 s for `nbe`, 0.62 s for `classic`, 0.15 s for `structuredTrace` and 0.11 s for `baseline`. We used `/usr/bin/time -p` on a shared machine, including process startup and I/O. These single runs do not establish a performance difference.

## Inspect Rzk directly

The first command evaluates the [normal forms](https://rzk-lang.github.io/rzk/en/latest/reference/commands/compute.rzk/) using only seven Rzk files. The second checks the proofs separately. Change `nbe` to `classic` for the other checker.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/saved.rzk migrations/chart.rzk migrations/lift.rzk migrations/compose.rzk migrations/assertions.rzk migrations/plan.rzk
rzk typecheck --checker nbe migrations/view.rzk migrations/view-laws.rzk migrations/saved.rzk migrations/chart.rzk migrations/chart-laws.rzk migrations/lift.rzk migrations/lift-laws.rzk migrations/determinacy.rzk migrations/compose.rzk migrations/compose-laws.rzk migrations/assertions.rzk migrations/separation.rzk
```

Both must succeed. These two controls must fail with type errors at `wrong-position` and `wrong-link` respectively.

```text
rzk typecheck --checker nbe migrations/view.rzk migrations/saved.rzk migrations/chart.rzk migrations/lift.rzk migrations/assertions.rzk migrations/wrong-position.rzk.fail
rzk typecheck --checker nbe migrations/view.rzk migrations/saved.rzk migrations/chart.rzk migrations/lift.rzk migrations/assertions.rzk migrations/wrong-link.rzk.fail
```

During development the default checker panicked on one formulation of the separation proof. The final [proof](separation.rzk) needs only the two individual agreements that any successful predictor would have to satisfy. Both checkers accept it. A checker failure was never counted as a rejection of a bad migration.

## Check the Errand laws

```text
langc check --json migration-input-laws.lang
langc check --json migration-route-laws.lang
langc check --json migration-baseline-laws.lang
langc check --json migration-observe-laws.lang
langc check --json migration-run-laws.lang
langc check --json migration-score-laws.lang
langc check --json migration-verify-laws.lang
```

Require `ok` and equal parsed and typed counts. The compiler counts these guest `Path` definitions under `counts.typed`. Tests include reordered or partial input, inconsistent joins, unsupported names, swapped payloads, incomplete traces and mixed scoring errors.
