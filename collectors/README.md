# Who collected the evidence?

Eight pickups can come from a single depot. This experiment keeps the delivery, event numbers, readings, origin graph and retrieved answer fixed. It changes which collector each pickup names. The collector view counts distinct IDs and lists every pair of fully covered origins with no collector in common.

Run the commands from the repository root with the [pinned tools](../README.md#try-it-offline). All examples use synthetic records and frozen vectors. Neither command calls a model.

## Eight tracking pickups

```sh
langc run delivery-scope.lang collectorReplay collection/query.json collection/separate.json delivery-scopes/study/aligned.json
langc run delivery-scope.lang collectorReplay collection/query.json collectors/study/history-register.json collectors/study/history-scopes.json
langc run delivery-scope.lang collectorReplay collection/query.json collectors/study/pickup-register.json collectors/study/pickup-scopes.json
```

All three runs retrieve `Q-A11` and credit eight tracking pickups for `T-A07` on delivery `E-A11`. Read `deliveryResult.support.supplied.tracking` for the pickup evidence and `support.supplied.tracking` for the collectors.

| Who collected the eight pickups? | Distinct collectors | Disjoint origin pairs |
| --- | ---: | ---: |
| One depot | 1 | 0 |
| One collector for each history length | 2 | 16 |
| One collector per pickup | 8 | 28 |

In the [saved history response](result.json), the four three-handoff origins use `DEPOT-1-O-S-A11-H3`. The four four-handoff origins use `DEPOT-1-O-S-A11-H4`. Each of the first four pairs with each of the last four. The receipt dispute remains unresolved, with no receipt credit.

## When the count isn't enough

[Two copies](query.json) of one tracking number each cite two roots. Run a fresh search for each case. The search recomputes the branch proof.

```sh
langc run delivery-scope.lang collectorSearch collectors/query.json collectors/overlap-register.json collectors/overlap-scopes.json
langc run delivery-scope.lang collectorSearch collectors/query.json collectors/separate-register.json collectors/separate-scopes.json
langc run delivery-scope.lang collectorSearch collectors/query.json collectors/separate-register.json collectors/partial-scopes.json
```

| Case | Collectors for `O-COPY-1` | Collectors for `O-COPY-2` | Matched pickups | Distinct collectors | Disjoint pair? |
| --- | --- | --- | ---: | ---: | --- |
| [Overlap](overlap-register.json) | 1, 2 | 2, 3 | 4 | 3 | No |
| [Separate](separate-register.json) | 1 | 2, 3 | 4 | 3 | Yes |
| [Partial](partial-scopes.json) | 1, missing `P-2` | 2, 3 | 3 | 3 | No |

The numbers in the table abbreviate `DEPOT-1`, `DEPOT-2` and `DEPOT-3`. In the first run, the two copies have disjoint pickup keys, yet both rely on depot 2. Reassigning `P-2` to depot 1 creates a collector-disjoint pair. Removing only its delivery assignment leaves the first copy partially covered. Its other pickup still contributes to the count. The incomplete copy can no longer witness a pair.

For a field boundary case, [one origin](fields.json) reuses event number `O-S-A02`. The collector is `DEPOT-1` for tracking and `DEPOT-2` for receipt.

```sh
langc run delivery-scope.lang collectorSearch collectors/fields.json collection/separate.json delivery-scopes/study/aligned.json
```

## Read the result

Both entries use the existing [lineage query](../lineage/README.md), [collection register](../collection/README.md) and [delivery assignments](../delivery-scopes/README.md), in that order. Only the query may come from stdin as `-`. The scope file binds to the exact register bytes. A change of collector requires a corresponding change of assignment key and register digest. A pickup key is the pair of collector ID and event number. Holding the event numbers fixed does change the full keys when collectors change.

`collectorReplay` uses the pinned branch proof for its matching request. `collectorSearch` runs a new search. The [delivery command](../delivery-scope.lang) checks the same request in both views. The response schema is `collector-retrieval-v1`.

* `deliveryResult` preserves the complete delivery response for these inputs. It includes pickup support, rejections, earlier evidence, the ranking and the proof. A collector change can change key names and digests in this nested report.
* `support` has separate `supplied` and `qwenReplay` entries, each with `tracking` and `receipt`. The [credit calculation](../collection-credit.lang) considers only usable origins in that role and field.
* `collectorIds`, `distinctCollectors` and `atLeastTwoCollectors` count matched, delivery-eligible collectors once per field decision, in first-credit order. Observations from a partially matched origin can contribute.
* `byOrigin` gives the collector IDs, unmatched root IDs and `fullyMatched` for each credited label. A missing assessment or broken lineage join fails the request. A checked refusal stays visible without granting credit.
* `disjointPairs` lists each eligible unordered pair once, in credit order. Both labels must have nonempty collector sets, no unmatched roots and no shared collector. `twoDisjointOrigins` says whether this list is nonempty. The [pair scan](../collection-support.lang) compares surviving labels in pairs. For many mutually disjoint labels, the output grows quadratically.
* `independenceVerified` is always false. Two IDs can represent the same person, device or operator. The experiment neither authenticates the register nor estimates statistical independence.

## Frozen comparison

The [compact results](study.json) and [per-query audit](audit.json) cover 96 queries, 10 evidence profiles, two roles and two fields. That gives 3,840 field decisions per plan, including empty decisions. The same decisions recur across plans. Each plan has 152 registered pickups. In every plan, 1,276 decisions have at least one matched pickup, 316 have at least two, and there are 2,528 pickup credits in total.

| Assignment plan | Collector credits | Fields with at least two collectors | Fields with a disjoint pair | All disjoint pairs |
| --- | ---: | ---: | ---: | ---: |
| [Depot](../collection/separate.json) | 1,276 | 0 | 0 | 0 |
| [Source](study/source-register.json) | 1,436 | 160 | 160 | 160 |
| [History](study/history-register.json) | 1,592 | 316 | 316 | 2,656 |
| [Pickup](study/pickup-register.json) | 2,528 | 316 | 316 | 4,528 |

Each row sums distinct collectors and pairs **within each decision**. A collector can appear in many decisions. The depot plan uses one collector per field. The source plan splits the two native sources in 160 decisions. The history plan additionally separates the three- and four-handoff groups in 156 decisions. Giving each pickup its own collector adds 12 pairs to each of those 156 decisions. The number of decisions with any pair stays fixed.

The frozen comparison uses the `separate` collection plan, where each label has one root and each event number is that root's ID. In this special case two collectors always give a disjoint pair. The multi-root examples above show the limit of that shortcut. These synthetic counts measure the effect of the declared grouping. They do not measure retrieval accuracy or establish facts about real depots.

### Reproduce and check the reports

```sh
langc run collector-study.lang benchmark
langc run collector-study.lang benchmark --queries
langc run collector-oracle.lang check collectors/audit.json
langc run collector-oracle.lang summary collectors/study.json
```

The [study](../collector-study.lang) checks the [pinned files](../collector-archive.lang), aligns each register with the original, and requires every assignment to follow the same key change. It [rechecks](../collector-measure.lang) delivery eligibility against the catalogue. The ordered verdicts and pickup witness must agree with the earlier [aligned delivery audit](../delivery-scopes/audit.json) for every decision. The full command runs one local Errand process per plan to stay within the pinned evaluator's memory limit. Keep the same pinned `langc` on `PATH`.

In the audit, select a plan and profile, then open `byQuery[queryId]`. The four entries follow `fieldOrder`. Each holds `[collectorByOrigin, disjointPairs]`. Collector positions follow the matching profile and query in `originsByQuery` in the [collection audit](../collection/audit.json). A rejected pickup leaves a `null` at its position. The second array names both origin IDs in every pair.

The [independent checker](../collector-oracle.lang) [reconstructs](../collector-predict.lang) those positions from the original origin list, raw register and delivery table, using a separate delivery comparison and direct comparisons of collector names. It compares the canonical output with an optional final newline. Full verification covers 960 query/profile combinations across four plans, or 15,360 field assignments. Compact verification checks the summaries only.

The [fixture generator](../collector-fixtures.lang) takes `register` or `scopes`, then `depot`, `source`, `history` or `pickup`. The [multi-root generator](../collector-examples.lang) uses `overlap`, `separate` or `partial`. The partial case uses the separate register. The fixture tests regenerate all of these inputs and compare the bytes.

## What the proofs cover

The [Errand lift](../collector-path.lang) attaches collector identities at every occurrence and moving field position. Each cell retains the verified delivery observation and a path equating the attached roster with the one computed from the observation. Missing reports, withdrawn readings and the center slot remain distinct.

The [recovery law](../collector-recovery.lang) proves that erasing this lift returns the entire input `DeliveryPath` for any history type and depth function. The [ranked caller](../collector-ranked-laws.lang) checks the same projection at every [ranked occurrence](../ranked-occurrence.lang). Its input can be any verified path at those indices, including the one from [delivery retrieval](../scope-path.lang). Both use the [same section definitions](../scope-section.lang). Keeping the two checks in separate files lets the compiler check each within its memory limit.

The [Rzk proof](coverage.rzk) indexes event numbers by collector. A covered label has at least one root and evidence for every root. A shared pickup gives a shared collector. The contrapositive rules out shared pickups for collector-disjoint labels. Attaching and forgetting collectors preserves the supplied dependent path. These proofs concern typed observations. The tests separately check the JSON implementation and the frozen calculation.

```sh
langc check --json collector-path.lang
langc check --json collector-recovery.lang
langc check --json collector-ranked-laws.lang
langc check --json collector-certificate.lang
langc check --json collector-support-laws.lang
langc check --json collector-credit-laws.lang
rzk typecheck --json collectors/coverage.rzk
langc run collector-exhaustive.lang checksAll
langc run collector-tests.lang checks
langc run collector-tests.lang fixtures
langc run collector-tests.lang reports
langc run collector-tests.lang verification
langc run collector-audit-tests.lang tampering
langc run collector-audit-tests.lang metadata
langc run collector-search-tests.lang coverage
langc run collector-search-tests.lang visits
langc run collector-search-tests.lang roots
langc run collector-search-tests.lang proofs
langc run collector-search-tests.lang fields
```

The [finite test](../collector-exhaustive.lang) checks all 1,024 ways to assign five roots to three collectors or mark them missing. It compares each possible origin pair directly and checks pickup preservation. As a negative control, `langc check --json wrong-collector.negative` must report `PATH_END` in `inventedPair`. The two different event numbers in the [certificate](../collector-certificate.lang) belong to one depot.

## Deferred experiment

This extension is on hold while we pursue the [project roadmap](../ROADMAP.md#current-experiment).

**Check for a common operator behind distinct collectors.** Hold the collector IDs, event numbers, readings and delivery assignments fixed. Add an explicit affiliation table with shared, separate and unknown operators. Compare which collector-disjoint pairs remain disjoint at the operator level. Preserve the collector result by projection and leave unknown affiliations unresolved. Separate declared operators still cannot establish independence.
