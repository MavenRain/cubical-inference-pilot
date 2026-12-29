# Can a saved migration carry a two-call regression test?

**Yes, for the two constant settings.** The same flag substitution fails
when the old flag goes from on to off. Both previews still show the
right text, but the second call reuses a cached result when the test
requires a rebuild. A maintainer checking only the rendered page would
miss this regression.

We reused [one frozen attachment](../fresh/attachments/j1-b.json) from
the [GitHub issue study](../fresh/README.md). The two remote histories
for `j1/b` agree that `preview.flag` off maps to `render.flag` on, and
on maps to off. The [recorder](../fresh-monitor.lang) compared opaque
IDs for the second preview at a **fixed** setting. It did not observe
a switch or report what remained in memory after the first preview.

## Results

Each test starts with an empty cache and makes two calls on the same
two-line input. All four old tests passed. Every executed preview
returned the expected markup. Every first call rebuilt.

| Old flags | Substituted flags | Old second call | New second call | Scoped lookup | Checked transport |
| --- | --- | --- | --- | --- | --- |
| off, off | on, on | reused | reused | release | release |
| off, on | on, off | rebuilt | rebuilt | hold | hold |
| on, off | off, on | rebuilt | **reused** | hold | hold |
| on, on | off, off | rebuilt | rebuilt | release | release |

The new results in the two switch rows come from direct substitution.
A hold never runs a destination test. The [proposals](proposals.json)
and [execution traces](traces.json) use false for off, true for on and
null for a hold in a method column. For these frozen mappings,
`supported` records whether both schedules stay within the constant-flag
scope. `matched` records whether the source and destination agree on
both calls and satisfy their assertions.

| Method | Releases | Holds | Outside observed scope | Execution mismatches |
| --- | ---: | ---: | ---: | ---: |
| Direct substitution | 4 | 0 | 2 | 1 |
| Ordinary scoped lookup | 2 | 2 | 0 | 0 |
| Checked transport | 2 | 2 | 0 | 0 |

[Machine-readable scores](results.json) · [Protocol](PROTOCOL.md) · [Replay](REPLAY.md)

## Why one switch fails

In the [old program](../fresh-preview.lang), on means bypass. The
first call rebuilds without saving a result. Turning bypass off leaves
the next call looking at an empty cache, so it rebuilds.

In the new program, off forces a rebuild **and saves the result**.
Turning memoization on lets the second call reuse that entry. The
[traces](traces.json) record the cache after the first call for this
diagnosis. That state was unavailable when the methods made decisions.

In the other direction, old off and new on both save the first result.
The second call forces a rebuild on both sides. This agreement was
outside the recorder's coverage. It earns no additional release.

## What the proof buys

The new payload is the old test's **ordered pair of cache assertions**.
The input and expected markup are shared fixture values. The author
supplied all four old tests before execution, including the two switches.

1. [Errand](../cache-transfer.lang) decodes the remote runs. Ordinary
   lookup checks agreement and tests whether the two old flags coincide.
   Direct substitution maps the two positions independently.
2. The [proof generator](../cache-propose.lang) emits both observed comparison
   grids with their [CI correspondences](../ci/witness.rzk). Rzk computes
   a destination for each [test](tests.rzk) using the existing
   [dependent edges](../config/transport.rzk). A [released test](scope.rzk)
   contains equality of the old flags, a single destination for both calls,
   proof of payload preservation and proof that these histories produced
   that destination. The [laws](scope-laws.rzk) force both switches to
   hold for arbitrary histories and payloads.
3. The [executor](../cache-run.lang) and [scorer](../cache-report.lang)
   check both calls against the frozen tests. They compare the rendered
   text and cache event on each call. The final cache and any third call
   are outside the assertion.

The proof makes the scope explicit. Ordinary scoped lookup made the
same decisions. This example gives no evidence of a retrieval or
accuracy advantage for path transport. The proof does not establish
that the CI trace describes the programs correctly. The separate runs
check one synthetic issue, one input and one pair of implementations.
No additional language model calls, rankings or attachment searches
were used.

The [follow-up comparison](../cache-state/README.md) used one-call
observations to distinguish two workers with identical constant tests.
Ordinary and typed composition both recovered three valid switches.
