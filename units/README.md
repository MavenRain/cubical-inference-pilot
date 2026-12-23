# Unit and triangle coherence for registered handoffs

**When is a step really an identity?** At S-A1 and S-D1 the names, roles and disclosure settings agree. Relay 3 changes the registration from S-A1 to S-D1. Removing it would erase part of the parcel's history. A pause at S-D1 has the same complete registration at each end, so its removal is justified.

## Try it

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH` from the repository root. All examples are synthetic and run offline.

```sh
langc run units.lang prove units/shared.json
langc run units.lang prove units/shared.json --errand 1
langc run units.lang prove units/shared.json --rzk
langc run units.lang prove units/shared.json --bundle
```

[Route 1](result.json) follows D-01 → S-A1 → S-D1 → S-E1 → S-F1. Look at `journey.journeys[1]` and compare its first two intermediate stops.

| Stop | Registration | Local code | Slip | Chart | Names | Disclosure |
|---|---|---|---|---|---|---|
| 1 | S-A1 | K-A1 | V-A1 | `bac` | Theo, Nora, Paz | initials, full, omit |
| 2 | S-D1 | K-D1 | V-D1 | `bac` | Theo, Nora, Paz | initials, full, omit |

The issuer in both records is PILOT. The two relays surrounding stop 2 are `p = 3` and `q = 6`. Let `e` be the inserted pause at S-D1. Read `p · q` as first `p`, then `q`.

```mermaid
flowchart LR
    L["(p · e) · q"] -->|"right unit on p"| R["p · q"]
    L -->|"associator"| B["p · (e · q)"]
    B -->|"left unit on q"| R
