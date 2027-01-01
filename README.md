# Cubical inference pilot

[Current experiment](ROADMAP.md#current-experiment) · [Five research milestones](ROADMAP.md#milestones-in-order) · [Try it offline](#try-it-offline)

**GitHub issue triage.** After an upgrade, which parts of an earlier regression test can a maintainer reuse? What evidence justifies that decision, and when should the system withhold a check?

**[Choosing a migration from a ticket.](catalog/README.md)** Exact lookup and Qwen each chose correctly on three of four synthetic GitHub issues. Qwen resolved a discussion with two jobs and recovered both supported checks. Exact lookup recovered one. The shared command check blocked Qwen’s line-width mistake. Checked and ordinary transfer agreed throughout. [Predictions](catalog/answers.json) · [Scores](catalog/results.json) · [Replay](catalog/REPLAY.md).

**[One flag, two GitHub follow-ups.](follow/README.md)** The same saved rename worked in both projects without another model call. With four on the command line, both releases used four spaces in a clean project and eight where JSON had its own setting. Unconditional substitution made one false assertion. Ordinary transfer and checked transport both withheld it. [Predictions](follow/answers.json) · [Runs](follow/runs.json) · [Replay](follow/REPLAY.md).

**[Carry a value the reader never saw.](carry/README.md)** Qwen matched two Biome option names with the caller’s width hidden. The saved mapping accepted six spaces later and preserved the new JSON file’s data. Copying failed and omission used two spaces. The full reader also got six right. Ordinary and checked transfer tied under both readings. [Decisions](carry/answers.json) · [Scores](carry/results.json) · [Replay](carry/REPLAY.md).

**[A rename that matters on the new release.](logging/README.md)** Qwen found Prettier’s new option but changed the caller’s `warn` to the default `log`. Both transfers withheld the command. Copying and omission printed unwanted progress. Only the independent reference preserved the effect. [Decisions](logging/answers.json) · [Scores](logging/results.json) · [Replay](logging/REPLAY.md).

**[Infer a changed command from two manuals.](option-map/README.md)** Qwen replaced Ruff’s `--show-source` with `--output-format full` in one reading. Literal copying failed. Ordinary and checked transfer both reproduced the diagnostic on a new input and held an unsupported request for exactly three lines above it. Dropping the flag also worked on the new release. [Mapping](option-map/mapping.json) · [Scores](option-map/results.json) · [Replay](option-map/REPLAY.md).

**[One real issue, one reading, a different input.](real-issue/README.md)** A maintainer’s new Angular template worked on Prettier 3.0.3, failed on 3.1.0 and worked again on 3.2.0. The two successful versions produced different bytes. Given one frozen Qwen reading, ordinary and checked transfer both carried the successful-exit check and withheld exact output preservation. The maintainer’s snapshot confirmed the new layout. [Decisions](real-issue/answers.json) · [Runs](real-issue/runs.json) · [Replay](real-issue/REPLAY.md).

**[Which flag switches preserve the test?](cache-state/README.md)** Two workers rendered identical previews and passed the same constant-setting checks. One saved a result that the other discarded. Recording what each call left in the cache recovered **three more valid transfers**. Ordinary composition and checked transport each released all seven valid checks and withheld the one failure. [Scores](cache-state/results.json) · [Traces](cache-state/traces.json) · [Replay](cache-state/REPLAY.md).

**[A flag migration can preserve the page and break the test.](cache-transfer/README.md)** Changing the old flag from on to off rebuilt the preview twice. Applying the saved mapping to each call gave off then on. The second call reused a result, even though the rendered text matched. Both scoped lookup and checked transport released the two constant tests and held both switches. [Scores](cache-transfer/results.json) · [Traces](cache-transfer/traces.json) · [Replay](cache-transfer/REPLAY.md).

**[Let Qwen order the tickets and the CI trace decide the answer.](fresh/README.md)** On eight fresh synthetic issues, the model order recovered **10 of 13 justified checks in 22 reads**. Cosine recovered **7 in 27 reads**. Both held the three requests with no supported source, and neither released an incorrect answer. [Scores](fresh/results.json) · [Model costs](fresh/timing.json) · [Replay](fresh/REPLAY.md).

For `j1-remote`, the old flag was off. Qwen put the only usable source first but suggested leaving the flag off. Both histories in [the remote trace](fresh/attachments/j1-b.json) show that the new flag has to be **on** to preserve cache reuse. All three gains over cosine involved correcting the model's proposed flag.

The [earlier benchmark](scan/README.md) used familiar issues. The [fresh test](fresh/README.md#what-changed-in-this-test) used independently written reports and an executable reference. The [proposal audit](fresh/audit.json) found six exact answers among 18 proposed assertions. Checked transport and ordinary lookup agreed. The [next test](ROADMAP.md#current-experiment) asks whether consulting Qwen only for competing matches can identify the right job when either command would work.

The [configuration study](config/README.md) explains why a flag can reverse while the expected behavior stays fixed. The same agreement rule covers [CSV histories](old-citation/README.md). A proof can validate a transfer even when the starting evidence is mistaken.

A [saved history](updates/README.md) lets us apply later evidence and move a new assertion without rereading the issue. Earlier studies explain [how the readers lost that distinction](stated/README.md), [why partial evidence can suffice](partial/README.md), [which runs to compare](selection/README.md), [how to extract the cells](probes/README.md), [why identical headers can hide different migrations](migrations/README.md) and [why a regression assertion can travel while a log stays with a CI attempt](tickets/README.md).

The first sixteen commands replay the [catalog comparison](catalog/REPLAY.md), the [two follow-ups](follow/REPLAY.md), the [Biome comparison](carry/REPLAY.md), the [Prettier logging study](logging/REPLAY.md), the [Ruff migration](option-map/REPLAY.md), the [Prettier issue](real-issue/REPLAY.md), the [cache-state comparison](cache-state/REPLAY.md), the [two-call test](cache-transfer/REPLAY.md), the [fresh issue study](fresh/REPLAY.md), [bounded search](scan/REPLAY.md), the [CI trace comparison](ci/REPLAY.md), [two readings](agreement/REPLAY.md), the [wording comparison](wording/REPLAY.md), the [direction check](veto/REPLAY.md), the [frozen reader](notes/REPLAY.md) and the [supplied baseline](reuse/REPLAY.md). The remaining commands replay earlier studies. Use the pinned Errand compiler, Rzk 0.11.5 and SQLite on `PATH`.

```text
langc run catalog-verify.lang verify
langc run follow-verify.lang verify
langc run carry-verify.lang verify
langc run logging-verify.lang verify
langc run option-verify.lang verify
langc run issue-verify.lang verify
langc run state-verify.lang verify
langc run cache-verify.lang verify
langc run fresh-verify.lang verify
langc run scan-verify.lang verify
langc run ci-verify.lang verify
langc run agreement-verify.lang verify
langc run wording-verify.lang verify
langc run veto-verify.lang verify
langc run notes-verify.lang verify
langc run reuse-verify.lang verify
langc check --json config-glue-laws.lang
langc run config-verify.lang verify
langc run oldcite-verify.lang verify
langc run holdout-verify.lang verify
langc run grouped-verify.lang verify
langc run clarify-verify.lang verify
langc run ground-verify.lang verify
langc run dispute-verify.lang verify
langc run update-verify.lang verify
langc run stated-verify.lang verify
langc run partial-verify.lang verify
langc run select-verify.lang verify
langc run probe-verify.lang verify
langc run migration-verify.lang verify
langc run ticket-verify.lang verify
```

## Earlier experiments

The original pilot turns a sentence about a loan, a delivery or a hiring decision into a checked change of coordinates. Frozen Qwen proposes who did what. A small circuit outside the model maps the order in which people appear to their roles. A dependent path (`PathP`) carries a field through that change. There is no training or weight editing.

> Paz received a parcel that Nora sent via courier Theo.

| Field | In the sentence | In sender, courier, recipient order |
|---|---|---|
| Names | Paz, Nora, Theo | Nora, Theo, Paz |
| Disclosure settings | omit, full, initials | full, initials, omit |

The same map, `cab`, works on both rows. The second row can be computed after inference without another model call.

[Generic semantic frames](frames/README.md) now cover loans, deliveries and hiring from supplied bindings. The same interpreter carries a hiring record ID from “Alice hired Bob” to “Bob was hired by Alice” and refuses it for “Alice considered hiring Bob.” [See the eight decisions](frames/results/hiring.jsonl).

[Automatic path synthesis](synthesis/README.md) tests frozen Qwen on 57 sentence pairs. On the 18 fresh pairs, requiring two readings to agree gave 11 exact decisions and withheld seven. It preserved six of nine expected transfers without a false transfer. [Replay the results offline](synthesis/REPLAY.md) or inspect [a checked proof from a mistaken reading](synthesis/results/false-grant-D25.json).

[Cross-domain generalization](domains/README.md) tests the same frozen pipeline on ownership and scheduling. Requiring agreement yielded 15 exact decisions on 24 sales pairs and eight on 24 lesson pairs. It transferred 25 of 44 expected values without a false transfer. [Replay the four batches](domains/REPLAY.md) or compare the same violin sale with [matching](domains/ownership-O11.json) and [different](domains/ownership-O14.json) sale IDs.

[Path-native retrieval](ranking/README.md) gives each field one candidate slot. On the primary synthetic delivery bank with supplied roles, cosine recovered 80 of 100 fields. Structured and path ranking both recovered all 100. With frozen Qwen roles, both recovered 95. No false transfers occurred. Preselection path checks changed no decisions relative to structured matching. [Replay the four comparisons](ranking/REPLAY.md) or inspect how a changed receipt leaves [tracking intact](ranking/Q-A02-field-tracking.json).

[A fixed neural circuit](neural/README.md) now computes the three-person change of coordinates and moves disclosure settings alongside frozen Qwen. It matched the symbolic reference on all 110,592 bounded inputs. On 36 fresh pairs both methods made 13 of 18 required transfers, refused all 18 negatives and missed five transfers after reading errors. [Replay all 12 outputs](neural/REPLAY.md) or inspect [two false transfers that passed both checkers with deliberately wrong readings](neural/control-results.json).

[Copying names versus labeling numbered mentions](mentions/README.md) compares two frozen Qwen prompts on the same 48 new delivery pairs. Copying recovered 6 of 24 transfers with no false transfers. Numbering recovered 2 and made one false transfer. [Both checkers accepted that false transfer](mentions/README.md#why-a-checked-action-can-be-wrong) under the mistaken roles. In ten of the copy reader's 18 misses, only the status was wrong. [Replay the study](mentions/REPLAY.md).

[Isolating event status](status/README.md) tested 72 new pairs. One extra request per admitted sentence raised faithful transfers from 6 to 10 of 36. It also approved [a correct movement based on reversed roles](status/README.md#how-j03-passed-both-checkers), so we kept the joint reader. [Replay all 14 outputs](status/REPLAY.md).

[Checking shipment direction](direction/README.md) caught the earlier reversal in regression. On 72 fresh pairs it stopped only a faithful transfer. The joint reader, separate status and guarded method made 7, 13 and 12 faithful transfers out of 36 respectively. The joint reader labeled 57 of 60 dispatches as planned. [Replay all 22 outputs](direction/REPLAY.md).

[Recognizing dispatch in one request](dispatch/README.md) raised faithful transfers from 4 to 20 of 36 on 72 fresh pairs. The revised instruction also made two false transfers and approved three mistaken readings. Both proof checkers accepted all three actions. We kept the original reader. [Replay all 16 outputs](dispatch/REPLAY.md).

[Recognizing dispatch without changing roles](clauses/README.md) reuses one original Qwen reply per sentence. On 72 fresh pairs the check raised faithful transfers from 6 to 20 of 36, kept all six previous successes and refused all 36 negatives. It fully repaired only one of 18 earlier misses. [Inspect the 41 corrections](clauses/EVIDENCE.md) or [replay all 17 outputs](clauses/REPLAY.md).

[Dispatch in independently written reports](reports/README.md) tested the same rule on 72 new pairs from a writer who never saw it. Only four of 80 dispatches and departures matched. Faithful transfers rose from 6 to 7 of 36 with no losses or false transfers. Of 29 misses, 25 had the right people in every role. [Inspect the four corrections](reports/EVIDENCE.md) or [replay all 31 outputs](reports/REPLAY.md).

[Frozen embeddings for shipment status](contrast/README.md) raised faithful transfers from 4 to 32 of 36 on another 72 pairs. The comparison misread three plans as completed shipments and authorized two false transfers. We kept the dispatch check. [See why both checkers accepted CF09](contrast/README.md#what-the-proofs-missed), [inspect all 94 decisions](contrast/EVIDENCE.md) or [replay the study](contrast/REPLAY.md).

[Checking for explicit intention](intent/README.md) prevented 10 of 16 false transfers while keeping all 26 faithful transfers on 84 fresh pairs. The six remaining false transfers all involved “will”. [See why “sent” and “will send” produced identical proofs](intent/README.md#one-compass-four-reports). The baseline stays in place. [Compare the 12 matched groups](intent/MATCHED.md) or [replay all 41 outputs](intent/REPLAY.md).

[Adding a future shipment reference](future/README.md) cut false transfers from 11 to 4 on 96 new pairs and kept all 23 faithful transfers. The baseline made three faithful transfers with no false ones, so that study retained it. [See why “sent” and “will send” can have the same proofs](future/README.md#a-tapestry-sent-today-or-promised-for-later), [inspect the 144 eligible reports](future/EVIDENCE.md) or [replay 48 records](future/REPLAY.md).

[Checking the proposed sender’s verb](sender/README.md) cut false transfers from 18 to 5 and preserved all 23 faithful transfers on 96 fresh pairs. The five remaining false transfers were commitments to ship later. The baseline made two faithful transfers and no false ones, so that study retained it. [Compare two identical proofs](sender/README.md#one-basket-two-identical-proofs), [inspect 143 eligible reports](sender/EVIDENCE.md) or [replay the study](sender/REPLAY.md).

[Requiring a quotation](quote/README.md) cut false transfers from 24 to 6 on 96 fresh pairs. It also cost two faithful transfers, leaving 25. All six errors quoted an entire sentence about a future shipment. The baseline made two faithful transfers and no false ones, so that study retained it. [See why three different sentences pass the same proofs](quote/README.md#one-racket-three-identical-proofs), [inspect 146 eligible reports](quote/EVIDENCE.md) or [replay 51 records](quote/REPLAY.md).

[Asking about each named person’s action](named/README.md) passed the M5 decision rule on 96 fresh pairs. **Named is now the M5 research reference.** It made 29 faithful transfers and no false ones. Quoted made 28 faithful transfers and eight false ones. All gains were on matched reports. Both prompts issued the same 13 transfers on independently worded pairs. [Inspect ten approvals for one lantern](named/README.md#one-lantern-and-four-readings), [trace 139 eligible reports](named/EVIDENCE.md), [replay 53 outputs](named/REPLAY.md) or see the [next test](ROADMAP.md#current-experiment).

[Reading the sender and courier again](rebind/README.md) improved faithful transfers from 19 to 22 on matched pairs and reduced them from 19 to 18 on independently worded pairs. False transfers fell from four to one across 96 fresh pairs. **Named remains the reference** because the independent sample lost a faithful transfer. [See why two checked proofs still allowed the wrong transfer](rebind/README.md#one-spatula), [trace all 202 reports including controls](rebind/EVIDENCE.md), [replay 53 outputs](rebind/REPLAY.md) or see the [next test](ROADMAP.md#current-experiment).

## Try it offline

Use the [Errand compiler build instructions](https://github.com/MavenRain/errand-lang/blob/2d780b6979a82f694330d180a5b9863e51c69ec1/README.md#building-the-compiler) and put `build/langc` on `PATH`. Run these commands from the root of this repository. They need no model server.

```sh
langc run pathc.lang demoDelivery
langc run pathc.lang applyDelivery cab omit full initials
langc run tests.lang checks
```

Browse the [loan](example-loan.rzk) and [delivery](example-delivery.rzk) proofs directly, or put [Rzk 0.11.5](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) on `PATH` to regenerate them.

```sh
langc run pathc.lang demoDelivery --rzk
langc run pathc.lang demoDelivery --bundle
langc run dual-tests.lang dual
```

The bundle contains two distinct witnesses. Rzk checks a dependent line of presentations over its Dedekind interval. Errand checks transport along a loop of slot types with a De Morgan interval. The [guide](GUIDE.md) explains both constructions, their limits, and how to run live inference locally.

**What does a checked result mean?** The action carries the exact inputs to the declared outputs. Qwen can still misread a sentence. In the [first diagnostic](diagnostic-baseline.tsv) it treated a planned delivery as completed, and both proofs passed. A separate occurrence check caught that case. The [guarded diagnostic](diagnostic-guarded.tsv) matched all 14 original examples and 12 fresh examples. These are small, hand-written tests.

## Path-valued semantic retrieval

The [original retrieval milestone](https://github.com/MavenRain/cubical-inference-pilot/milestone/1) began with **automatic alignment**. Compare the sentence above with “Theo delivered Nora's parcel to Paz.” The two extractions agree on sender, courier and recipient. The aligner finds the change from `[Paz, Nora, Theo]` to `[Theo, Nora, Paz]` and constructs a [checked dependent path](examples/alignment.rzk). No permutation codes are required from the caller.

```sh
langc run pathc.lang demoAlignment
langc run pathc.lang align examples/borrower-first.json examples/lender-first.json
langc run pathc.lang retrieve examples/recipient-sender-courier.json examples/swapped-roles.json examples/courier-sender-recipient.json
```

The search skips candidate 1 because the sender and courier traded roles. It returns a path for candidate 2. Append `--bundle` with Rzk available to receive both checked proof programs per match. See the [alignment and retrieval guide](GUIDE.md#automatic-alignment) for live comparisons, file formats and tests.

### Dependent semantic fields

**Can the receipt follow the path?** Suppose Paz received a book that Nora sent via courier Theo on Monday. On Friday, Theo delivered Nora's bicycle to Paz. The participants align perfectly. Copying Monday's receipt to Friday's delivery would be a mistake.

Each field now has its own type of owner. The caller supplies parcel and delivery evidence separately from Qwen's role assignment. These examples all start with the [book record](examples/fields/book.json).

| Target | Roles align | Tracking number | Receipt |
|---|---|---|---|
| [Same delivery, different word order](examples/fields/same-delivery.json) | Yes | `T-17` | `R-28` |
| [Another delivery of the same parcel](examples/fields/later-delivery.json) | Yes | `T-17` | Withheld, different event |
| [Bicycle](examples/fields/bicycle.json) | Yes | Withheld, different parcel | Withheld, different parcel |

```sh
langc run pathc.lang transferTracking examples/fields/book.json examples/fields/later-delivery.json
langc run pathc.lang retrieveReceipt examples/fields/same-delivery.json examples/fields/bicycle.json examples/fields/later-delivery.json examples/fields/book.json
```

The search returns candidate 3 with a checked `PathP`. See [how to add evidence and inspect the proof](GUIDE.md#dependent-semantic-fields) or read the standalone [tracking](examples/fields/tracking.rzk) and [receipt](examples/fields/receipt.rzk) witnesses. A proof checks the consequences of the supplied evidence. Its accuracy still depends on the source of that evidence.

### Three-way coherence

Does a field arrive at the same place when it goes through a third record? In this example only the first record contains the receipt. The [middle record](examples/fields/via.json) changes the order of the names once, and the last record changes it again.

```sh
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/via.json examples/fields/same-delivery.json
```

The two steps `bac` then `bca` agree with the direct move `cba`. Both routes carry `R-28` at the same delivery identity. Replacing the middle record with `later-delivery.json` blocks the receipt at the first step, even though the endpoints still agree. A tracking number can cross that same detour.

The [coherence guide](GUIDE.md#higher-dimensional-coherence) shows how to check the four edges of this square. The [standalone Dedekind proof](examples/fields/coherence.rzk) uses a `PathP` between dependent paths.

### Frozen-vector retrieval benchmark

Can the nearest sentence supply the right **field**? In [32 synthetic queries](benchmark/README.md), 40 of 64 tracking and receipt requests had a valid answer. Frozen Nomic nearest-neighbor retrieval made 33 correct and 31 false transfers. Checking its nearest annotated candidate against the field policy kept the 33 correct answers and refused the rest. Scanning all 16 sources recovered the other seven valid answers. Errand and Rzk checked the 43 eligible source transfers, including repeats.

```sh
langc run benchmark.lang compare policy
langc run bench-tests.lang replay
```

These commands use cached vectors and SQLite. The benchmark supplies roles and evidence to isolate retrieval from extraction. The policy determines eligibility. Proof checking verifies each accepted transformation under those assumptions. See the [protocol](benchmark/PROTOCOL.md), [audit](benchmark/audit.json) and [cost measurements](benchmark/README.md#where-the-time-went).

### Hybrid vector-to-path retrieval

In a [fresh test with 48 sources and 96 queries](hybrid/README.md), a frozen Nomic embedding picks **four** candidates per query. A delivery can share a parcel with the query and still refer to a different event. The retriever can carry the tracking number along a dependent path while refusing the receipt. A catalog-wide conflict check can veto a field even when a disagreeing record ranks fifth or lower.

| Query roles | Screen nearest | Screen four | Scan all 48 |
|---|---:|---:|---:|
| Supplied | 68 | **97** | 112 |
| Frozen Qwen | 65 | **92** | 104 |

Counts are correct transfers out of 112 answerable requests. Each screened method refused all 80 unanswerable requests. Unconditional nearest-neighbor copying made 124 false transfers. Errand and Rzk checked all 211 source transfers supporting the two four-candidate runs.

```sh
langc run hybrid.lang search hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid-report.lang compare hybrid/blind.json hybrid/nomic.json hybrid/seal.json hybrid/qwen.json
```

Both commands replay offline. The shortlist reduced field checks, but computing exact cosine scores in SQLite cost more time than scanning all 48 sources. See [the worked example and timing breakdown](hybrid/README.md).

Read the [standalone Dedekind receipt witness](hybrid/Q-1101-receipt.rzk#L103-L127) for a query whose nearest source supplied tracking but could not supply the receipt.

### Evidence-guided retrieval

What if one of the four slots goes to the first source with the right carrier and parcel ID? On a [new synthetic bank](evidence/README.md) this recovered **40 fields and lost four** relative to vector ranking with supplied roles. The lost receipts all belonged to later deliveries of a reusable parcel.

| Method | Correct transfers with supplied roles | With frozen Qwen roles |
|---|---:|---:|
| Vector | 76 / 116 | 74 / 116 |
| Parcel | 108 / 116 | 103 / 116 |
| Guided | 112 / 116 | 106 / 116 |
| Occurrence | 116 / 116 | 110 / 116 |
| Exhaustive scan | 116 / 116 | 110 / 116 |

All five methods refused all 76 unanswerable fields in each setting. Exact occurrence lookup matched the full scan without vectors on this bank. Errand and Rzk checked the 1,705 supporting source transfers across the eight bounded runs. The exhaustive scan is a policy reference.

```sh
langc run evidence.lang search occurrence evidence/labeled.json
langc run evidence-report.lang compare evidence/blind.json evidence/nomic.json evidence/seal.json evidence/qwen.json
```

See the [candidate lists and paths](GUIDE.md#evidence-guided-retrieval), [checked receipt](evidence/Q-N05-receipt.rzk) and [breakdown by query type](evidence/README.md#where-the-differences-came-from).

### Checked identity bridges

What if the source has a local label and the query has a carrier and parcel ID? On a [fresh bank of 48 sources and 96 queries](bridges/README.md), a trusted registry recovered 60 more fields than direct lookup. Adding participant roles to the index recovered the remaining 20, matching frozen vector search with 76 candidate slots instead of 384.

| Candidate policy | Supplied roles | Frozen Qwen roles |
|---|---:|---:|
| Direct parcel and occurrence | 20 / 100 | 20 / 100 |
| Same lookup through registered labels | 80 / 100 | 79 / 100 |
| Vector, guided, or role-aware lookup (each) | 100 / 100 | 95 / 100 |
| Unrestricted scan | 100 / 100 | 95 / 100 |

Every method refused all 92 negative requests in both settings. Errand and Rzk checked 848 supporting transfers across the ten bounded runs. Of these, 648 used a registered label. The proof checks consistency with the supplied assignment. The issuer and its assignment remain trusted inputs.

The perfect vector result depended on catalog order. In a [separate check of six tie orders](bridges/README.md#what-if-the-ties-break-differently), plain vector retrieval fell as low as 80 with supplied roles and 76 with replayed roles. Guided retrieval kept 100 and 95 throughout.

```sh
langc run bridge.lang inspect roles bridges/labeled.json bridges/registry.json
langc run bridge.lang exportProofs Q-A02 alias bridges/labeled.json bridges/registry.json
```

Read the [worked example](GUIDE.md#checked-identity-bridges), [standalone receipt proof](bridges/Q-A02-receipt.rzk) and [paired results](bridges/README.md#results).

### Multi-hop identity bridges

Should a local label still work if its direct assignment looks right but its forwarding chain ends at a different parcel? The [multi-hop retriever](routes/README.md) checks every declared step, including the ones after a direct assignment. A parcel disagreement blocks the card. A disagreement confined to a receipt leaves an independently supported tracking number available.

| Same 96 queries, four candidates | Correct with supplied roles | Correct with frozen Qwen | False accepts in each run |
|---|---:|---:|---:|
| Only assignments visible at the source | 36 / 100 | 36 / 100 | 24 / 92 |
| Full registry, role-aware lookup | 100 / 100 | 95 / 100 | 0 / 92 |
| Additional conflicting field evidence | 84 / 84 | 80 / 84 | 0 / 108 |

The first row deliberately removes forwarding information. The last row has its own answer key. With the full registry, guided retrieval and role-aware lookup kept their scores in all [six tie orders](routes/README.md#catalog-order). Plain vector retrieval ranged from 80 to 100 with supplied roles and 76 to 95 with replayed roles.

```sh
langc run routes.lang inspect roles bridges/labeled.json routes/registry.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json routes/registry.json
rzk typecheck routes/Q-A10-receipt.rzk
```

Follow the [four-entry receipt](GUIDE.md#multi-hop-identity-bridges) through three [dependent squares](routes/Q-A10-receipt.rzk). The benchmark reuses frozen inputs and a trusted synthetic registry. It requires no training.

### Branching identity paths

What if the first route looks valid and a second route ends at a different parcel? The [branching retriever](branches/README.md) follows both. It refuses the card when any required route fails. A conflict about a receipt alone still leaves an independently supported tracking number available.

| 192 synthetic field requests | Correct with supplied roles | Correct with frozen Qwen | False accepts in each run |
|---|---:|---:|---:|
| Follow only the first target | 100 / 100 | 95 / 100 | 24 / 92 |
| Follow every target | 100 / 100 | 95 / 100 | 0 / 92 |
| Conflicting field evidence on the second route | 84 / 84 | 80 / 84 | 0 / 108 |

The [worked receipt](GUIDE.md#branching-identity-paths) has two routes through different hubs. They join at a shared gate. The [checked proof](branches/Q-A10-receipt.rzk) compares their dependent transfers and three shorter routes. The [size study](branches/README.md#proof-size) goes up to eight complete routes and seven shortcuts for a single source.

```sh
langc run routes.lang inspect roles bridges/labeled.json branches/registry.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json branches/registry.json
rzk typecheck branches/Q-A10-receipt.rzk
```

These results use the same frozen vectors, role replay and catalog order throughout. The registries are trusted synthetic inputs. The final row uses a separate answer key.

### Coherence between route comparisons

When three routes lead to the same parcel, do the comparisons agree? The [cube export](cubes/README.md) checks a direct comparison from A to C against the composite through B. It also checks the dependent cube carrying a tracking number or delivery receipt.

```sh
langc run routes.lang exportCubes Q-A11 roles bridges/labeled.json branches/registry.json
langc check --json cubes/Q-A11-receipt.lang
rzk typecheck cubes/Q-A11-receipt.rzk
```

The [worked example](GUIDE.md#coherence-between-route-comparisons) has four routes. Each field gets two cubes. For the receipt, they add 13,800 bytes to the Errand program and 8,137 bytes to the Rzk program. Both compilers reject swapping in a face from the wrong route even when it ends at the same parcel. The ordinary `exportProofs` command keeps the smaller reference proofs.

### Route-dependent field actions

A relay can change which slot holds the sender, courier or recipient. In the [three-route example](actions/README.md), each route uses a different sequence of permutations. Both checkers verify that every sequence implements the requested operation on an arbitrary three-slot field. The [worked example](GUIDE.md#route-dependent-field-actions) applies it to names and disclosure settings under one receipt.

```sh
langc run actions.lang transfer actions/three.json actions/registry.json
langc run action-study.lang study
```

Checking only the displayed names would have missed 15 of 75 single-relay errors in two synthetic graphs. The action check caught all 75. The [measurements](actions/README.md#what-can-hide-an-error) also show how all routes can agree on the wrong action.

### Handoff-by-handoff dependent paths

Two consecutive relays can swap the wrong roles and then undo the swap. The delivery ends with the correct fields and receipt. The [handoff experiment](journeys/README.md) checks an independent role chart at each registration and compares the pasted dependent paths with the single lift above.

```sh
langc run journeys.lang compose actions/three.json actions/registry.json journeys/charts.json
langc run journeys.lang compose journeys/compensated.json actions/registry.json journeys/charts.json --bundle
```

The second command exits 2 at `H-A11`, where the chart expects `cab` and the relays produce `cba`. It emits no bundle. In each [synthetic graph](journeys/README.md#what-the-endpoint-misses), all 1,296 assignments reached the requested destination, 16 preserved the repeated display names at every stop, and one matched all the charts. Follow [the worked example](GUIDE.md#handoff-by-handoff-dependent-paths) to see what moved.

### Associativity of three handoffs

Does it matter which two handoffs we paste first? The [associativity experiment](associations/README.md) constructs both groupings of the same three registered paths. It carries the field and indexed receipt between them and checks that both comparisons to the direct lift agree.

```sh
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json --errand 0
```

[Route 0](associations/result.json) uses relays 0, 2 and 5. The proof changes `[[0,2],5]` to `[0,[2,5]]` while retaining the intermediate registrations. The [offline study](associations/README.md#proof-sizes) covers up to eight eligible routes. The largest bundle takes 966,658 bytes.

### Pentagon coherence for four handoffs

Four handoffs have five possible groupings. In the [pentagon experiment](pentagons/README.md), two rotations and three rotations connect the same first and last groupings. The proof compares those sequences while keeping the role fields, indexed receipt and comparisons to the direct lift together.

```sh
langc run pentagons.lang prove pentagons/shared.json
langc run pentagons.lang prove pentagons/shared.json --errand 0
```

[Route 0](pentagons/result.json) uses relays 0, 2, 5 and 7. The [negative tests](pentagon-mutations.lang) catch a substituted interior face even when the outer displays stay fixed. The [offline study](pentagons/README.md#proof-sizes) reaches 16 routes and 30 distinct relays. Its largest checked bundle takes 1,982,979 bytes.

### Unit and triangle coherence

Relay 3 in the [shared example](units/shared.json) preserves the role order. It still takes a parcel from S-A1 to S-D1. An inserted pause at S-D1 has both endpoints at S-D1. Only that pause can be removed.

```sh
langc run units.lang prove units/shared.json
langc run units.lang prove units/shared.json --errand 1
```

The [triangle](units/README.md) compares removing a pause directly with first changing the grouping. The proof carries the row, indexed receipt and comparison to the direct lift. The [study](units/study.json) checks 63 interior stops in three synthetic graphs, including a family of 16 routes.

### Retrieval under certified changes of grouping

Should four ways of writing the same route occupy all four search results? The [grouping experiment](grouping/README.md) checks the presentations against the associativity, pentagon and unit proofs before ranking. It uses the original frozen scores.

```sh
langc run grouping.lang search grouping/example.json
langc run grouping.lang search grouping/paired.json
langc run grouping.lang benchmark
```

In each of three synthetic banks, grouping restored the reference top four from 60 of 96 queries to **96 of 96**. The [paired case](grouping/paired.json) keeps two real histories of one source, even though they end at the same registration. Grouping by source ID alone would have merged 264 pairs incorrectly. The [measured results](grouping/study.json) show changes in supporting evidence and no changes to answer status or value.

### Rank sources and keep every checked history

Two genuine histories can also crowd out a source. The [source retriever](sources/README.md) ranks each source once and attaches all its distinct checked histories, including both histories of the source in fourth place.

```sh
langc run sources.lang search grouping/paired.json
langc run sources.lang search sources/fourth.json
langc run sources.lang benchmark
```

On the paired synthetic bank, the exact frozen top four rose from **60 to 96 of 96 queries**. The four winning sources had 423 history occurrences, including 78 certified ones. The new result kept all 423. Field decisions were unchanged on these queries. [Six controlled cases](sources/README.md#what-can-change-a-decision) show when the cutoff can change an answer and when a conflict outside the top four still blocks it.

### Reconcile fields across histories

Two checked histories can carry different evidence. In the [mixed example](reconciliation/README.md), both support tracking number T-A07. Only one discloses receipt R-A11. The answer credits S-A11 once for tracking and names S-A11/four as the reason for withholding the receipt.

```sh
langc run reconcile.lang search reconciliation/mixed.json
langc run reconcile.lang benchmark
```

With agreement, every decision on the 96 frozen queries matched the source baseline. The [mixed intervention](reconciliation/README.md#what-changed-on-the-frozen-queries) changed 18 of 192 field decisions with supplied roles and 16 with Qwen replay. Each change was an abstention. All four source slots and scores stayed fixed.

### Reconcile reports from individual branches

In [the split example](branch-fields/README.md), the short history has one branch that withholds the receipt. A branch of the longer history contradicts it. Search names both branches, blocks the receipt and still credits S-A11 once for tracking number `T-A07`.

```sh
langc run reconcile.lang branchSearch branch-fields/split.json
langc run reconcile.lang branchBenchmark
```

Repeating each earlier report on its four branches preserved all 2,304 field decisions and source lists. Omitting one report per paired source reduced eligible decisions from 195 to 127 out of 384. The [frozen comparison](branch-fields/README.md#what-changed) keeps source ranks and role bindings fixed.

### Count distinct evidence origins

In [the provenance example](provenance/README.md), eight tracking reports cite one observation. The result lists every reporting location and credits one source and one origin. A different origin on every branch raises that origin count to eight. The receipt stays blocked in both cases.

```sh
langc run provenance.lang replay provenance/query.json
langc run provenance.lang search provenance/shared.json
langc run provenance.lang benchmark
```

With the frozen evidence in agreement, 84 of 195 eligible field decisions had at least two reports. Only 16 had two distinct origins when each source copied one observation. [See the seven assignments](provenance/README.md#what-changed) for the effects of sharing, missing labels and inconsistent reuse. The labels are declared. The checks establish how they travel and count, without verifying independent collection.

### Follow renamed copies to their roots

In [the lineage example](lineage/README.md), eight branches use eight different tracking IDs. All eight cite the same parent. The result still shows every report and credits one root. A control keeps those labels and makes each one a separate root.

```sh
langc run lineage.lang replay lineage/query.json
langc run lineage-examples.lang generate separate | langc run lineage.lang replay -
langc run lineage-totals.lang overview
```

Across ten synthetic profiles, 496 of 1,606 eligible field decisions had at least two labels. Only 160 had at least two roots when each source copied one observation. When each copy named the same two roots, 496 passed the two-root test and only 160 had two labels with disjoint ancestry. [Compare all seven cases](lineage/README.md#what-changed). The counts depend on the ancestry the caller declares.

### Check the roots against a collection register

A caller can omit the parent of a copy. [The collection experiment](collection/README.md) checks each apparent root against a second file. Keep the eight labels and eight declared roots fixed and change just that file.

```sh
langc run collection.lang replay collection/query.json collection/pickup.json
langc run collection.lang replay collection/query.json collection/separate.json
langc run collection-totals.lang overview
```

The first register lists one pickup under eight names. The second lists eight pickups. The answer and its proof stay the same. Across the same 1,606 eligible decisions, 496 had two or more registered events with separate records, 160 when each source shared a pickup and zero when the remaining agreeing sources also shared theirs. These are synthetic assignments. The register still has to be trusted.

### Check which delivery a pickup belongs to

Two deliveries of the same parcel can share a tracking number. [The delivery experiment](delivery-scopes/README.md) holds the query, ranked answer and pickup register fixed. Only the delivery assigned to the pickup changes.

```sh
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/trip.json
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/previous.json
langc run scope-totals.lang overview
```

For `Q-A11`, the first run credits one tracking pickup. The second finds the same parcel on an earlier delivery and credits zero. Both retain the complete collection response. Across ten synthetic profiles, the number of field decisions supported by at least two pickups fell from 496 to 316 when the delivery also had to match. The assignments are supplied claims. The experiment does not authenticate collectors or establish independence.

### Count the collectors behind those pickups

[Collector-level retrieval](collectors/README.md) reports who collected each credited origin's evidence. Try the same eight tracking pickups with one collector and with one collector per history.

```sh
langc run delivery-scope.lang collectorReplay collection/query.json collection/separate.json delivery-scopes/study/aligned.json
langc run delivery-scope.lang collectorReplay collection/query.json collectors/study/history-register.json collectors/study/history-scopes.json
```

For `Q-A11` both runs credit eight pickups. The first has no pair of origins with disjoint collector sets. The second has 16. Inspect `support.supplied.tracking.byOrigin` and `disjointPairs`. The complete earlier result is in `deliveryResult`.

The [multi-root example](collectors/README.md#when-the-count-isnt-enough) keeps four pickups and three collectors fixed. Whether the same collector helped both origins changes the answer. These are declared identities. Different IDs alone cannot establish independence.

## Original loan experiment

This pilot embeds a two-person loan description as a change from mention order to the ordered roles (lender, borrower). The frozen model proposes a binding. A small program turns a valid binding into a univalent path and a dependent path carrying the two names. The checker can compare both endpoints with an independent annotation.

No fine-tuning, fitted probe, learned threshold, weight edit or new server was used. The frames, prompts, four contrast sentences and circuit are hand-written. The pilot uses public outputs of local models. It did not inspect hidden activations or install computation into Qwen.

### What ran

The shared Ollama service supplied `qwen3:4b-instruct-2507-q4_K_M` (local ID `0edcdef34593`) and `nomic-embed-text:latest` (`0a109f422b47`). Qwen used separate zero-example calls, temperature 0, seed 11, 2,048 tokens of context and a JSON schema. Only synthetic text was sent. Each set has eight affirmed loans in each orientation and eight cases without an identifiable, affirmed loan. In these fixtures each participant is referred to by a name, where available.

| Procedure | First 24 | Fresh 24 |
|---|---:|---:|
| Ask for borrower by mention order | 15 | 13 |
| Ask for lender by mention order, compute borrower | 16 | 17 |
| Correct among agreements between those two answers | 9/10 | 9/9 |
| Extract names and reconstruct the role map | untested | 22 |
| Require the same orientation after exchanging names | untested | 22 |

The first run motivated the name method. The fresh set was written before running that comparison. This is a small, hand-authored diagnostic with related constructions. It cannot establish population accuracy. Name matching had supplied candidate names and mention order from templates, and the extraction prompt used a different schema. The gain cannot be attributed to cubical typing.

The name method issued 15 paths, all correct on this set. It identified seven of eight cases where no path was warranted. Row 12 had a missing participant and was rejected as an invalid pair. Row 23 was an actual loan classified as unknown. Neither answer changed on renaming. The score counts both as misses. A correct unknown is a classification, not a path. The name method checks who played each role. It makes no assertion about the item, date, event identity or the truth of the input.

### What the circuit proves

`roles.lang` uses the two-element permutation group acting on its two slots. A route is the identity, the transposition or no map. Let p encode the map and q the requested role, both one-hot. The first layer has four units. The second layer returns the selected mention.

```text
h[i,j] = ReLU(p[i] + q[j] - 1)
out    = (h[0,0] + h[1,1], h[0,1] + h[1,0])
```

The live probe used the equivalent binary test for a sum of two. The saved implementation makes the ReLU explicit. The offline scorer replayed every recorded prediction through it with zero mismatches. This circuit runs outside Qwen.

`paths.lang` chooses reflexivity or a Glue line for an involution on the two-slot type. Transport distinguishes the paths even though their endpoints coincide. `agreementWithTransport` checks every circuit input. `carry` gives a dependent path for an arbitrary field indexed by the slots. `embedding.lang` specializes it to names. The source and target of each generated term depend only on the proposed order and names. Only the separate endpoint tests use the human labels.

The original experiment used Errand’s univalence library. The current [proof core](positive.lang) constructs the equivalences and Glue line directly. Errand uses a De Morgan interval. The [Rzk construction](presentation.rzk) checks a separate dependent path of presentations over its Dedekind interval. See the [guide](GUIDE.md) for the precise distinction.

## Frozen embedding contrast

The [Ollama embedding endpoint](https://docs.ollama.com/capabilities/embeddings) produced 52 normalized vectors of width 768. `contrast.lang` uses the same classification prefix for every string. Define D by adding two differences.

```text
D = E(Alice lent Bob an item.) - E(Bob lent Alice an item.)
  + E(Bob borrowed an item from Alice.) - E(Alice borrowed an item from Bob.)

m(x) = dot(E(x[Alice,Bob]) - E(x[Bob,Alice]), D)
```

A positive margin chooses the first mention as lender, a negative one the second. A tie rejects. The relational query in `contrast.sql` computes predictions before joining the labels. On the 16 affirmed loans the contrast got 12 right, 4/8 first and 8/8 second. It does not solve loan detection. The contrast uses known name positions. It is a diagnostic on the same second set, with no fitted parameters. The embedding response is kept for audit. Neither the encoder nor certificate checking needs it.

## Offline replay

Run each command from this directory with the installed Errand guest compiler on PATH. The local run used `~/.local/bin/langc` and SQLite 3.51.0. None of these commands loads a model.

| Command | Expected result |
|---|---|
| `langc run emit.lang encode S Tao Suri` | Prints the source in [example.lang](example.lang). F selects the first name as lender and S selects the second. |
| `langc run emit.lang encode U Tao Suri` | Exit 2 and no term. Duplicate or missing names also fail. |
| `langc check --json example.lang` | The unlabelled dependent path checks. |
| `langc run score.lang main < first-run.txt` | 24 rows, 16 via lender, 15 direct, 10 agreements and zero replay errors. Name columns are absent and score as zero. |
| `langc run score.lang main < second-run.txt` | 24 rows, 17 via lender, 13 direct, 22 correct by names, 15 correct paths and zero replay errors. |
| `langc run emit.lang emit` | Prints all 15 accepted terms and their separate checks from `second-set.jsonl` and `second-run.txt`. |
| `langc check --json certificates.lang` | All definitions type-check, including the imports, 15 dependent paths and 15 endpoint checks. |
| `langc check --json wrong-order.negative` | Expected exit 1 with `PATH_END` in `wrongEnds`. The wrong path is well typed, then fails the independent endpoint comparison. |
| `langc run contrast.lang prepare` | Prints the saved embedding request from the four anchors and the templates. |
| `sqlite3 -header :memory: < contrast.sql` | Reproduces [contrast-results.txt](contrast-results.txt) from the saved vectors and the second set. |

Errand guest programs declare proofs with `def`. The current compiler reports these among `counts.typed`. Its `counts.laws` field counts a different declaration form and reads zero here. The negative control shows the endpoint check is enforced.

The first five log columns are row ID, annotated lender, predicted lender, borrower via circuit and borrower via a separate direct call. The second log adds lender by name, lender after renaming, and the guarded order. F and S always refer to mention position for the role in that column. U means unknown or no affirmed loan. X marks rejection. The logs store parsed choices rather than complete model responses. The scoring utility assumes this fixed log format.

The original model-calling entry points are `main` in `probe.lang` and `compare` in `names.lang`. They use the shared service at `127.0.0.1:11434` and read their respective JSONL fixtures. Check the shared service and existing model workers before any live rerun. The labelled fixtures are for evaluation. Keep the saved measurements separate from new runs.

## Follow-up

Our next research question is in the [project roadmap](ROADMAP.md#current-experiment). The earlier delivery studies provide examples and regression tests. The proposed [operator affiliation study](collectors/README.md#deferred-experiment) is deferred.

The [three-role extension](GUIDE.md) now covers every permutation of sender, courier and recipient. An independent routing table is checked against the cubical action. The composition tests cover every pair of permutations and an arbitrary new field. Reapplying the map needs no model call.

For a future neural implementation, [Qwenputer](https://github.com/divagr18/qwenputer) illustrates compilation into additional layers on a DeltaNet architecture. A [Tracr-style compiler](https://arxiv.org/abs/2301.05062) or a separate exact circuit is a closer match to the bounded operation tested here. A [representation engineering](https://arxiv.org/abs/2310.01405) experiment could apply matched contrasts to a frozen model's intermediate activations. That would require access beyond the local response interface used here.
