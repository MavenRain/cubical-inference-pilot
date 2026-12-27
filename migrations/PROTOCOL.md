# Same endpoints, different migrations

**M3 integration test.** Follow the [frozen roadmap](https://github.com/MavenRain/cubical-inference-pilot/blob/e61da5675554bf3acd31f1cd551d163bf7f49760/ROADMAP.md#current-experiment). Use supplied facts only. No training, language model or live GitHub data.

> After upgrading the CSV importer our `tag,tag` regression now checks the wrong tag. Both headers are still present. Can we move the assertion using the migration log? If the log is incomplete, please leave it unassigned.

## Inputs

Both outer endpoints are exactly the same two-column schema with no identity evidence. An importer can log a stable column stamp before and after a rewrite. [Logs](logs.txt) have a storage ID, the two old observations in physical order, then the two new observations. `ivy` and `ash` are distinct opaque stamps. `blank` means no observation for that position. `disputed` means incompatible observations there. Stamps persist across a chain within this synthetic issue.

A usable snapshot names each stamp exactly once. Require that on **both** sides, even when one position seems recoverable. A chain also requires exact agreement on the shared snapshot. Withhold on missing evidence, duplicate stamps, conflict or disagreement between steps. No guessing by header or ordinal. Never restart a lost value.

[Routes](routes.txt) specify one migration or two in application order. The first four logs cover both possible stamp orders on both sides. Include all eight compatible pairs of these four and four invalid chains. The remaining eight single steps exercise each side of the input checks. In particular, `m02+m04` is two compatible exchanges. Repeating `m02` twice contradicts the first step's output log.

[The separate key](key.txt) specifies the expected **position** or `hold`, first for an attachment at the right (second) source column, then for an attachment at the left. These hand-written answers precede the transport implementation. The key is for scoring only.

## Freeze and decision

1. Freeze these files, [the schema](view.rzk), the typed witnesses and their endpoint laws before defining any assertions. The encoder may see only a log's two snapshots and a storage name. Log IDs may name terms. They cannot select the result.
2. Use a single extension over the two incident Dedekind edges `(i,0)` and `(1,j)`. At the shared point the two raw snapshots are visible. Prove both outer endpoints reduce to the same closed value. As a control, restrict the same square to `(t,t)` and check whether the logs remain observable.
3. Add two different regression assertions later. Apply one generic lift to either input. Require the surviving payload intact in its computed slot, with a typed link through the intermediate stamp. Compute both one- and two-step results in Rzk without supplying a destination. Give the structured baseline identical observations. Match positions and payloads independently of the route labels.
4. Check identity, exchange and cancellation, including the shared snapshot requirement. Reject a deliberately wrong destination. Compare the full output, report all errors and distinguish a two-edge action from action along a single interval. Identify any separately supplied map or choice. A tie establishes no accuracy gain.
5. Stop after the mechanism test. Explain exactly what information the computation uses. If it still depends only on the endpoints, record the obstruction. Do not expand the corpus or tune prompts.
