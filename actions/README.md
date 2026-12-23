# Route-dependent field actions

Three routes deliver the same parcel. Each relay can rearrange three roles. Do the routes have the same effect on **any** three-slot field, and is it the effect the caller requested?

This offline experiment starts with an admitted delivery card and an explicit action for each handoff. The [previous cubes](../cubes/README.md) carried a field across different descriptions of the same delivery. Here the roles move too. No training, model call or vector search is involved.

## Reproduce it

Put the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Run from the repository root.

```sh
langc run actions.lang transfer actions/three.json actions/registry.json
langc run actions.lang transfer actions/four.json branches/registry.json --bundle
langc check --json actions/three.lang
rzk typecheck actions/three.rzk
```

The first command reproduces [result.json](result.json). The second runs the [four-route plan](four.json) against the [original registry](../branches/registry.json) and includes both proof programs. The last two check the saved three-route programs directly.

Every successful `transfer` checks both generated programs before writing to standard output. Choose one output format.

| Option | Output |
|---|---|
| No flag | `route-action-result-v1` with evidence, relays, ordered paths, cube indices and the fields before and after |
| `--errand` or `--source` | The standalone [Errand program](three.lang) |
| `--rzk` | The standalone [Rzk program](three.rzk) |
| `--bundle` | `route-action-bundle-v1` with `result`, `checkedBy`, `errand` and `rzk` |

Use `-` in place of the plan file to read it from standard input. A refusal leaves standard output empty. Exit 1 indicates a usage error, 2 an abstention, 3 an invalid input or handoff coverage error and 4 a checker failure.

## Follow one parcel

The [plan](three.json) uses card `S-A11` from the [synthetic bank](../bridges/labeled.json). The sentence says “Wesley brought the reusable trunk from Edith to Julian.” The starting slots are in **sender, courier, recipient** order, so the first slot holds Edith. The card and [registry](registry.json) identify parcel `PLOVER/A-07`, completed occurrence `E-A11` and receipt `R-A11`.

Each letter gives the **destination** of the corresponding input. For `cab`, item A goes to C, B goes to A and C goes to B. Thus a row `(a, b, c)` becomes `(b, c, a)`. Execute the codes from left to right.

| Path | Registrations, omitting `-A11` | Steps | Composite |
|---|---|---|---|
| 0 | S → D → X → Z | `bac`, `cba`, `bca` | `cab` |
| 1 | S → D → Y → Z | `bac`, `bca`, `bac` | `cab` |
| 2 | S → H → X → Z | `cab`, `cab`, `bca` | `cab` |
| 3, four-route plan only | S → H → Y → Z | `cab`, `bac`, `bac` | `cab` |

All paths move `(Edith, Wesley, Julian)` to `(Wesley, Julian, Edith)` and `(full, initials, omit)` to `(initials, omit, full)`. These are disclosure **settings**. The report and proofs contain the original names. They do not enforce redaction.

The [swapped plan](swapped.json) changes only H → X, from `cab` to `acb`. Path 2 now implements `cba`, giving `(Julian, Wesley, Edith)` and `(omit, initials, full)`. The parcel and receipt still agree.

```sh
langc run actions.lang transfer actions/swapped.json actions/registry.json
```

Expect exit 2 and `{"reason":"action-disagreement","status":"abstained"}` on standard error.

## Input contract

The [reader](../action-input.lang) checks the exact `route-actions-v1` shape. Use [three.json](three.json) as a template.

* `source` is one local delivery card with its roles, registration and evidence. [Route admission](../route-admit.lang) screens the card against the registry. A completed receipt must survive all paths and any shortcut checks.
* `target` is an independent declaration of the required permutation. Choose `abc`, `acb`, `bac`, `bca`, `cab` or `cba`. A zero-handoff path has action `abc`.
* `disclosure` supplies a level for each of `sender`, `courier` and `recipient`. Allowed values are `full`, `initials` and `omit`.
* Each element of `relays` gives `from`, `to` and `code`. Both endpoints contain `source` and an `alias` with `issuer`, `code` and `slip`. The [linker](../action-plan.lang) requires exactly one rule per distinct directed edge across all complete paths. Shared edges reuse the same rule. The reader rejects lists longer than fourteen. Within that bound, missing, duplicate, stale and extra handoffs fail with `action-coverage`.

The second input is a `route-graph-v1` or `branch-graph-v1` registry. The pilot allows up to three hops, two outgoing branches per node, eight complete paths and fourteen distinct handoffs. Both registration identity and edge direction matter, even when two codes coincide.

## What the checkers establish

