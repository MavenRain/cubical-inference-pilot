# Encode once. Transport something new.

**A maintainer can reuse a failing input and its assertion without copying the failure log.** In this synthetic GitHub issue study, a retry of the same CI job is enough to make that distinction. With no job identity we withhold judgment about the log. A later comment linking the original job cannot restore a log that already failed a check.

We froze the supplied reports individually before introducing a regression test and its evidence at the source issue. We later reused the same operation on a fresh set of Qwen readings. Rzk computed the values at each destination over the Dedekind interval. Both implementations matched every expected decision. A [general proof about this construction](extent.rzk) shows exactly how far that goes. The destination depends only on the two endpoint layouts and the input, once the evidence policy has been accounted for.

[Protocol](PROTOCOL.md) · [Offline replay](REPLAY.md) · [Next test](../ROADMAP.md#current-experiment)

## One bug, three pieces of evidence

Issue A says that importing a headerless CSV drops the last record if the file ends without a newline. B is a possible duplicate. C is a maintainer comment that independently describes the same failure. See the [original three reports](https://github.com/MavenRain/cubical-inference-pilot/blob/554b8af4650668f2cffe69c56c763123a485dcc5/ROADMAP.md#current-experiment).

* **Input** is a two-record file containing `a`, a line feed and `b`. Reuse requires the same repository and trigger, including the operation, header convention and missing terminal newline.
* **Assertion** requires all that plus the same expectation. The importer should return both rows in order.
* **Excerpt** shows that only `a` appeared. It also needs the same observed failure and the exact CI job and attempt associated with that excerpt.

The direct route A to C carries all three values. Change only the intermediate report on the route through B and the following values survive both at B and on arrival at C.

| Intermediate report or evidence | Input | Assertion | Excerpt |
| --- | --- | --- | --- |
| Same failure and same job attempt | Carry | Carry | Carry |
| Different job or a retry | Carry | Carry | Refuse |
| Job identity missing | Carry | Carry | Withhold |
| Import kept both rows, as expected | Carry | Carry | Refuse |
| Expected a drop and observed both rows | Carry | Refuse | Refuse |
| Export, header row or another repository | Refuse | Refuse | Refuse |

The [key](key.json) lists these decisions in the order input, assertion, excerpt. `y` means carry, `n` means refuse and `u` means withhold. The [computed rows](supplied-path.txt) instead follow each ticket's own display order. For example, C shows the assertion first. The path through a different job D gives

```text
(grant Assertion (both a b), (grant Fixture (csv a lf b), deny Excerpt))
```

The score checks the payload and its position. It cannot accept the right number of grants with swapped rows or a log attributed to the wrong attempt.

## Results

| Panel | Implementation | Exact decisions | Correct transfers | Missed | False | Refused | Withheld | Wall time |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Supplied | [Rzk](supplied-path.json) | 57/57 | 27/27 | 0 | 0 | 28 | 2 | 1.54 s |
| Supplied | [Structured](supplied-structured.json) | 57/57 | 27/27 | 0 | 0 | 28 | 2 | 0.25 s |
| Fresh Qwen | [Rzk](fresh-path.json) | 102/102 | 54/54 | 0 | 0 | 44 | 4 | 4.68 s |
| Fresh Qwen | [Structured](fresh-structured.json) | 102/102 | 54/54 | 0 | 0 | 44 | 4 | 0.92 s |

**Interpretation.** All 20 [fresh readings](fresh.json) matched the [independent key for readings](reference.json) on trigger, expectation and observation. No transfer involved a misread report. Qwen saw each report once, without any paired text. The 11 supplied readings are controls, with no language interpretation to score.

**Transfer.** There were 19 destination rows for supplied readings and 34 for fresh readings. Each source contributes one direct arrival at C and two rows per candidate B, one at B and one at C via B. Each row has three decisions. The two arms produced byte-identical [fresh rows](fresh-path.txt) and [structured rows](fresh-structured.txt), and likewise on the supplied panel. All permitted routes agreed on the surviving payloads. There were no unexpected checker failures in the scored runs. Both checkers rejected the corrupted assertion. During proof development, Rzk 0.11.5's default checker panicked on bare reflexivity between two composite terms. Giving their common normal form explicitly preserved the equality and passed both checkers.

**Cost.** Times are single wall-clock observations of the two trace commands per panel, including startup, I/O and Rzk where used. They exclude model calls, separate scoring and law checks. The machine was shared. The timings do not establish a speed advantage. The three capture invocations took 232.57 seconds in total for 20 replies, including service checks and two stops before sending a subsequent request. This excludes the time between invocations. Transfer and scoring used zero model calls. [Replay details and byte counts](REPLAY.md#collection-record) document the interruptions.

**Decision.** Both arms met the [frozen criteria](PROTOCOL.md). This tie supports checked reuse of a later field. It supplies no evidence of better accuracy than structured matching. These are small, linked synthetic cases with explicit descriptions of headers and outcomes. The writing agent saw [individual facts](assignments.txt) and a brief, with no comparison or scoring materials. Repository, job evidence and display order were [supplied](metadata.json). Display order was assigned separately from phrase order. The finite reading vocabulary and field policy were designed for this task. We represented the file and log as typed data. We did not run a real importer, decide issue duplication or operate on live tickets.

## What the witness does

1. **Freeze a view.** [The encoder](view.rzk) saves a reading, one of six layouts, and two directed witnesses between that layout and canonical role order. `Witness s t` is a `PathP` in `View` over `II`. At every position on the interval, port zero exposes the canonical order. At the two ends, port one also exposes the local order. We supply both directions explicitly. Neither witness contains a partner report, a regression field or a destination value.
2. **Introduce a field.** After freezing [the supplied views](supplied.rzk), define an arbitrary family `F : Role -> U`. [The lift](lift.rzk) makes `Row F l` a product whose component types depend on the layout. It reads the source row in role order and constructs a dependent section along the saved witness. `cross F p x` evaluates that section at the far endpoint and local port. Its arguments are the family, the line and the source value.
3. **Check evidence at every stop.** [The new family](transfer.rzk) assigns a decision over a distinct type to each role, respectively `Fixture`, `Assertion` and `Excerpt`. Rzk checks the source before departure. A handoff reads back the source row, applies the destination's evidence rules, then presents the surviving values in the destination layout. Only a grant can be reconsidered. Unknown and refused decisions persist.
4. **Compute before scoring.** The [fresh plan](fresh-plan.rzk) contains `#compute-nf` queries without expected outputs. Rzk computes both the dependent rows and the policy decisions. [Errand](../ticket-study.lang) handles reading, serialization, route planning, process execution, parsing and [grading](../ticket-score.lang). A [separate Errand implementation](../ticket-baseline.lang) uses the same readings, metadata, source packages and policy to calculate ordinary structured decisions. Both arms share the route list and output checks.

The [general laws](lift-laws.rzk) cover arbitrary role families, layouts and values. The [ticket proofs](transfer-laws.rzk) also compute a previously unseen package with rows `c` and `d`. Deliberately changing the assertion to `a,c` for a transfer of `a,b` [fails type checking](corrupt.rzk.fail).

### What the witness cannot do

For any `p` and `q` witnessing the same layouts `s` and `t`, [two equalities](extent.rzk) hold by reflexivity.

```text
cross F p x = display F t (unpack F s x)
cross F p x = cross F q x
```

A caller could replace this particular action with unpacking and displaying at the endpoints. Intermediate reports matter because the evidence check runs at each hop. The interior of the path cannot choose a different destination for a field here. This result is specific to the constructed lift. It says nothing about all Dedekind families. We have a typed change of presentation with explicit inverses, and still lack a general transport operation for arbitrary families or a procedure for deriving alignment from arbitrary text.

**Follow-up.** [Same endpoints, different migrations](../migrations/README.md) kept the duplicate column headers fixed and recorded observations where two Dedekind paths meet. The same assertion reached different columns on the two routes. The straight restriction of that construction still lost the distinction. See the [current experiment](../ROADMAP.md#current-experiment).