```

A proof that the two sides **end** at the same pair would leave a question open. Do the paths taken around the triangle agree while the row and its receipt are moving? The certificate supplies that higher path. In `units[1].triangles[1]`, `sides` lists the vertices of each route.

```json
{
  "direct": [[[3, {"stay": 2}], 6], [3, 6]],
  "reassociate": [[[3, {"stay": 2}], 6], [3, [{"stay": 2}, 6]], [3, 6]]
}
```

Numbers used as leaves are relay IDs in the original action table. The tagged value `{"stay": 2}` refers to stop 2 **on this route**, counting departure as stop 0. Its full registration is in the adjacent `registration` field. The generated pause uses no new relay, edge, model call or training step.

## What the checkers establish

### Errand

1. [The ordinary triangle](../unit-triangle.lang) works for arbitrary composable paths in `X : Type 1`. The longer route uses the [existing left unit and associator](../associator.lang). The [right unit](../unitors.lang) compares a composite with a constant roof. The theorem compares the direct removal to the **specified composite** of reassociation and left removal. It lifts the diagram into the space of points equipped with a path to the final point, fills a [cube](../comparison-cube.lang), and projects back. The middle edge upstairs is reflexivity.
2. [The stationary leg](../unit-frames.lang) in the total space is reflexivity. The canonical Glue lift from a frame back to itself still needs a comparison with that stationary leg. `identityBridge` supplies it. The two panels connect the ordinary unitors to the actual field and receipt on the canonical legs.
3. A `Joined` leg is a passage with a path comparing it to the direct lift. [The two unit laws](../unit-comparison.lang) take arbitrary such legs. Removing the pause recovers the supplied comparison along with the passage. [The lifting proof](../unit-lift.lang) uses the ordinary triangle to carry the comparison through [reassociation at an identity](../unit-pivot.lang). The first projection computes to the original associator. [A separate compatibility check](../unit-compatibility.lang) compares that construction with the earlier general three-handoff rotation, including their comparisons. Keeping this check separate lets the concrete route files stay within the compiler's memory limit.
4. [The triangle boundary](../unit-rotation.lang) specifies both paths between the two joined composites. [The delivery proof](../unit-delivery.lang) fills their square in the space of passages equipped with a comparison to the direct lift. Reading the field over the comparisons gives a dependent cube. Its coordinates vary the choice of removal, progress around the triangle and progress toward the direct lift. The field contains both the row and a receipt indexed by delivery identity.
5. [The registration layer](../unit-registration.lang) requires a path between the complete registrations. In the [generated example](route-1.lang), `join1at2` takes the received legs for relays 3 and 6 with `stay1at2` between them. `certified1at2` instantiates the row and delivery tag. The [action certificate](actions.lang) checks the full route against the requested permutation. The existing [pilot adapter](../journeys/registered.lang) ties that action to the original lift.

The [standalone path theorem](generic.lang) and the checked delivery square have different types. No uniqueness claim about arbitrary higher paths is needed.

### Rzk

[The Rzk construction](../unit.rzk.in) uses the directed leg, panel and three-leg cell from the earlier experiments. A pause has a constant role display while its receipt follows the ambient index path. `StayAt` requires registration equality. `UnitAt` indexes each unitor by its side and both charts. This also distinguishes the unitors when the charts agree.

`UnitCell` requires the two removals to start on the corresponding faces of a common cell and finish at one two-leg panel. It records the turn, a pasting for the longer route, a comparison of the routes and the dependent comparison to the direct leg. [The checked program](shared.rzk) instantiates this construction at the canonical compatible fillers. See `triangle-1-at-2`. This establishes the directed claim for those fillers. It does not assume an unrestricted directed composition operation.

## Inputs and outputs

The [input](shared.json) contains `plan`, `registry` and `charts`, with the [four-handoff limits](../pentagons/README.md#input-and-verification). Supply a filename or `-` for standard input. A graph may have up to 16 routes, 30 distinct relays and 31 visited registrations. Each route has at most four real handoffs. The proof considers one inserted pause per interior stop, independently. It leaves all graph edges in place.

| Selection | Output after both checks |
|---|---|
| No flag | A `route-unit-result-v1` report with the existing journey trace and the local triangles |
| `--errand N` or `--source N` | Standalone Errand source for original route number N, including all its triangles |
| `--rzk` | One Rzk program for the whole family |
| `--bundle` | A `route-unit-bundle-v1` object with the report, checker names, generic proof, action proof, pilot adapter, route sources and Rzk program |

Routes with fewer than two real handoffs stay in the journey report when a longer route qualifies. They have no local triangle. A request with no eligible route abstains with `no-adjacent-handoffs`. Selecting an ineligible route returns `route-not-eligible`. Selection happens after checking the whole family.

```sh
langc run units.lang prove units/varied.json --source 1
langc run units.lang prove units/conflict.json --source 0
```

The first command produces one triangle for a two-handoff route. The second abstains with `chart-disagreement`. Route 0 bypasses S-D1, but another branch reaches that stop with order `bca` where its declaration requires `bac`. A later compensating change would hide the error at the destination.

## Proof sizes

The [study](../unit-study.lang) runs both checkers before measuring the [serialized bundles](study.json). [A separate audit](../unit-audit.lang) replays the row at every stop, reconstructs the two trees, checks each relay's complete endpoints and code, and checks that the report covers each eligible route and interior stop exactly once.

| Graph | Real relays | Routes | Triangles | Errand bytes per route | Rzk bytes | Bundle bytes |
|---|---:|---:|---:|---:|---:|---:|
| [Mixed lengths](varied.json) | 7 | 3 | 6 | 99,519 to 104,845 | 37,210 | 500,414 |
| [Shared branches](shared.json) | 8 | 3 | 9 | 104,845 | 39,540 | 513,453 |
| [Full binary tree](../pentagon-examples.lang) | 30 | 16 | 48 | 107,233 to 107,346 | 122,641 | 2,142,267 |

The command formats the generic, action and route modules with the same Errand compiler before checking the text it returns. The pilot adapter stays byte-identical to the earlier journey example. Each bundle includes the shared generic theorem, action and adapter sources, standalone route files, Rzk source, report, JSON escaping and final newline. The numbers measure UTF-8 storage. They do not measure retrieval accuracy or model performance.

## Reproduce the checks

```sh
langc check --json unit-triangle.lang
langc check --json unit-compatibility.lang
langc check --json units/route-1.lang
rzk typecheck --json units/shared.rzk
langc run unit-tests.lang checks
langc run unit-tests.lang inputs
langc run unit-targets.lang checks
langc run unit-mutations.lang checks
langc run unit-tests.lang snapshots
langc run unit-study.lang study
```

The five suites cover 73 runtime checks. They include all six target orders, reordered declarations, short paths, the largest admitted family, and exact reproduction of the saved artifacts. [The 22 proof mutations](../unit-mutations.lang) require specific diagnostics. They include a forged equality between S-A1 and S-D1, a change to the slip alone, a swapped unitor with fixed endpoint charts, and a different receipt during the pause.

## Next experiment

**Retrieval under certified changes of grouping.** Give the same candidate several presentations with different parentheses and inserted identities. Use the certificates to group equivalent presentations before ranking. Compare the ranked results and evidence with the original frozen-vector run. Keep a real `abc` relay between different registrations as a negative control. Measure top-k stability, duplicate results, false merges and proof size.
