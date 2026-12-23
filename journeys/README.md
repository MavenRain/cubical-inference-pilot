# Handoff-by-handoff dependent paths

A shipment goes through S → H → X → Z. Swap the first two roles at H, then undo the swap on the way to X. The recipient gets the expected fields and the same receipt. Who held each role at H?

This experiment records an independent **role chart** at each registration. A chart says where the original sender, courier and recipient belong at that stop. The pilot checks every visit, builds a dependent path for each handoff, and compares their composite with the [single lift of the requested action](../actions/README.md).

## Reproduce it offline

Use the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Run from the repository root. The examples are synthetic. No training, inference or model server is involved.

```sh
langc run journeys.lang compose actions/three.json actions/registry.json journeys/charts.json
langc run journeys.lang compose actions/four.json branches/registry.json journeys/charts.json --bundle
```

The [three-route result](result.json) contains the complete action report and one trace per route. Every visit includes the registration, cumulative chart, role labels, names and disclosure settings. Traces include the starting point and each real arrival. A zero-handoff route has one visit.

Now use the [compensating edits](compensated.json) on the same registry.

```sh
langc run actions.lang transfer journeys/compensated.json actions/registry.json
langc run journeys.lang compose journeys/compensated.json actions/registry.json journeys/charts.json --bundle
```

The first succeeds. The second exits 2 with empty standard output. Standard error identifies the first conflicting registration.

```json
{
  "status": "abstained",
  "reason": "chart-disagreement",
  "at": {
    "source": "H-A11",
    "alias": {"issuer": "RELAY", "code": "A-11", "slip": "H-V-A11"}
  },
  "expected": "cab",
  "actual": "cba"
}
```

| Stop | Original chart | With the two edits | What happens |
|---|---|---|---|
| S | `abc` | `abc` | Same source |
| H | `cab` | `cba` | Julian and Wesley exchange positions and settings |
| X | `bca` | `bca` | The second edit restores the expected order |
| Z | `cab` | `cab` | Same result and receipt `R-A11` |