1. **Use the right handoff.** A relay has type `HandoffAt from to`. Each application asks for the adjacent registrations of that path. The generated histories retain the stops even when their actions coincide.
2. **Check the operation for every field.** In [Errand](three.lang), `agrees2` is a `Path` over `Effect A` for an arbitrary type `A`. The effect pairs the composed permutation with a function from `Triple A` to `Triple A`. The [circuit](../action-core.lang) executes each relay with `route3`. The requested function uses the separate `place` operation. In [Rzk](three.rzk), `agrees-2` compares the nested relay functions to `requested A` over the Dedekind interval. Both checks work before substituting any names.
3. **Compare the comparisons.** For routes 1, 2 and 0, compare 1 → 0 with 1 → 2 → 0. The four-route example adds 2 → 0 versus 2 → 3 → 0. Each face names both histories. Errand's `composeCheck1` relates the supplied filler to path composition after projection. Rzk uses an explicit filler for this diagram. These permutations reduce to the same operation, so the action comparisons can be constant.
4. **Lift to a dependent field.** In Rzk, `JourneyLine` changes the displayed triple over `Chart` and carries a receipt indexed by the delivery identity. `field-cube-1` is a `PathP` between the lifted comparison squares for arbitrary `A` and `v`. In Errand, `fieldCube1` is parameterized by a slot line and its transport. The concrete endpoint checks use `permutationPath` and `deliveryPayload`. Look for `applied` in both files to see the independently specified names and settings checked at the destination.

The proof concerns the supplied registrations, actions and delivery data. The host checks graph coverage and receipt admission. A certificate cannot establish that a relay told the truth or that a sentence identifies the parcel. The proof executes the whole word of permutations, then lifts its composite once. It makes no claim that arbitrary fillers are equal or that a separate dependent journey through each intermediate presentation has been composed.

## What can hide an error?

```sh
langc run action-study.lang study
```

[Saved counts](study.json) report the number of assignments passing each test. Each row keeps the graph, source card, target `cab` and receipt fixed. The [study](../action-study.lang) admits each original case once, then [relinks and evaluates](../action-trials.lang) the altered assignments in memory. It does not launch either checker for every trial.

| Routes | Variation | Tested | Routes agree | Repeated names match | Distinct settings match | Requested action matches |
|---|---|---:|---:|---:|---:|---:|
| 3 | Change one relay | 35 | 0 | 7 | 0 | 0 |
| 4 | Change one relay | 40 | 0 | 8 | 0 | 0 |
| 3 | All middle assignments | 216 | 6 | 8 | 1 | 1 |
| 4 | All middle assignments | 1,296 | 6 | 16 | 1 | 1 |

“Routes agree” compares all composites with the first path, without consulting the target. The last three columns require **every** path to match the requested result on the named field or on the operation itself.

* **One change.** Try the five other permutations on each of seven or eight edges. With display aliases `(Edith, Jay, Jay)`, both `cab` and `cba` produce `(Jay, Jay, Edith)`. A names-only check lets 15 of the 75 errors through. The source card still has three distinct people.
* **All middle assignments.** Fix the outer edges and independently vary the middle edge of each path. This gives `6³` and `6⁴` assignments. Each desired composite determines exactly one middle permutation per path, since the outer permutations are invertible. Six assignments give unanimous routes in each graph. Only one implements `cab`.

The two designs overlap. The counts describe these synthetic permutations, with no estimate of retrieval accuracy or real-world error rates. Three distinct settings distinguish all six permutations here. The general proof also applies to fields that happen to repeat values.

## Regression checks

```sh
langc run action-tests.lang inputs
langc run action-tests.lang checks
langc run action-targets.lang checks
langc run action-tests.lang stress
langc run action-tests.lang snapshots
langc run action-mutations.lang checks
```

The [cases](../action-tests.lang) include standard input, malformed plans, a missing confirmation, a wrong target, zero hops, unequal route lengths, the eight-path limit and exact replay of the saved artifacts. The [six-target tests](../action-targets.lang) reverse the handoff declarations and check the resulting roles, names and settings against a hand-written table for every permutation. The [negative proof tests](../action-mutations.lang) ask each checker to reject five changes to freshly generated programs. They change a relay, substitute a different edge carrying the same action, use a face from the wrong history, change a disclosure level or substitute another declared receipt.

## Next experiment

**Compose dependent paths at the handoffs.** Record a role chart at every registration. Construct the dependent transfer across each edge and compare the pasted journey with this experiment's single lift of the composite under the same receipt. Insert a swap and its inverse at successive handoffs. The final field will be right, so the test should require an independently declared intermediate chart to catch the wrong assignment along the way.
