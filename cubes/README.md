# Coherence between route comparisons

A source can have several verified routes to one parcel. The [branch experiment](../branches/README.md) compares every alternative with the first route. Here we also ask whether comparing A directly with C agrees with going through B. Both Errand and Rzk check the answer at the assignment, at the field index and at the dependent field.

The [Q-A11 walkthrough](../GUIDE.md#coherence-between-route-comparisons) follows one receipt through the [Errand](Q-A11-receipt.lang) and [Rzk](Q-A11-receipt.rzk) proofs. Its decision, source, ordered routes and transfer statements match the reference export. The two receipt cubes add 13,800 and 8,137 UTF-8 bytes respectively.

## Replay

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Run from the repository root. Both examples work offline.

```sh
langc run routes.lang exportCubes Q-A11 roles bridges/labeled.json branches/registry.json
langc run routes.lang exportCubes Q-A11 guided bridges/blind.json branches/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
```

The first command uses supplied roles. The second replays frozen Qwen roles and uses guided vector retrieval. Reversing the registry rows and swapping every successor pair leaves the entire output byte-identical within each mode. The retriever still admits every required branch before constructing proofs. Unsupported fields receive no witness.

The opt-in `route-cube-bundle-v1` schema keeps the query result and adds a `cubes` list to each witness. Its numbers refer to that witness's `route.paths` in canonical order. Both Q-A11 fields have this list.

```json
[{"from":1,"to":0,"via":2},{"from":2,"to":0,"via":3}]
```

For `p` complete routes, keep the original `p - 1` branch comparisons and every distinct shortcut square. Use route zero as C. For each pair of consecutive alternatives A and B, add the A-to-B comparison and one cube. This gives `max(0, p - 2)` cubes per field and supporting source. Direct matches and families with fewer than three complete routes return an empty list. Q-A10 in the main registry has two routes and three shortcuts, so it has no cubes. The five width controls below use a separate fixed network for that query.

## Read the proof

Write `X` for the type of paths from the observed assignment to the registered one. A, B and C inhabit X, so a path between two of them is a square. Let `p` compare A with B, `q` compare B with C, and `d` compare A directly with C.

1. **Keep the middle route.** Each face carries the ordered histories of its two endpoints. An itinerary uses four registrations, padding the unused slots with the terminal. Admission allows at most three forwarding steps and rejects repeated keys. In [Errand](../cube-types.lang) the itinerary is a function from four positions to `Registration`. In [Rzk](../cube.rzk.in) it is a nested tuple. Both retain the record code, issuer, local code and slip.
2. **Supply a filler.** `Paste` requires a family `F(k)` of comparisons from A to `q(k)`, with `F(0) = p`. Its top `F(1)` is a candidate composite from A to C. The generated filler takes its registration from the first leg and its parcel from the second. Rzk checks the filler directly over the Dedekind interval. No general filling axiom is assumed.
3. **Check the two fixed sides.** For these admitted assignments, rebasing makes the parcel paths agree by computation. The bottom of the filler also agrees with `d`, and its right side is constant at C. The checker therefore accepts the same term at the stronger type of a path from `d` to `F(1)` in the space of comparisons from A to C. This is the identity cube.
4. **Check composition.** Errand also checks `composeCheck1` for every codomain `Y` and function `f : X -> Y`. It compares the ordinary `trans` of the two projected legs with the projection of the supplied top edge. Taking the identity function recovers composition in X. The proof uses `hcomp` in the generic codomain, which keeps normalization of the concrete assignment within the checker budget.
5. **Lift the cube.** Project each assignment onto the parcel key, retaining the occurrence and interval for receipts. At every position `k`, `liftCube` applies `liftSquare` to the corresponding index square. The outer `PathP` compares the direct and composite field squares. Its two inner dimensions carry the field at the varying key. A second boundary check also requires the A-to-B and B-to-C field faces.

The [planner](../route-graph.lang) and [renderers](../cube-errand.lang) use the same complete paths as [Rzk](../cube-rzk.lang). The [worker](../route-check.lang) rebuilds each transfer from its inputs. The [caller](../route-wire.lang) checks the mode, ordered task receipt and transfer summaries for each pair of jobs before assembling the response. If any pair fails, the caller publishes no witnesses.

The host supplies the registry, orders the routes and associates each history with a checked path. Both compilers check the encoded types and boundaries. A consistently wrong registry can still lead to a well-typed proof. These concrete squares are constant in their comparison dimension. This experiment establishes neither uniqueness for arbitrary paths nor coherence for every triple or every choice of reference.

## Proof sizes

Each cell shows the original and extended program sizes in UTF-8 bytes. Counts exclude the enclosing JSON. These are synthetic measurements with no new model calls. The [protocol](PROTOCOL.md) describes the controls.

### Four routes in the Q-A11 export

| Field | Errand | Rzk | Extra Errand | Extra Rzk |
|---|---:|---:|---:|---:|
| Tracking | 36,302 → 49,896 | 13,680 → 21,639 | +13,594 | +7,959 |
| Receipt | 36,794 → 50,594 | 14,539 → 22,676 | +13,800 | +8,137 |

[Paired Q-A11 measurements](Q-A11-sizes.json) use the same source, routes, field values and decision in both modes. The standalone files preserve the programs as emitted, including whitespace.

### Fixed Q-A10 receipt at five widths

| Complete paths | Shortcut squares | Cubes | Errand | Rzk |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 28,471 → 28,471 | 8,209 → 8,209 |
| 2 | 0 | 0 | 31,244 → 31,244 | 10,336 → 10,336 |
| 4 | 0 | 2 | 36,790 → 50,590 | 14,535 → 22,672 |
| 8 | 0 | 6 | 47,890 → 75,406 | 22,888 → 42,077 |
| 8 | 7 | 6 | 63,185 → 90,701 | 35,387 → 54,576 |

The [full measurements](sizes.json) also cover tracking. Each layout uses the same seven registry rows and source record as the [original study](../branches/README.md#proof-size). The first two controls have byte-identical programs. In the eight-route cases the receipt cubes add the same 27,516 Errand bytes and 19,189 Rzk bytes whether or not the seven shortcuts are present. The fixed-width example and the Q-A11 export have different record literals, so compare each with its own baseline.

## Verify

```sh
langc check --json cubes/Q-A11-receipt.lang
rzk typecheck --json cubes/Q-A11-receipt.rzk
langc run cube-example.lang receiptErrand
langc run cube-example.lang receiptRzk
langc run cube-example.lang study
langc run cube-study.lang study
```

The size driver checks each layout in its own process. Before printing the table, it requires the reference sizes to reproduce [every previous row](../branches/sizes.json).

```sh
langc check --json cube-types-laws.lang
langc check --json cube-plan-laws.lang
langc check --json cube-render-laws.lang
langc check --json cube-wire-laws.lang
langc run cube-tests.lang checks
langc run cube-tests.lang snapshots
langc run cube-tests.lang stress
langc run cube-mutations.lang checks
```

The [stress cases](../cube-batch.lang) include a family with path lengths 1, 3 and 3 and two shortcut squares. It has exactly one cube. Repeating dense jobs fills eight output positions in a deliberately uneven order. The last case corrupts the final request and requires empty standard output.

The [negative tests](../cube-mutations.lang) generate fresh checked programs and require a type error at a specific boundary. They substitute the wrong intermediate face in the first receipt cube, replace the direct face in the second tracking cube and change only the value supplied to the first receipt lift. Rzk receives a declaration for the alternate receipt so an unknown name cannot count as success.

## Next experiment

Give each relay an explicit permutation of sender, courier and recipient. Build three routes whose different permutations compose to the same action. Check agreement on an arbitrary three-slot field, then apply the result to names and disclosure settings. Change one relay while keeping the parcel and receipt fixed. A repeated name can hide a swap, so also test a field with three distinct values. This would exercise coherence when the action along a route changes data.