Each three-letter code gives the **destination** of each original slot. A relay code is local to one edge. A chart is cumulative from the source. The [walkthrough](../GUIDE.md#handoff-by-handoff-dependent-paths) follows the actual names and settings.

## Input and output

1. The [action plan](../actions/three.json) specifies the card, field settings, target and a code for every directed handoff. Use `-` for a plan on standard input.
2. The [registry](../actions/registry.json) supplies the evidence for every branch. The [action input contract](../actions/README.md#input-contract) still applies, including the limit of three handoffs per path and eight paths.
3. The [chart table](charts.json) has schema `role-charts-v1`. Its `charts` array must contain exactly one `{"at": registration, "code": permutation}` per visited registration, at most 15. The complete registration includes source, issuer, local code and slip. Shared registrations have one expectation across all visits. The starting chart must be `abc` and each terminal chart must match the requested target.

The [host check](../journey-plan.lang) validates coverage before selecting a mismatch. Missing, extra, repeated or stale registrations give `chart-coverage`. Malformed tables give `invalid-charts`. Both exit 3. Earlier graph, evidence and action failures take precedence. A valid table with a wrong assignment produces the exit 2 refusal above.

`langc run journeys.lang replay` accepts one JSON object on standard input with exactly three keys, `plan`, `registry` and `charts`. Each value is the corresponding complete wire document. It runs the same checks and returns the summary.

For an admitted request, `compose` checks all four programs before releasing any output. `--errand` (also `--source`) prints the journey program. `--rzk` prints the directed proof. `--bundle` returns a `route-journey-bundle-v1` object with `result`, `checkedBy` and the four source strings below.

| Key | Saved program for three routes | Check |
|---|---|---|
| `errand` | [three.lang](three.lang) | The actual handoffs, their fields and the comparison with a single lift |
| `pilotErrand` | [registered.lang](registered.lang) | Specialization to the pilot's concrete slot equivalences |
| `actionErrand` | [actions/three.lang](../actions/three.lang) | The existing action, route comparisons, cubes and endpoint checks |
| `rzk` | [three.rzk](three.rzk) | The corresponding directed paths and explicit fillers over the Dedekind interval |

```sh
langc check --json journeys/three.lang
langc check --json journeys/registered.lang
langc check --json actions/three.lang
rzk typecheck --json journeys/three.rzk
```

## How the dependent paths compose

**Errand.** A [frame](../journey-frame.lang) identifies a stop's slots with the destination slots. For a cumulative chart `p` and requested action `q`, the frame first undoes `p`, then applies `q`. At the destination it is the identity. Reading the final field through a frame recovers the presentation at that stop.

- `leg` is a `PathP` over a line of slot types built with `Glue`. The field has arbitrary value type `A` and travels with a receipt indexed by delivery identity. `stepLaw1` checks the cumulative code and both endpoint displays against the relay on S → H.
- [`received` and `stitch`](../journey-edge.lang) retain the supplied paths. `Joined` pairs a path in the total space of slot types and fields with its comparison to the direct crossing. The comparison uses a square with the two legs on the bottom and right, a constant left edge, and a direct top. `compareRoof` relates this top to cubical composition via `hcomp`.
- `assembled2` joins the three registered legs from left to right. `compare2` specializes the comparison to the requested row and delivery receipt. `carried` projects a dependent section from a total path. `sectionLaw` projects the comparison itself, giving a `PathP` between dependent sections as the underlying slot line varies.

To read the last statement for path 2, instantiate it with the following term, where `r : SlotProofs`, `A : Type 0` and `v : Triple A`.

```text
sectionLaw r A deliveryTag (intent A requested) v
  (assembled2 r A deliveryTag (finalRow A v))
```

The comparison is universal in the equivalence evidence `r`. The separate `pilotLaw` in [registered.lang](registered.lang) uses `registered` to identify the single lift with `movement permutationPath deliveryPayload`. Separate checks keep the largest graph within the pinned compiler's memory limit. The generator supplies the common definitions and target. Check the entire bundle to verify the concrete instance.

**Rzk.** In [the template](../journey.rzk.in), `EdgeChart` constrains the two endpoint displays. `LegAt` indexes each leg by its two registrations. `Corners` checks the field and receipt at both ends of each supplied leg. `Fill` pairs that check with a square whose bottom and right sides are exactly those legs. `paste-legs` reads the top at `k = 1`. The explicit `panel` fills this particular boundary. In the [generated program](three.rzk), `hop-1` uses the endpoint of `step-law-1`, `assembled-2` uses the registered legs, and `compare-2` connects the result to `movement`. This construction assumes no general composition operation for arbitrary directed paths and no uniqueness of fillers. Use Rzk 0.11.5's default checker. Its optional classic checker rejects an earlier receipt-square definition.

## What the endpoint misses

```sh
langc run journey-study.lang study
```

The [saved study](study.json) keeps the source chart `abc`, terminal chart `cab`, graph and receipt fixed. Each of D, H, X and Y receives one of six trial charts. For an edge from trial chart `p` to trial chart `q`, the [experiment](../journey-trials.lang) computes the relay as `firstThen (inverse3 p) q`. It relinks every route and checks the reconstructed charts against the trial before comparing with the frozen table. Every trial reaches the requested endpoint by construction.

| Assignments in each graph | Tested | Endpoint passes | Repeated names at all stops | Distinct settings at all stops | Exact charts at all stops |
|---|---:|---:|---:|---:|---:|
| All combinations | 1,296 | 1,296 | 16 | 1 | 1 |
| Exactly one changed station | 20 | 20 | 4 | 0 | 0 |

Both graphs gave the same counts. The second row is a subset of the first. With display names `Edith, Jay, Jay`, each intermediate stop can exchange the two Jays without a visible change. That gives 2⁴ = 16 assignments including the original. The settings `full, initials, omit` distinguish all three roles. The experiment checks agreement between the settings test and the chart test on every trial.

The [study driver](../journey-study.lang) batches the 6⁴ assignments by the first intermediate chart to stay within the evaluator's step limit. These are in-memory checks of the finite admission logic. The example exports and mutation tests separately exercise the proof checkers. The counts measure this constructed family of cancelling changes. They do not estimate retrieval accuracy.

## Scope and regression checks

The caller supplies the trusted charts. If a relay and its expected chart are changed together, the declaration may validate. The proofs concern the supplied data. They cannot tell who authorized the chart or whether a real delivery occurred. The report includes unredacted names even for `omit`, so use synthetic inputs.

```sh
langc run journey-tests.lang checks
langc run journey-tests.lang inputs
langc run journey-tests.lang stress
langc run journey-tests.lang snapshots
langc run journey-targets.lang checks
langc run journey-mutations.lang checks
```

The tests cover all six requested permutations, reversed declarations, zero through three handoffs, eight paths with fourteen directed edges, and changes to checked proof terms. The [mutation suite](../journey-mutations.lang) requires an ordinary checker diagnostic at the expected boundary. A crash or parse error fails the test.

## Next experiment

**Compare the two ways to parenthesize three handoffs.** Construct both `(p · q) · r` and `p · (q · r)` from the same registered legs. Transport the field and indexed receipt along their associativity witness. Then check that their two comparisons to the direct lift agree along this witness. A useful negative control would supply a different inner face while keeping both endpoint displays fixed.
