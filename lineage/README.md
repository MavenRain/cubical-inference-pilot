# Trace renamed observations

Eight branches report `T-A07` under eight different labels. Did the eight reports come from one pickup? The [request](query.json) says they did. The [result](result.json) shows **eight reports, eight labels and one declared root**. Follow `O-S-A11-H3-DE` to its parent `P-O-S-A11` in `lineage.tracking`. The other seven labels lead there too.

The [provenance experiment](../provenance/README.md) counted distinct labels. This experiment keeps every label fixed and changes only the parent records. It makes no claim of independent collection. Every result says `basis = declared-ancestry` and `independenceVerified = false`.

## Try it offline

From the repository root, use the [pinned Errand compiler](../README.md#try-it-offline). The saved experiment uses the same frozen Nomic similarities and Qwen role proposals throughout. These commands need no model server or training.

```sh
langc run lineage.lang replay lineage/query.json
langc run lineage-examples.lang generate separate | langc run lineage.lang replay -
langc run lineage-examples.lang generate diamond | langc run lineage.lang replay -
langc run lineage-examples.lang generate overlap | langc run lineage.lang replay -
langc run lineage-totals.lang overview
```

Check `support.supplied.tracking` in each replay. All four credit the same eight origins on source `S-A11`. The receipt remains blocked in both role views.

| Case | What the eight labels declare | Distinct roots | Two labels with disjoint roots |
| --- | --- | ---: | --- |
| `renamed` | Each points to the same parent | 1 | No |
| `separate` | Each is a root | 8 | Yes |
| `diamond` | Each points to two relays derived from the same parent | 1 | No |
| `overlap` | Each points to the same two roots | 2 | No |

In the last case, either label alone would also have two roots. The pair test asks a different question. **Can we pick two credited labels whose complete sets of roots do not overlap?** The result supplies those two IDs as `disjointPair` or returns `null`. This is a witness about the declared graph. Two disjoint labels can still come from one source, collector or physical event.

For a fresh search install Rzk 0.11.5 on `PATH`. Rebuilding the branch proofs can take several minutes.

```sh
langc run lineage.lang search lineage/query.json
langc run lineage.lang search lineage/shared.json
```

The first command reproduces the entire saved replay. In the [second request](shared.json), two catalog sources cite different copies of one tracking observation. One copy is a direct child of the pickup. The other passes through a relay.

```text
S-A01    O-COPY-1  ----------------> O-PICKUP-1
S-A12    O-COPY-2  --> O-RELAY-1 --> O-PICKUP-1
```

Both sources stay in `provenance.support.supplied.tracking.creditedSources`. In `support.supplied.tracking` the labels are `O-COPY-2` and `O-COPY-1` in credit order. Their union of roots contains only `O-PICKUP-1`.

## What changed

[The benchmark](../lineage-study.lang) takes 96 saved queries in each of ten evidence profiles. Each query contributes two roles, supplied and Qwen replay, and two fields, tracking and receipt. It resolves the reports and computes the per-branch labels once per profile. It then checks seven different ancestry tables against those same observations. No case can influence the shortlist, roles, source credits, field eligibility or vetoes.

Of 3,840 field decisions, **1,606 were eligible**. Exactly 496 credited two or more labels. The seven cases retain all 4,118 label credits. A credit counts one distinct ID within one decision, so an ID used on several queries can count once on each.

| Declared ancestry | Root credits | At least two roots | Disjoint pair | Lost the two-label threshold when counting roots |
| --- | ---: | ---: | ---: | ---: |
| `separate` | 4,118 | 496 | 496 | 0 |
| `renamed` | 1,766 | 160 | 160 | 336 |
| `per-history` | 2,102 | 496 | 496 | 0 |
| `per-route` | 2,774 | 496 | 496 | 0 |
| `diamond` | 1,766 | 160 | 160 | 336 |
| `overlap` | 2,102 | 496 | 160 | 0 |
| `shared` | 1,686 | 80 | 80 | 416 |

In the agreement profile alone, 84 of 195 eligible decisions credited two or more labels. Counting roots preserved 16 of those decisions under `renamed`, eight under `shared` and all 84 under `overlap`. Only 16 of the 84 had a disjoint pair in `overlap`. Each profile repeats the same synthetic bank. These counts measure sensitivity to the stated ancestry and cannot establish a gain in retrieval accuracy.

The [generator](../lineage-synthetic.lang) uses the `per-branch` assignment from the prior experiment. It assigns parents by source and route coordinates. The `per-history` case gives the two history lengths separate roots. The `per-route` case groups each stop and arm across lengths for up to four roots. The `shared` case starts from `renamed` and gives catalog tracking records 01 and 12 one common parent in group A and one in C. Other catalog labels remain separate roots. A proposed group with conflicting readings or a mix of readings and withdrawals stays unmerged. This rule only constructs the examples. Search never infers an edge from agreement on a value.

[The summary](study.json) breaks out each profile and counts both thresholds by field. In [the full audit](audit.json), find the `split` profile and look at `originsByQuery.Q-A11`. Each plan's `evidenceByQuery.Q-A11` gives four pairs of `[rootIds, disjointPair]` in the same order. The file declares that order in `fieldOrder` and `evidenceOrder`. The agreement and split profiles differ on the receipt, while the tracking copies still agree.

## Supply a graph

Use the [small two-source file](shared.json) as a template. Both `search` and `replay` accept one path or `-` for standard input. The exact top-level keys are `schema`, `request` and `lineage`.

- Set `schema` to `lineage-query-v1`. Put a complete [provenance request](../provenance/README.md#request-and-counting-rules) in `request`. The nested request retains its own schema, branch contexts and optional catalog labels.
- Supply two arrays in `lineage`, one named `tracking` and one named `receipt`. Use `[]` when a field has no labels. An ID has meaning within a single field in this request.
- Give every label one record with exactly `origin`, `reading` and `parents`. A reading is the field code or JSON `null` for an explicit withholding. A parent list is mandatory. Use `[]` for a declared root, or list the IDs of the records from which this observation was copied. Include intermediate records even when they have no reports.
- IDs and non-null readings follow the [reference code grammar](../field-types.lang). Use up to 48 uppercase ASCII letters, digits and single internal hyphens with at least one digit. The pilot allows **192 records per field and eight distinct parents per record**.

For example, a tracking report copied from two relays can use this record. Both relay records must be in the tracking table, with the same reading.

```json
{"origin":"O-COPY-2","reading":"T-A01","parents":["O-RELAY-1","O-RELAY-2"]}
```

[Input validation](../lineage-input.lang) checks the actual catalog readings and every supplied report before running search, including withheld and unranked observations. A label can appear many times. All occurrences must agree with its record. A caller can use the same spelling in both fields, but a record in the other table cannot satisfy a reference.

| Failure reason | What to check |
| --- | --- |
| `invalid-lineage-query` | Exact schemas, property types, required parent arrays, readings and input bounds |
| `invalid-native-origin` | Catalog source and field availability |
| `invalid-lineage-shape` | Repeated definitions, repeated parents or malformed ID codes |
| `invalid-lineage-edge` | A missing parent or a change of reading along an edge |
| `invalid-lineage-coverage` | A missing or inconsistent claim, or a record with no claim or child |
| `lineage-cycle` | A self-reference or longer cycle, including a cycle with a route out to a root |
| `invalid-lineage-binding` | The submitted observations do not match the returned query or proof context |

Search also passes through recognized branch failures, including `invalid-branch-binding` for a stale route context. Replay uses the pinned split result. It accepts new labels and ancestry over those same reports. Use search for new readings. The earlier provenance command remains available for inspecting inconsistent labels. A lineage query rejects such a label because no single record can match both readings.

## Read the result

[The graph resolver](../lineage-graph.lang) follows edges toward parents. A root has depth zero and names itself. Once every parent is resolved, a child takes one plus the maximum parent depth and the union of the parents' roots. Parent IDs are sorted. The union preserves first occurrence and counts shared ancestors once. Each record resolves once, without listing all paths through a diamond.

In a finite acyclic graph, a vertex that is never claimed must have a child leading back toward a claim. The checker requires every record to have a claim or a child. It rejects a nonempty unresolved set that stops shrinking. Together those checks rule out unattached components, including disconnected cycles.

The [entry point](../lineage.lang) strips the extra declarations before [branch retrieval](../origin-process.lang). It rechecks the graph against the observations recovered after transport. The result has three main sections.

- `provenance` retains the complete previous response, including the canonical request, retrieval, and source and report credits.
- `lineage` is keyed by field and origin ID. Each entry shows the reading, parents, depth and root IDs. The table includes withdrawals and uncredited observations so you can inspect the full chain.
- `support` is keyed by role and field. [The credit calculation](../lineage-credit.lang) uses only the labels credited to an eligible field. It shows `origins`, `distinctOrigins`, `atLeastTwoOrigins`, `rootIds`, `distinctRoots`, `atLeastTwoRoots`, `twoDisjointOrigins` and `disjointPair`. The [pair search](../lineage-support.lang) takes the first qualifying pair in credit order. Missing labels add no roots. A withheld, conflicting, unmatched or unbound field earns no credit.

The counts are descriptive. None of the thresholds alter a veto or a rank. Intermediate records are evidence about ancestry and cannot create extra credited reports.

## What the proofs cover

The [typed evidence](../lineage-transport.lang) indexes an entire ancestry by its field and observation. An original observation contributes its own singleton root. A derived observation carries a nonempty collection of immediate parents and a nonempty collection of roots. `followReading` lifts a given path of readings to a `PathP` in this family. A withdrawal stays distinct from an absent report.

[The route law](../lineage-arrivals.lang) recovers eight separately chosen optional reports through the two history lengths and four branches. [The dependent path](../lineage-path.lang) fixes the ranked occurrence and branch while the delivery owner and role frame vary. Tracking is indexed by the parcel, receipt by the delivery. [The projection proof](../lineage-refinement.lang) checks that dropping ancestry after transport gives the same result as routing the original labelled claims.

[A certificate](../lineage-certificate.lang) compares a proposed observation, its parents, depth and roots to the executable resolver on a particular graph. The examples certify a diamond and a withdrawal. [The negative example](../wrong-lineage.negative) substitutes a relay for the diamond's root. The checker rejects it at `wrongRoot`.

[The Rzk diamond](diamond.rzk) checks a dependent path over the Dedekind interval. Fix a field, a parent relation, a root predicate and two derivations to one root. A supplied path of readings lifts to a path of diamonds whose edges witness equal readings. At every interval point, `root-along` recovers the common root with the current reading. Erasing the readings recovers both original arms, including their intermediate IDs. This theorem takes the diamond as input. It does not assume that every graph contains one.

The Errand proofs use a De Morgan interval. The CLI validates the finite graph at runtime. The proof examples do not establish a general theorem about every input graph or authenticate a root, a collector or a physical event.

## Verify the experiment

```sh
langc check --json lineage-transport.lang
langc check --json lineage-arrivals.lang
langc check --json lineage-path.lang
langc check --json lineage-refinement.lang
langc check --json lineage-certificate.lang
rzk typecheck --json lineage/diamond.rzk
langc check --json lineage.lang
langc run lineage-study.lang benchmark
langc run lineage-study.lang benchmark --queries
langc run lineage-oracle.lang summary lineage/study.json
langc run lineage-oracle.lang check lineage/audit.json
langc run lineage-totals.lang overview
```

Run `langc check --json wrong-lineage.negative` separately to see the expected `PATH_END` failure.

[The independent predictor](../lineage-predict.lang) works from the frozen source decisions and a separate table of branch coordinates. For these seven assignments any two labels have either identical or disjoint sets of roots. This lets it predict the first qualifying pair by grouping labels directly. The runtime also handles partial overlap. [The oracle](../lineage-oracle.lang) checks the predicted labels against the [pinned provenance audit](../provenance/audit.json) and compares the complete JSON, including root order and witness IDs. The full comparison covers 960 query rows and 26,880 field assignments. Summary mode compares aggregates only. [The overview](../lineage-totals.lang) adds up the saved summary.

The [integration suite](../lineage-tests.lang), [graph limits](../lineage-limits.lang) and [totals checks](../lineage-totals.lang) cover 104 cases. The last three commands rebuild proofs.

```sh
langc run lineage-limits.lang checks
langc run lineage-totals.lang checks
langc run lineage-tests.lang checks
langc run lineage-tests.lang inputs
langc run lineage-tests.lang graphs
langc run lineage-tests.lang bindings
langc run lineage-tests.lang fixture
langc run lineage-tests.lang coverage
langc run lineage-tests.lang benchmark
langc run lineage-tests.lang reports
langc run lineage-tests.lang tampering
langc run lineage-tests.lang examples
langc run lineage-tests.lang identities
langc run lineage-tests.lang native
```

## Next experiment

**Bind roots to collection records.** A caller can omit a parent and present a renamed copy as a new root. Supply a separate register keyed by collector and collection event. Match each root to a field and reading in the register. Show unmatched roots explicitly and count each matched event once. Compare eight labels for a single registered pickup with eight separately registered pickups, then alter a reading or omit a record. The register itself remains a trust assumption.
