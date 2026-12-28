# Replay the fresh issue offline

From a clean checkout, put the [pinned Errand compiler](../README.md#try-it-offline)
at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on
`PATH`. Run from the repository root. This uses the saved first replies.
No model server, network connection or API credentials are needed.

```text
langc run holdout-verify.lang verify
```

Expected output

```json
{"comparisons":28,"corruptionsRejected":22,"proofRuns":4}
```

The [verifier](../holdout-verify.lang) checks 28 byte comparisons.
They include recomputing the route orders, history states, marker
profiles and new transfers in both `nbe` and `classic` modes. Each
checker must accept the route and transfer proofs. Both must reject
eleven incorrect assertions at the expected definition with the
expected mismatch. A failed command alone cannot satisfy these checks.

The [experimental decision](results.json) is independent of replay
success. The scorer distinguishes `replicated`, `failed` and
`inconclusive` using the [original rule](PROTOCOL.md#decision-rule).
For the summary or individual comparisons, run either command.

```text
langc run holdout-score.lang score
langc run holdout-score.lang details
```

## Order of the freezes

1. [a86f4c5](https://github.com/MavenRain/cubical-inference-pilot/commit/a86f4c52fc1355fc7ea3f255f536a5e56b2b87f8) fixed the [protocol](PROTOCOL.md), [thread](thread.md),
   [facts](facts.txt), [pairings](pairing.json), [events](events.rzk),
   [individual assignments](key.json) and [expected fields](expected.json).
   The [reference](../holdout-reference.lang) enumerates distinct run
   assignments and compares literal columns. It uses no Qwen proposals.
2. [50609f3](https://github.com/MavenRain/cubical-inference-pilot/commit/50609f35953133b849bf69435b8f3cdd541f2c46) fixed the writer's [first wording](comments.json) and all
   [requests](requests.json). A new writing agent with no conversation
   history received only the shuffled fact cards and a short brief.
   Each request contains the unchanged [role instructions](../stated/roles.txt),
   the issue and one comment. The existing [reader](../ground-reader.lang)
   regenerated them byte for byte in an isolated export with the four
   study inputs under its original `grounding/` filenames.
3. [3df07c6](https://github.com/MavenRain/cubical-inference-pilot/commit/3df07c6d5bf1480974bd5587de06a0036a6ae804) saved all [16 first attempts](replies.jsonl) from the shared
   local Qwen service. There were no retries. The
   [offline adapter](../holdout-reader.lang) checks the original pairing,
   response order and format and reuses the original phrase check.
4. [2706b8b](https://github.com/MavenRain/cubical-inference-pilot/commit/2706b8bb47552865f8a5d6bf442ebc7c355db77b) saved the [span audit](audit.json), [proposal index](index.json),
   [14 initial histories](histories.rzk), [42 states](states.rzk)
   and [marker profiles](profiles.txt). A and E each have four initial
   histories. Each other pair has one. The [state equations](states-laws.rzk)
   bind the snapshots to the actual notices.
5. [b3002ce](https://github.com/MavenRain/cubical-inference-pilot/commit/b3002ce121961081a9b4c8304e5685c9ca835845) froze [both choices and every offer](questions.json).
   The [chooser](../holdout-ask.lang) ran with only the index and
   marker profiles as study data. Both [policies](../grouped-policy.lang)
   use the same possible histories.
6. [08211bc](https://github.com/MavenRain/cubical-inference-pilot/commit/08211bcfaaa24695a20b8cbb231d3127d21d486c) fixed [simulated answers](replies.json) based on each
   comment's explicit roles. [7fe4e8d](https://github.com/MavenRain/cubical-inference-pilot/commit/7fe4e8de0475d2fe36bd719ba01291c9f0c0029b) froze the [48 nonempty families](groups.rzk)
   in an export with only the index, profiles, questions and replies
   as study data. The [filter](../holdout-reply.lang) sees the answer
   to the chosen question. It has no access to the key in this step.
7. [448b69d](https://github.com/MavenRain/cubical-inference-pilot/commit/448b69d34a612469f9b9a5e73c3e6b14dfa22ecc) introduced the [new assertion](assertion.rzk) and
   [queries](queries.rzk). [3c31cf2](https://github.com/MavenRain/cubical-inference-pilot/commit/3c31cf21bed8e3f5b059453baa616428cee99a21) recorded the [transfer trace](answers.txt).
   The [transfer](../holdout-transfer.lang) used only the Rzk definitions,
   [saved migrations](saved.rzk), states, groups, assertion and queries.
   It could not read the comments, questions, key or expected answers.
8. [75354bc](https://github.com/MavenRain/cubical-inference-pilot/commit/75354bcf1dbc7ff0a1acfa1b9db406a0c5a1b0b2) added the [comparison](comparison.rzk), [proofs](laws.rzk),
   [per-stage details](details.json) and [score](results.json).

## Trace the two informative pairs

For A, the two bits in `nn` and `ny` refer to the unmatched upgraded
roles in P and D, in that order. A `y` retains that proposal. The
single no leaves `nn` and `ny`. The list no keeps only `nn`.
`determined-A` proves that the one reply determines the same initial
history and both updates. `recovered-A` and `held-A` show the difference
for every type, value and starting slot. `supports-either` gives two
possible ways to answer yes. This is a logical example. The observed
list reply was no.

For E, both bits concern comment F. They encode upgraded 2 and
unrelated 2. At correction, the single no leaves `nn` and `ny`.
`separate-E` proves these histories cannot be equal by inspecting the
run from 2 to 3. `agrees-E` proves their two field outputs agree.

The [scorer](../holdout-score.lang) checks each transferred value
against the votes of its surviving histories and rebuilds the literal
reference from its independent run pairs and dispute status. Its
laws are inline because this compilation unit already uses the pinned
compiler's 64 source files. A proof certifies what follows from the
encoded roles. Accuracy against the independent key is a separate
measurement, and neither check measures real maintainer responses.
