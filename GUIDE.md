# From a sentence to a dependent path

This guide covers the existing experiments. See the [research roadmap](ROADMAP.md#current-experiment) for what to build next and how to evaluate it.

Run these commands from the repository root with the [Errand guest compiler](https://github.com/MavenRain/errand-lang/blob/2d780b6979a82f694330d180a5b9863e51c69ec1/README.md#building-the-compiler) `langc` on `PATH`. The first four use fixtures and never contact a model.

```sh
langc run pathc.lang demo
langc run pathc.lang demoDelivery
langc run pathc.lang demoDelivery --source | langc check --json /dev/stdin
langc run tests.lang checks
```

For “Paz received a parcel that Nora sent via courier Theo”, the names occur in the order `[Paz, Nora, Theo]`. The returned code is `cab`. Each letter gives the destination of the corresponding input. Here `a` means sender, `b` courier and `c` recipient. The canonical field is `[Nora, Theo, Paz]`.

## Obtaining a Dedekind witness

Open the standalone [loan witness](example-loan.rzk) or [delivery witness](example-delivery.rzk) to inspect the generated term. The last declarations bind the actual names, choose the permutation, construct `event` and check `agreement`. Each file checks separately.

Put the `rzk` executable from the [Rzk 0.11.5 release](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) on `PATH` for these commands. They are also offline.

```sh
langc run pathc.lang demoDelivery --rzk
langc run pathc.lang demo --rzk | rzk typecheck --json /dev/stdin
langc run pathc.lang demoDelivery --bundle
langc run dual-tests.lang dual
```

| Output option | Result on stdout | Required checkers |
|---|---|---|
| Omit | Compact JSON with mentions, roles, code and term names | Errand |
| `--source` | Standalone Errand definitions of `slotMap`, `event` and `agreement` with their dependencies | Errand |
| `--rzk` | Standalone Rzk program with a concrete `PathP` and endpoint check | Errand and Rzk |
| `--bundle` | One JSON object with `embedding`, `checkedBy`, `errand` and `rzk` | Errand and Rzk |

The bundle ties the two sources to one extraction. The small JSON summary names the Errand terms. Save the bundle to retain the definitions and check them again. When using a pipeline, check the producer's exit status as well as the checker's. An empty source can otherwise look like success.

## Reusing the field action

```sh
langc run pathc.lang applyLoan S green amber
langc run pathc.lang applyDelivery cab green amber red
langc run pathc.lang composeDelivery bac acb
langc run pathc.lang composeDelivery acb bac
langc run pathc.lang alignDelivery cab bac omit full initials
```

The first command assigns `amber` to the lender and `green` to the borrower. In a loan `F` means lender first, `S` lender second. The delivery command assigns `amber` to sender, `red` to courier and `green` to recipient. These labels are arbitrary. The command uses the finite action and does not consult Qwen.

Composition takes arguments in execution order. The two examples return `cab` and `bca` respectively. The comparison in [delivery-circuit.lang](delivery-circuit.lang) ranges over arbitrary payload types and all 36 pairs of controls. It proves agreement between the lookup table and the permutation action, including how sequential reuse acts on a field. This is a claim about the action on slots. It does not identify two different events in the world.

The last command moves per-person fields between two descriptions of the same roles. If the first says “Paz received a parcel that Nora sent via courier Theo” (`cab`) and the second says “Theo delivered a parcel from Nora to Paz” (`bac`), the command returns `{"code":"cba","values":["initials","full","omit"]}`. The settings follow Theo, Nora and Paz respectively. The caller supplies the two codes and assumes the role assignments agree. [reuse.lang](reuse.lang) checks the dependent path between orders for an arbitrary role field, the disclosure example, and the table for all 36 order pairs.

## Automatic alignment

Consider two descriptions of a completed delivery.

| Description | Names in mention order | Map to roles |
|---|---|---|
| Paz received a parcel that Nora sent via courier Theo. | Paz, Nora, Theo | `cab` |
| Theo delivered Nora's parcel to Paz. | Theo, Nora, Paz | `bac` |

Both name Nora as sender, Theo as courier and Paz as recipient. The first person's position in the second sentence is 3, the second person's is 2 and the third person's is 1. The result is `cba`. The arrow goes **from the first input's mention order to the second input's mention order**.

```sh
langc run pathc.lang demoAlignment
langc run pathc.lang align examples/recipient-sender-courier.json examples/courier-sender-recipient.json
langc run pathc.lang align examples/borrower-first.json examples/lender-first.json --source
langc run pathc.lang demoAlignment --rzk
```

`demoAlignment` replays two separate pairs of binding responses. The file command accepts a compact `cubical-embedding-v1` summary or a `cubical-bundle-v1` on each side, in any combination. These are ordinary UTF-8 JSON files up to 65,536 bytes each. Run the commands from this checkout. The saved inputs need no model calls.

1. [Read the embeddings](read-embedding.lang). Recover each map from the mentions and named roles. Regenerate the entire expected summary, including the code and path expressions, and compare JSON values. Each name must be valid and occur exactly once. Matching uses exact spelling. Aliases, coreference and different people with identical names need other evidence.
2. For a bundle, [reconstruct both proof sources](align-input.lang) using the local modules. Reject any byte difference as `bundle-mismatch`. Save the matching code revision with your bundles. The comparison never executes imported proof text. A self-consistent summary cannot authenticate the original sentence or establish which model ran.
3. [Compare the assignments](alignment.lang). A loan must agree role by role with a loan. A delivery must agree role by role with a delivery. Two different frames yield `frame-mismatch`. Different name sets yield `participant-mismatch`. The same names in different roles yield `role-conflict`.
4. If the maps to role order are `p` and `q`, derive the change `c = q⁻¹ ∘ p`. Generate a fresh witness before returning a result. No caller-supplied matching threshold or alignment code is needed.

In [Errand](alignment-proof.lang), `slotMap` is the selected path of slot types. The dependent path `event` carries the field of names. In [Rzk](alignment-rzk.lang), the displayed values of `event` run along the Dedekind interval from the first roster to the second. Inspect the [complete Rzk example](examples/alignment.rzk). Both programs check two obligations.

* `commutes` verifies `q(c(v)) = p(v)` for an arbitrary field of the given arity. This is why a setting keyed by participant can be rearranged after inference.
* `agreement` checks the two displayed tuples against both observed orders, and checks that each reaches the same assignment of names to roles.

The default `cubical-alignment-v1` result includes `sourceCode`, `targetCode`, the derived `code`, both ordered tuples, the shared roles and the checked term names. The `--source` and `--rzk` switches print the respective standalone program. The `--bundle` switch returns a `cubical-alignment-bundle-v1` with `alignment`, `checkedBy`, `errand` and `rzk`.

### Retrieve from a small collection

```sh
langc run pathc.lang retrieve examples/recipient-sender-courier.json examples/courier-sender-recipient.json examples/swapped-roles.json examples/other-recipient.json examples/lender-first.json examples/sender-courier-recipient.json
```

The first file is the query. The remaining 1 to 16 files are numbered from 1. The example returns two matches.

| Candidate | Outcome |
|---|---|
| 1 | `cba` takes Paz, Nora, Theo to Theo, Nora, Paz |
| 2 | `role-conflict` because the sender and courier exchanged roles |
| 3 | `participant-mismatch` because Mira replaces Paz |
| 4 | `frame-mismatch` because the candidate is a loan |
| 5 | `cab` takes Paz, Nora, Theo to Nora, Theo, Paz |

The `cubical-retrieval-v1` response preserves input order within `matches` and `abstentions`. Each match has a `candidate` number and a `result`. Append `--bundle` to get both proof programs for each match. An empty match list is a successful search. A corrupt input or failed proof stops the search before any results are printed. The [scan](retrieval.lang) is exhaustive and returns all matches, including ties.

**Scope matters.** Each match has `scope = participant-roles` and `eventIdentity = unestablished`. Two parcels shipped on different days can match every role. The change of coordinates applies to fields defined on the matched role and name labels. Use [dependent semantic fields](#dependent-semantic-fields) for parcel tracking numbers and delivery receipts. The pilot has no rule for loan amounts.

### Verify the alignment

```sh
langc run alignment-tests.lang checks
langc run alignment-tests.lang dual
```

The first suite uses Errand. The second also requires Rzk. [Both suites](alignment-tests.lang) exercise the four loan order pairs and all 36 delivery order pairs, including identities and inverses. The test computes the expected move by looking up names in the target tuple. It also tests changed roles, altered proof attachments and endpoints, empty searches, ties and a corrupt final candidate. These are finite checks of the supported frames. They do not measure extraction accuracy.

## Dependent semantic fields

The question is which facts survive a change of presentation. A parcel may be delivered twice. Its tracking number can follow it to the second delivery. The receipt for the first delivery must stay with that occurrence.

```sh
langc run pathc.lang transferTracking examples/fields/book.json examples/fields/later-delivery.json
langc run pathc.lang transferReceipt examples/fields/book.json examples/fields/same-delivery.json
langc run pathc.lang transferReceipt examples/fields/book.json examples/fields/later-delivery.json
```

The first two commands return `T-17` and `R-28` respectively. The third intentionally exits 2 with `occurrence-mismatch`. A pair runs from **source to target**. It reports the value the target can use, leaving both files untouched.

| Field | Required on both sides, after roles align | Example |
|---|---|---|
| `tracking` | Same carrier and parcel ID | [Tracking proof](examples/fields/tracking.rzk) |
| `receipt` | Same parcel, event ID and exact interval, both completed | [Receipt proof](examples/fields/receipt.rzk) |

### Supply evidence

Use a delivery summary or its original two-checker bundle. For example, this creates the [book record](examples/fields/book.json) from the offline `cab` presentation.

```sh
langc run pathc.lang withFields examples/recipient-sender-courier.json '{"parcel":{"carrier":"POST","id":"P-104"},"event":"D-7","interval":{"start":1797840000,"end":1797843600},"status":"completed","tracking":"T-17","receipt":"R-28"}'
```

Save stdout as JSON to use the result in another command. The `cubical-delivery-record-v1` object contains `schema`, the original `embedding` and the supplied `fields`. A live `embedDelivery` result works the same way. Use a trusted record system for these fields. Qwen proposes participants only. The proof cannot authenticate a carrier, determine which real parcel a sentence describes, or detect a caller who assigns the same valid IDs to unrelated events. The examples use synthetic data.

The [reader](field-record.lang) accepts a plain embedding as a record with no evidence. `withFields` takes one JSON argument of at most 1,024 bytes. Input files may be up to 65,536 bytes each. Omit unknown fields. The [parser](field-data.lang) rejects nulls, extra keys, malformed values, and values without the required owner.

* `parcel` contains `carrier` (1 to 32 uppercase ASCII letters, excluding `UNKNOWN`) and `id`. The same ID at a different carrier denotes a different parcel.
* `id`, `event`, `tracking` and `receipt` are opaque codes of 1 to 48 ASCII characters. Use uppercase letters and digits in nonempty groups separated by single hyphens. Include at least one digit. Leading zeroes are significant.
* `interval` is a half-open UTC interval `[start, end)` in integer Unix seconds. It must satisfy `0 <= start < end <= 253402300800`. The example covers 08:00 to 09:00 UTC on 21 December 2026. Neither overlap nor containment establishes equality. Intervals touching at one endpoint are disjoint.
* `status` is `completed`, `planned` or `cancelled`. A supplied `tracking` value requires a parcel. A supplied `receipt` requires a parcel, event ID, interval and completed status. A target may omit the value itself.

The [policy](field-policy.lang) checks the requested field only. An equal target value is fine. A missing source value yields `missing-field` and a different target value yields `field-conflict`. The checker never infers a value backwards. Missing identity evidence causes abstention even if the names match. `align` and `retrieve` still compare participant roles alone, including on enriched records.

### Retrieve a field

```sh
langc run pathc.lang retrieveReceipt examples/fields/same-delivery.json examples/fields/bicycle.json examples/fields/later-delivery.json examples/fields/book.json examples/fields/overlap.json
```

The first file is the query. Each of the 1 to 16 candidates is a potential source, so every returned path goes **from candidate to query**. Replace `retrieveReceipt` with `retrieveTracking` to see the difference.

| Candidate | Receipt | Tracking |
|---|---|---|
| 1. Bicycle | `parcel-mismatch` | `parcel-mismatch` |
| 2. Later delivery | `occurrence-mismatch` | `T-17` |
| 3. Book | `R-28` | `T-17` |
| 4. Overlapping interval | `interval-overlap` | `missing-field` |

The `cubical-field-retrieval-v1` response lists `matches` and `abstentions` by one-based candidate number, in input order. There is no similarity score. An empty search result succeeds. If otherwise eligible sources propose different values, the entire search abstains with `candidate-conflict`. Try using just `book.json` and `conflict.json` as candidates for `same-delivery.json`. No partial result is printed on a conflict, bad file or failed proof.

### Inspect the dependent path

```sh
langc run pathc.lang transferReceipt examples/fields/book.json examples/fields/same-delivery.json --source
langc run pathc.lang transferReceipt examples/fields/book.json examples/fields/same-delivery.json --rzk
langc run pathc.lang transferReceipt examples/fields/book.json examples/fields/same-delivery.json --bundle
```

The default `cubical-transfer-v1` summary includes the field, its owner (`index`), value, role alignment and names of the checked Errand terms. `--source` prints the self-contained Errand program. `--rzk` also checks and prints the Dedekind witness. `--bundle` requires both checkers and includes `transfer`, `errand`, `rzk` and `checkedBy`. Both retrieval commands also accept a final `--bundle`.

An [indexed value](field-types.lang) stores an owner and a payload together with a proof that the owner equals its index. `TrackingAt` takes a parcel identity. `ReceiptAt` takes a delivery identity that includes a valid interval and evidence of completion. For a receipt the generated [Errand program](field-proof.lang) has the following shape.

```text
indexPath    : Path DeliveryIdentity sourceKey targetKey
indexedField : PathP (fun (i : I) => ReceiptAt (indexPath @ i)) before after
transfer     : PathP (fun (i : I) => Prod (slotMap @ i -> PersonName)
                                           (ReceiptAt (indexPath @ i)))
                     (pair (event @ i0) before) (pair (event @ i1) after)
```

Here `before` and `after` abbreviate the receipt tagged with each endpoint's key. The program prints the two keys separately. Exact equality allows `indexPath` to be reflexive. The participant presentation can still change. The combined `transfer` pairs the alignment with the indexed field at each interval point. The nested alignment's `eventIdentity` remains `unestablished` because the role path alone says nothing about the occurrence.

The [Rzk program](field-rzk.lang) uses the same concrete endpoints in a family over `II`. It checks the presentation, key agreement, completed status and payload using named constructors. The host and Errand witness check code syntax and numeric interval bounds. Rzk treats the supplied instants as distinct labels and has no arithmetic proof of their order. Both proofs rely on the caller's interpretation of the identifiers.

```sh
langc run field-tests.lang checks
langc run field-tests.lang dual
```

The first suite runs offline with Errand. The second requires Rzk. The [tests](field-tests.lang) change the key, time, status and payload in generated proofs, check malformed values at both endpoints, and exercise refusal paths through the real CLI.

## Higher-dimensional coherence

Suppose we have three records A, B and C. We can align A with C directly, or align A with B and then B with C. The question is whether the second route preserves the same roles and, when requested, the same indexed value. Run these commands from the repository root. They read saved records and leave them unchanged.

```sh
langc run pathc.lang cohere examples/borrower-first.json examples/lender-first.json examples/borrower-first.json
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/via.json examples/fields/same-delivery.json
langc run pathc.lang cohereTracking examples/fields/book.json examples/fields/later-delivery.json examples/fields/same-delivery.json
```

The loan swaps the two people twice. The direct move is the identity, `F`. In the receipt example, the records describe one completed delivery in three orders.

| Vertex | Names in mention order | Receipt supplied |
|---|---|---|
| [A](examples/fields/book.json) | Paz, Nora, Theo | `R-28` |
| [B](examples/fields/via.json) | Nora, Paz, Theo | absent |
| [C](examples/fields/same-delivery.json) | Theo, Nora, Paz | absent |

Moving each name to its position in B gives `bac`. The step from B to C is `bca`. Applied in that order they give `cba`, exactly the move computed from A and C alone. Reversing these two steps would give `acb`.

```text
               AC (direct)
          A ----------------> C
          ^                   ^
    fixed |                   | BC
          |                   |
          A ----------------> B
                    AB
```

The [decision procedure](coherence.lang) checks all three pairs. With a field selected, A must supply its value. After checking AB, the program carries just that value into a private copy of B. BC uses B's own evidence and the carried value. The direct check AC uses the original records. Conflicting values at B or C block the transfer. A missing key cannot be filled from a neighbor.

Replace B with another delivery of the same parcel. The tracking command above succeeds with `T-17`. The following receipt request exits 2 with empty stdout and reports `leg` `AB` and `reason` `occurrence-mismatch` on stderr. A valid direct transfer cannot rescue the detour.

```sh
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/later-delivery.json examples/fields/same-delivery.json
```

### Inspect a square

The default `cubical-coherence-v1` result gives the three orders (`from`, `through`, `to`), canonical `roles`, two `via` codes, the `direct` code and the name of the checked `PathP`, `coherence`. The field commands add `field`, `value` and `index`. Only a receipt result reports `eventIdentity` as `supplied`. Role alignment and tracking leave it `unestablished`.

```sh
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/via.json examples/fields/same-delivery.json --source
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/via.json examples/fields/same-delivery.json --rzk
langc run pathc.lang cohereReceipt examples/fields/book.json examples/fields/via.json examples/fields/same-delivery.json --bundle
rzk typecheck --json examples/fields/coherence.rzk
```

All three commands accept the same output options. The default and `--source` require Errand. The latter prints a self-contained program. With `--rzk` or `--bundle` the CLI also requires Rzk. The first prints the Dedekind witness. The second returns `cubical-coherence-bundle-v1` with `coherence`, `errand`, `rzk` and `checkedBy`. If Rzk is unavailable, these two options exit 4 with no partial output.

In [Errand](square.lang), `i` runs left to right and `j` bottom to top. The slot types at A and B use their respective equivalences into the common C coordinates. The lower edge uses this common frame. The [generated proof](coherence-proof.lang) checks that its action agrees with AB for every slot and every field on C. The right edge uses BC and the top uses AC. A second `PathP` carries a section over the entire square. Its four corner observations must agree with the supplied names.

In the [Dedekind witness](examples/fields/coherence.rzk), `composition` checks the two actions on an arbitrary tuple. The family `Panel` over `II` by `II` retains the original tuple and displays the required values on the boundary. The three checked paths and the fixed left edge give the four restrictions of `role-square`. This proves agreement for these presentation actions. It makes no claim that arbitrary paths with the same endpoints coincide.

For a [dependent field](coherence-field.lang), the program writes each leg's keys and values separately. `index-panel` checks the shared keys. The term `coherence` is a dependent path between dependent paths, pairing each participant view with a value at the corresponding key. Exact key equality makes the index square constant, even when the participant presentation changes. All conclusions assume the supplied records and identifiers are accurate.

### Verify coherence offline

```sh
langc run coherence-cases.lang checks
langc run coherence-cases.lang dual
langc run coherence-tests.lang exhaustiveDual
langc run coherence-tests.lang exhaustiveTracking
langc run coherence-tests.lang exhaustiveReceipt
```

The [focused tests](coherence-cases.lang) include a change to both ends of BC. That leg still checks in isolation, but the square fails where it meets AB. The [exhaustive tests](coherence-tests.lang) compute expected moves by looking up each name in the next tuple. They cover 8 loan triples, 216 delivery triples and the same 216 delivery triples for each field with synthetic evidence. The longer runs can take several minutes. For an Errand-only run use `checks` and `langc run coherence-tests.lang exhaustive`.

### Live coherence check on 21 December 2026

The frozen `qwen3:4b-instruct-2507-q4_K_M` model processed each sentence independently through `embedDelivery --bundle`. The first wording for B only asserted dispatch. A second wording explicitly asserted arrival.

| Input | Sentence | Result |
|---|---|---|
| A | Paz received the book that Nora sent via courier Theo. | `cab` |
| B, dispatch only | Nora sent the book to Paz via courier Theo. | `event-not-affirmed`, exit 2 |
| B, arrival | The book from Nora reached Paz by courier Theo. | `acb` |
| C | Theo delivered the book from Nora to Paz. | `bac` |

For the three accepted bundles, `withFields` attached the synthetic keys from the example above. Only A received the tracking number and receipt. Both checkers accepted the role, tracking and receipt squares. The receipt bundle matched the offline example byte for byte. This example exercises the model interface and the proof pipeline. The ordering tests above measure coverage of the finite circuit only.

## Frozen-vector retrieval benchmark

Run from the repository root. The [benchmark guide](benchmark/README.md) covers the data, timing boundaries and SQLite requirements. The commands below reuse a frozen Nomic response without contacting a model server.

```sh
langc run benchmark.lang compare
langc run benchmark.lang audit policy
langc run bench-tests.lang numeric
langc run bench-tests.lang replay
```

`compare` reports coverage, errors and recall by field. `audit` lists each query's expected value, nearest sources, eligible IDs and six decisions. Both default to Errand checking. Use `policy` for the same selection without proof checking or `dual` for fresh Errand and Rzk checks. The tests cover numerical examples, input rejection and agreement with the published results.

## Hybrid vector-to-path retrieval

Use [the 48-source bank](hybrid/README.md) from the repository root. The following commands work offline with `langc` and `sqlite3` on `PATH`. Put `rzk` on `PATH` for `dual` and `exportProofs`.

```sh
langc run hybrid.lang inspect hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid.lang search hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
langc run hybrid.lang dual hybrid/blind.json hybrid/nomic.json hybrid/seal.json hybrid/qwen.json
langc run hybrid.lang exportProofs Q-1101 hybrid/labeled.json hybrid/nomic.json hybrid/seal.json
```

All modes rank the same sentence text. `inspect` stops at field eligibility. `search` checks each source transfer with Errand. `dual` also checks it with Rzk. `exportProofs` runs both checkers on the selected query and returns the actual programs. The input paths name the bank, the embedding response, its seal and optionally an offline Qwen role transcript. Without a transcript every query must supply its roles.

For `Q-1101` the highest-ranked document concerns the right parcel on a different day. Two sources support tracking, and only `D-11A` supports the receipt. The three witnesses travel from **source to query**. Inspect `result.shortlist` and `witnesses` in the export. In each proof the role permutation and the field index determine which payload a `PathP` can carry.

In [the checked run](hybrid/checked.json), `Q-1102` receives tracking and refuses a disputed receipt. `Q-1105` receives neither field because the right document ranked fifth. An off-list source can prevent a transfer but cannot contribute a value. See [the replay instructions](hybrid/README.md#run-offline) for the evaluation, test suites and input format.

## Evidence-guided retrieval

Use the [second 48-source bank](evidence/README.md) to compare candidate selection with the field checks held fixed. The four policies share a limit of four sources for both fields. Try the same query with and without a reserved parcel slot.

```sh
langc run evidence.lang inspect vector evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence.lang inspect guided evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence.lang inspect parcel evidence/labeled.json
langc run evidence.lang inspect occurrence evidence/labeled.json
```

In each row, `base` is the initial ranking. Only vector methods expose `cosineE9`, a cosine rounded to billionths. `reserved` identifies a key match even if it is already present. `displaced` names the source it removed, if any. `shortlist` gives the final ordered IDs. A key match never bypasses role, field or conflict checks.

For `Q-N05`, [guided retrieval](evidence/guided-dual.json) adds `D-NE` and recovers both fields. For `Q-N10` the guide adds the first delivery of a case and drops the one with its receipt. [Occurrence retrieval](evidence/occurrence-dual.json) retains the exact event and recovers the receipt. Inspect the difference with Rzk on `PATH`.

```sh
langc run evidence.lang exportProofs Q-N10 guided evidence/labeled.json evidence/nomic.json evidence/seal.json
langc run evidence.lang exportProofs Q-N10 occurrence evidence/labeled.json
langc run evidence.lang dual occurrence evidence/blind.json evidence/qwen.json
```

| Entry | What it checks |
|---|---|
| `inspect` | Reports field eligibility and candidate selection. It makes no proof claim. |
| `search` | Runs the Errand checker on every supporting source before emitting transfers. |
| `dual` | Requires both Errand and Rzk for every supporting source. |
| `exportProofs` | Takes the query ID before the method and returns both proof programs for each match of that query. |

The optional final Qwen transcript must match the query bank. `unbound` records a role abstention, `conflict` a disputed value and `no-match` an absence of eligible support. All three leave the field empty. A missing checker fails a required proof. The [comparison report](evidence/README.md#results) counts abstentions in the original denominator.

## Checked identity bridges

A query can carry a carrier and parcel ID even when a source has only a local label. Open [the bank](bridges/labeled.json) and [the registry](bridges/registry.json) side by side. For `Q-A02`, the source `S-A02` bears label `DOCK / A-02` and slip `V-A02`. Its unique matching assignment names `PLOVER / A-732`. The same code from `HALL` belongs to another parcel.

```sh
langc run bridge.lang inspect direct bridges/labeled.json bridges/registry.json
langc run bridge.lang inspect alias bridges/labeled.json bridges/registry.json
langc run bridge.lang search roles bridges/labeled.json bridges/registry.json
langc run bridge.lang dual guided bridges/blind.json bridges/registry.json bridges/nomic.json bridges/seal.json bridges/qwen.json
langc run bridge.lang exportProofs Q-A02 alias bridges/labeled.json bridges/registry.json
rzk typecheck bridges/Q-A02-receipt.rzk
```

Use `inspect` for candidate lists and eligibility, `search` for Errand checks, and `dual` for both Errand and Rzk. `exportProofs` runs both checkers on the supporting hits of one query. For `Q-A02`, direct lookup finds no candidate. Alias lookup yields `T-A02` and `R-A02`. In the exported receipt, follow `bridge`, `index-path`, `indexed-field` and `transfer`. The parcel component follows the checked assignment. The event, interval and completed status must still agree.

The `identities` array distinguishes `direct`, `linked`, `unregistered`, `ambiguous`, `slip-mismatch` and `source-mismatch`. A failed identity cannot supply a field or create a dispute. Try `Q-A05` and `Q-A23` for the two incompatible claims on one label. Neither query gets a witness. With `Q-A01`, both admitted sources agree on tracking and disagree on the receipt. Even direct lookup sees the conflict because the veto checks the full admitted catalog.

For a new bank, preserve the [record format and input limits](bridges/README.md#input-contract). The registry is a trusted input. A consistent but false assignment can pass the checks. The [offline comparison](bridges/README.md#offline-replay) accepts only the published bank and registry.

## Multi-hop identity bridges

The card, two intermediate records and the terminal record all carry the same local code. The issuer, record ID and slip distinguish the four marks.

```sh
langc run routes.lang inspect roles bridges/labeled.json routes/registry.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json routes/registry.json
rzk typecheck routes/Q-A10-receipt.rzk
```

Find `S-A10` in `identities`. Its `route.marks` follow the registry in order. Each row must match the previous row's declared successor, including the new slip and record ID.

| Record | Issuer | Local code | Declared successor | Direct parcel claim |
|---|---|---|---|---|
| S-A10 | DOCK | A-10 | H-A10 | PLOVER / A-07 |
| H-A10 | RELAY | A-10 | D-A10 | PLOVER / A-07 |
| D-A10 | DEPOT | A-10 | Z-A10 | PLOVER / A-07 |
| Z-A10 | END | A-10 | Terminal | PLOVER / A-07 |

The [receipt proof](routes/Q-A10-receipt.rzk) starts at `end-composed` and uses `rebase` three times to express the assignment at the original label. The parcel stays fixed. The first three records also give shorter routes to it.

1. Compare `shortcut-1` with `composed`. The shortcut follows the first step and uses the claim at H-A10. The path `identity-square-1` compares those two assignments with fixed endpoints.
2. Follow `index-square-1`. The receipt depends on the parcel, occurrence `E-A10`, exact interval and completed status. Matching the parcel alone would leave the occurrence undetermined.
3. Read `field-square-1`. At each position across the square, the inner `PathP` carries `R-A10` along the corresponding index path. The outer `PathP` compares the two transfers. The other two shortcuts have their own squares.

Now use `Q-A04` with the same registry. Its shortcut looks usable, but a declared successor is missing. The source is `unregistered` and the export contains zero witnesses. For a narrower refusal, run

```sh
langc run routes.lang exportProofs Q-A02 roles bridges/labeled.json routes/field-registry.json
```

The receipt confirmations disagree. Only `T-A02` survives. Inspect the same graph to see `receipt` in the card's `withheld` list. See the [input contract, controls and replay commands](routes/README.md).

## Branching identity paths

Start with the same card and query as in the previous example. Only the registry changes.

```sh
langc run routes.lang inspect roles bridges/labeled.json branches/registry.json
langc run routes.lang exportProofs Q-A10 roles bridges/labeled.json branches/registry.json
rzk typecheck branches/Q-A10-receipt.rzk
```

Find `S-A10` in `identities`. Its status is `branched`. Both entries in `route.paths` end at the same parcel, `PLOVER / A-07`. Each has its own list of marks and shortcuts.

```text
         D-A10 (DEPOT)
        /             \
S-A10 *                 G-A10 * ---- Z-A10
        \             /
         H-A10 (RELAY)
```

The stars indicate direct parcel claims on forwarding records. Following the upper path first visits the gate once. The lower path may visit the same gate because the cycle check uses the ancestors of that path. If either path returned to S-A10, the check would fail.

Open the [standalone receipt](branches/Q-A10-receipt.rzk) and find `composed`. The upper path supplies the reference transfer. The lower path is `branch-1`. Three more paths end early at a direct claim.

| Compared with `composed` | Marks used | Receipt comparison |
|---|---|---|
| Complete second path | S, H, G, Z | `field-square-branch-1` |
| Claim before the split | S | `field-square-shortcut-0` |
| Gate reached through the depot | S, D, G | `field-square-shortcut-1` |
| Gate reached through the relay | S, H, G | `field-square-shortcut-2` |

Follow `identity-square-branch-1` to `index-square-branch-1` and then `field-square-branch-1`. The two routes agree on the parcel at the source registration. The receipt also depends on the completed occurrence and exact interval. The outer `PathP` compares two ways to transport `R-A10` along the corresponding index paths. Both begin and end at the same indexed values.

Try two failures.

```sh
langc run routes.lang exportProofs Q-A05 roles bridges/labeled.json branches/registry.json
langc run routes.lang exportProofs Q-A09 roles bridges/labeled.json branches/field-registry.json
```

For Q-A05 the terminals disagree on the parcel. The witness list is empty. For Q-A09 one interval ends a second later. The receipt is withheld, but the tracking witness still carries `T-A07`. The [benchmark](branches/README.md) compares these decisions with what happens when only the first successor is visible.

## Coherence between route comparisons

Q-A11 has four complete routes. All end at Z-A11 and all carry tracking number `T-A07` and receipt `R-A11`. The question here is whether the *comparisons* of those transfers agree.

```sh
langc run routes.lang exportCubes Q-A11 roles bridges/labeled.json branches/registry.json
langc check --json cubes/Q-A11-receipt.lang
rzk typecheck cubes/Q-A11-receipt.rzk
```

Look at `witnesses[1]` in the JSON. Its `route.paths` are numbered from zero. The letters below omit the common `-A11` suffix.

| Number | Registrations | Rzk name | Role in the first cube |
|---:|---|---|---|
| 0 | S, D, X, Z | `composed` | C, the reference |
| 1 | S, D, Y, Z | `branch-1` | A, the starting route |
| 2 | S, H, X, Z | `branch-2` | B, the intermediate route |
| 3 | S, H, Y, Z | `branch-3` | Used in the second cube |

Open the [Rzk receipt](cubes/Q-A11-receipt.rzk) at `fill-1`. Its bottom is the comparison from route 1 to route 2, and its right edge compares route 2 with route 0. Evaluating it at `1_I` gives the composite `via-1`. The term `identity-cube-1` compares the direct square with that composite. Every slice keeps the same two boundary paths.

Follow `index-cube-1` to `field-cube-1`. The index tracks the parcel, completed occurrence and interval. The outer `PathP` compares two squares of receipt transfers at those indices. Look for `composeCheck1` in the [Errand receipt](cubes/Q-A11-receipt.lang) to see the link to ordinary path composition.

The second cube uses routes 2, 3 and 0. Try `langc run cube-mutations.lang checks`. One test substitutes `to-root-3` in the first filler, where the boundary requires `to-root-2`. Both are declared and reach the right parcel. The type error identifies the different intermediate route. The [experiment notes](cubes/README.md) give the scope and cost of these checks.

## Route-dependent field actions

Suppose the starting slots contain Edith, Wesley and Julian, in sender, courier and recipient order. Each slot also has a disclosure setting. The instruction `cab` moves the first item to slot C, the second to A and the third to B. Read the result in order A, B, C.

```sh
langc run actions.lang transfer actions/three.json actions/registry.json
```

| Slot | Before | After |
|---|---|---|
| A | Edith, full | Wesley, initials |
| B | Wesley, initials | Julian, omit |
| C | Julian, omit | Edith, full |

The [report](actions/result.json) shows how each route got there. Follow path 0 by hand. `bac` swaps the first two items, yielding Wesley, Edith, Julian. Then `cba` reverses the list to Julian, Edith, Wesley. Finally `bca` moves Julian to B, Edith to C and Wesley to A. The settings follow the same moves. The report includes the original names even for `omit`. It demonstrates how to transport a policy, so use synthetic data.

Now change just the handoff from H to X. Leave the graph, parcel, completed delivery and receipt alone.

```sh
langc run actions.lang transfer actions/swapped.json actions/registry.json
```

The command exits 2 with `action-disagreement`. Path 2 now puts Julian first and Wesley second. If both had the display name Jay, the visible names would still read Jay, Jay, Edith. The first two settings would be wrong.

For the proof, open [the Rzk example](actions/three.rzk) and find `agrees-2`. It compares functions for an arbitrary type `A`, so it does not rely on particular names. Then follow `field-cube-1` for the comparison through path 2 and `applied` for the concrete payload. The [experiment notes](actions/README.md) explain the proof boundary and how to reproduce the two graphs.

## Handoff-by-handoff dependent paths

A route can arrive with the right names, disclosure settings and receipt after assigning the wrong role in transit. To see this, use path 2 of the three-route example, S → H → X → Z.

```sh
langc run journeys.lang compose actions/three.json actions/registry.json journeys/charts.json
```

Open the third trace in the [checked result](journeys/result.json). Each row records the cumulative permutation from S, the roles now occupying slots A, B and C, and the corresponding names and settings. The receipt `R-A11` belongs to the shared action evidence.

| Registration | Chart | A | B | C |
|---|---|---|---|---|
| S | `abc` | Edith, full | Wesley, initials | Julian, omit |
| H | `cab` | Wesley, initials | Julian, omit | Edith, full |
| X | `bca` | Julian, omit | Edith, full | Wesley, initials |
| Z | `cab` | Wesley, initials | Julian, omit | Edith, full |

Now swap A and B on arrival at H, and undo the swap before continuing to X. The [altered plan](journeys/compensated.json) changes S → H from `cab` to `cba` and H → X from `cab` to `acb`. Try both commands against that same plan.

```sh
langc run actions.lang transfer journeys/compensated.json actions/registry.json
langc run journeys.lang compose journeys/compensated.json actions/registry.json journeys/charts.json --bundle
```

The first command succeeds. At X the two histories already agree again. The second exits 2 with `chart-disagreement` on standard error and empty standard output. At H, Julian with `omit` would briefly occupy A and Wesley with `initials` would occupy B. The [independent chart](journeys/charts.json) requires the reverse.

For the accepted journey, follow `stepLaw1`, `assembled2`, `compare2` and `sectionLaw` in [Errand](journeys/three.lang). In [Rzk](journeys/three.rzk), follow `step-law-1`, `hop-1`, `assembled-2` and `compare-2`. The [proof guide](journeys/README.md#how-the-dependent-paths-compose) explains the slot types, receipt and square used at each join.

## Associativity of three handoffs

Look at the first route S → D → X → Z. The [result](associations/result.json) lists the same three relay numbers twice. On the left, paste S → D and D → X before continuing to Z. On the right, paste D → X and X → Z first. Each grouping knows how to reach the direct lift from S to Z. Do the two comparisons agree as we change the grouping?

```sh
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json
langc run journeys.lang associate actions/three.json actions/registry.json journeys/charts.json --rzk
```

In [the first Errand proof](associations/route-0.lang), `regroup0` passes the same three registered legs to `compareThree`. The path `rebracket` changes their grouping. The dependent square `comparisonLaw` keeps the direct lift fixed as the starting path changes. Its projection carries the field and receipt throughout the square. In [Rzk](associations/three.rzk), `coherence-0` checks the two comparisons against the destination supplied by `agrees-0`.

Try replacing the first command's plan with `journeys/compensated.json`. The command still stops at H, even though the first route goes through D. All routes must pass the chart checks before any proof is exported. The [walkthrough](associations/README.md) explains how the two checkers establish the result and what happens on shorter routes.

## Pentagon coherence for four handoffs

Run the same four registered handoffs through all five groupings.

```sh
langc run pentagons.lang prove pentagons/shared.json
langc run pentagons.lang prove pentagons/shared.json --rzk
```

Open [the report](pentagons/result.json) at `pentagons[0]`. Both lists start at `[[[0,2],5],7]` and end at `[0,[2,[5,7]]]`. The shorter list passes through the balanced grouping `[[0,2],[5,7]]`. The longer one groups 2 with 5 first. Each move applies the same three-handoff reassociation as in the previous experiment.

Read `journey.journeys[0]` alongside those trees. At S-C1 the names are Paz, Nora and Theo. At S-E1 they are Nora, Paz and Theo. Both intermediate rows matter. The [Errand certificate](pentagons/route-0.lang) carries the comparisons to the direct path through the change of grouping. The [Rzk proof](pentagons/shared.rzk) uses the faces of one compatible four-dimensional cell.

Try `pentagons/compensated.json` in the first command. A change at S-D1 on another branch is undone before the destination, so a check of the final row alone would miss it. The command identifies the mismatch and withholds all proofs. The [walkthrough](pentagons/README.md) also shows how to change just one face of a generated proof.

## Removing a certified identity handoff

Run these commands with the same offline tools.

```sh
langc run units.lang prove units/shared.json
langc run units.lang prove units/shared.json --source 1
langc run units.lang prove units/shared.json --rzk
```

Open [the result](units/result.json) at `journey.journeys[1]`. The names at S-A1 and S-D1 are Theo, Nora and Paz in both cases. The indexed records differ. Relay 3 really connects the two stops, even though its permutation is `abc`.

Now read `units[1].triangles[1]`. It inserts `{"stay":2}` at S-D1, the stop between relays 3 and 6. The direct route removes the pause from the end of relay 3. The other route moves the parentheses first and removes the pause from the beginning of relay 6. Both finish at `[3,6]`.

In the [Errand source](units/route-1.lang), `stay1at2` has the same registration at both ends. `join1at2` receives the actual two legs, and `certified1at2` uses the delivery tag and row. The [Rzk file](units/shared.rzk) checks the corresponding `triangle-1-at-2`. See [the proof guide](units/README.md#what-the-checkers-establish) for the different assumptions of the two constructions.

## When two route descriptions should share a result

Run the following from the project root with the offline tools.

```sh
langc run grouping.lang search grouping/example.json
langc run grouping.lang search grouping/paired.json
langc run group-authority.lang certify three S-A11
```

In [the first request](grouping/example.json), each presentation contains four trees, one per branch. Look at the first tree. Both `[0,[2,6]]` and `[[[0,{"stay":1}],2],6]` follow relays 0, 2 and 6. In the second tree, stop 1 is a pause between 0 and 2. The last command shows the permitted forms of each branch. Search always checks the underlying proofs itself.

In [the first result](grouping/result.json), `result.expanded.ranking` gives all four slots to S-A11. In `result.grouped.ranking`, S-A10, S-A07 and S-A09 are visible again. The score of S-A11 stays 945770496 in billionths of cosine similarity. Read the source lists under `supplied.tracking` to see what changed even though both results still give T-A07.

Now open [the paired result](grouping/paired-result.json). Both S-A11 histories survive. In `histories[1].journey.journeys[0]`, X-A11 hands the parcel to G-A11. The field order stays the same, but the registration changes. [The forged request](grouping/forged.json) tries to treat that relay as a pause. Running it with `search` returns `uncertified-presentation` and no ranked output.

See [the study and reproduction steps](grouping/README.md) for all 96 queries, including the difference between recovering the original sources and recovering the distinct histories.

## When a source has several checked histories

Run both searches to move the same source from first to fourth.

```sh
langc run sources.lang search grouping/paired.json
langc run sources.lang search sources/fourth.json
```

In the [first search](sources/paired-result.json), open `result.sourceRanked.ranking[0]`. S-A11 has score 945770496 and two histories. Compare their first branches in `histories[0].journey.journeys[0]` and `histories[1].journey.journeys[0]`. Only the second route visits G-A11. The next three slots belong to S-A10, S-A07 and S-A09. In `result.historyRanked`, S-A11 took two slots and S-A09 was missing. Compare `supplied.receipt.sources` in the two views. The new view cites S-A11 once and keeps both journeys available for inspection.

The [second request](sources/fourth.json) changes only the query to Q-A10. In the [result](sources/fourth-result.json), compare `result.historyRanked.ranking[3]` with `result.sourceRanked.ranking[3]`. Both give S-A11 the same score of 827829409. The old list ends with S-A11/three. The new fourth slot also contains S-A11/four. Checking only the four source IDs would miss this difference.

Run `langc run source-cutoff.lang check` to see a match move across the cutoff. Compare `earlier-match` with `later-match` in [the output](sources/cutoff.json). The two tied scores stay fixed. Moving C01 behind C06 in the catalog puts C01 outside the winners. In `receipt-veto`, C01 wins but a contradictory record outside the shortlist still blocks the receipt.

The [source study](sources/README.md) explains the counting rules, the dependent path over a retained history and the limits of the experiment.

## When two checked histories disagree

```sh
langc run reconcile.lang example mixed
langc run reconcile.lang search reconciliation/mixed.json
langc run history-cutoff.lang check
```

Open the [mixed request](reconciliation/mixed.json). The two S-A11 histories have different context digests. Both carry T-A07, and only the first reports R-A11. In the [result](reconciliation/result.json), compare `baseline.supplied.receipt` with `reconciled.supplied.receipt`. The value has become `null`, and `withheldBy` names the longer route. Tracking still has one source. To inspect the handoffs, match the candidate name to `proofs[].journey.action.paths`.

Try a copy of the request with `"R-ALT-1"` in place of that withheld receipt. A contrary claim changes `withheld` to `conflict`. Compare `one-remains` and `unranked-disagrees` in the [controlled output](reconciliation/cutoff.json). A second source can support a field that the first one withholds. A contradiction from outside the top four can still block a matching field.

The [experiment and reproduction guide](reconciliation/README.md) explains the dependent paths and compares the six interventions. The baseline and observations stay visible for auditing. Use the reconciled fields to see which transfers the policy allows.

## Inspect evidence from individual branches

```sh
langc run reconcile.lang branchExample split
langc run reconcile.lang branchSearch branch-fields/split.json
langc run history-cutoff.lang branchCheck
```

Start with [the split result](branch-fields/result.json). In `reconciled.supplied`, tracking still credits S-A11 once. The receipt has two explanations. Follow `withheldBy` to `S-A11/three/depot/west` and `contradictedBy` to `S-A11/four/relay/east`. Under `histories`, the first history withholds the receipt and the second conflicts. Both histories retain all four branch reports.

In a copy of [the request](branch-fields/split.json), change the contrary receipt on `S-A11/four/relay/east` from `R-ALT-1` to `R-A11`. The receipt becomes withheld. Fill the null receipt on `S-A11/three/depot/west` with `R-A11` and the receipt becomes eligible. Delete that entire observation and both fields lose support from S-A11. The response names the missing branch in `missingBy`. The [experiment guide](branch-fields/README.md) explains how the route keys, field decisions and independent checks fit together.

## Trace a reported field back to its origin

Start with [the copied request](provenance/query.json) and [its result](provenance/result.json). The fast replay reads the checked split example. Search rebuilds the branch proofs and also accepts new readings.

```sh
langc run provenance.lang replay provenance/query.json
langc run provenance.lang example per-branch
langc run provenance.lang example per-branch | langc run provenance.lang replay -
langc run provenance.lang search provenance/shared.json
```

In `support.supplied.tracking`, compare `supportingReports`, `creditedSources` and `distinctOrigins`. The first replay has eight reports, one source and one origin. Each entry under `origins[].reports` points to the site that reported it. The second replay changes only labels. The eight reports now cite eight origins and still credit the same single source. Follow `retrieval.reconciled.supplied.receipt` in both results to see the same contradiction and withholding.

In [the smaller request](provenance/shared.json) two catalog sources name the same tracking origin. Give just the second one the label `O-PICKUP-2` in a copy and run `search` on it. Two declared origins now pass the threshold. This experiment also shows why a caller's declarations alone cannot establish independence. The [benchmark and proof notes](provenance/README.md) cover both role views and all ten scenarios.

## Follow a renamed observation

Run [the request](lineage/query.json) against the saved proof, then change only the parents using the example generator.

```sh
langc run lineage.lang replay lineage/query.json
langc run lineage-examples.lang generate separate | langc run lineage.lang replay -
langc run lineage-examples.lang generate diamond | langc run lineage.lang replay -
langc run lineage-examples.lang generate overlap | langc run lineage.lang replay -
```

In `support.supplied.tracking`, the four runs have eight labels apiece. The root counts are 1, 8, 1 and 2. Only the separate case supplies a `disjointPair`. In the diamond, follow `lineage.tracking.O-S-A11-H3-DE.parents` to the two intermediate records. Both paths end at `P-O-S-A11`. In the overlap case the same two parents appear on every report. Compare `provenance.retrieval` across runs to see the same search and receipt veto.

For a short request you can edit by hand, run `langc run lineage.lang search lineage/shared.json`. Two sources cite different copies of one pickup. In a copy of [the file](lineage/shared.json), set both copies' `parents` to `[]` and remove the relay and pickup records. Both labels now count as roots. The [validation rules and benchmark](lineage/README.md) explain what evidence that change assumes.

### Check where an observation was collected

Start with the two versions of the short request above. Both name the same two copies. Only the first supplies their ancestry. Give both runs the same [depot register](collection/depot.json).

```sh
langc run collection.lang search lineage/shared.json collection/depot.json
langc run collection.lang search collection/unlinked.json collection/depot.json
```

Look at `bindings.tracking`. The first run matches `O-PICKUP-1` to an event at `DEPOT-1`. In the second run, `O-COPY-1` and `O-COPY-2` are roots. Neither appears in the register. Under `support.supplied.tracking`, `distinctEvents` drops from one to zero and both IDs appear in `unmatchedRootIds`. The answer remains visible in `lineageResult`.

Now hold the request fixed and change which events the register assigns to the eight roots of `Q-A11`. Replay uses the saved branch proof.

```sh
langc run collection.lang replay collection/query.json collection/pickup.json
langc run collection.lang replay collection/query.json collection/mixed.json
langc run collection.lang replay collection/query.json collection/separate.json
```

The tracking counts are 1, 2 and 8. The middle file reuses an event number at a different collector. Compare the full pairs in `events`. The [register format, proof checks and results](collection/README.md) explain why two different events alone need not give two disjoint accounts.

## Check the delivery behind a reading

Run the preceding example with a separate file assigning pickups to delivery occurrences. Use the same query and register both times.

```sh
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/trip.json
langc run delivery-scope.lang replay collection/query.json collection/pickup.json delivery-scopes/previous.json
```

Compare `queryDelivery` with `bindings.tracking["O-S-A11-H3-DE"].delivery`. Both runs concern parcel `A-07` at `PLOVER`. The second file assigns the pickup to `E-A07`. The catalogue says the query concerns `E-A11`, so the status is `wrong-occurrence`. The earlier count of one remains in `collectionResult.support.supplied.tracking.distinctEvents`. The new count in `support.supplied.tracking.distinctEvents` is zero. All eight aliases are listed in `unmatchedRootIds`.

To recompute the proof for a different query, try the smaller two-copy case.

```sh
langc run delivery-scope.lang search lineage/shared.json collection/depot.json delivery-scopes/depot.json
langc run delivery-scope.lang search collection/unlinked.json collection/depot.json delivery-scopes/depot.json
```

With the parent links, both copies trace back to a single registered pickup on the right delivery. Without them, both roots are unregistered. [Read the file format and reproduce the eight comparisons](delivery-scopes/README.md).

## Check which collectors the origins share

Start from the [saved response](collectors/result.json) or reproduce it with the pinned compiler.

```sh
langc run delivery-scope.lang collectorReplay collection/query.json collectors/study/history-register.json collectors/study/history-scopes.json
```

For the supplied tracking field, open `deliveryResult.support.supplied.tracking`. It lists eight pickups. Now open `support.supplied.tracking`. The four three-handoff origins share one collector. The other four share a second collector. That leaves 16 pairs with no collector in common. The receipt conflict remains visible inside the delivery result, with zero collector credit for that field.

To see why a count alone can mislead, run two new searches for `Q-A01`.

```sh
langc run delivery-scope.lang collectorSearch collectors/query.json collectors/overlap-register.json collectors/overlap-scopes.json
langc run delivery-scope.lang collectorSearch collectors/query.json collectors/separate-register.json collectors/separate-scopes.json
```

Both have four matched pickups and three collectors. Compare `byOrigin` for the two copies. In the first run, both rely on `DEPOT-2`. In the second, pickup `P-2` belongs to `DEPOT-1`, so the two collector sets are disjoint. Each result retains the delivery report, proof and ranking. See [the collector study](collectors/README.md) for the partial-coverage control and the independent audit.

## Live inference

Use the existing shared Ollama instance at `127.0.0.1:11434` with `qwen3:4b-instruct-2507-q4_K_M` already installed. The workload check in [local-model.lang](local-model.lang) uses macOS tools. Confirm `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` processes first. If another model is loaded, a worker is stopping, or ownership is unclear, defer the live commands. Leave other workloads running.

```sh
langc run pathc.lang embed "Tao borrowed a blanket from Suri."
langc run pathc.lang embedDelivery "Paz received a parcel that Nora sent via courier Theo." --bundle
langc run pathc.lang compareDelivery "Paz received a parcel that Nora sent via courier Theo." "Theo delivered Nora's parcel to Paz."
langc run pathc.lang compareLoan "Mira lent a book to Ivo." "Ivo borrowed a book from Mira."
```

1. The selected command fixes the frame. Frozen Qwen returns a JSON assignment using names in the sentence. Each name must be distinct, supported by the token grammar and located exactly once.
2. The host computes a role map from the actual mention positions. It exchanges the two names for a loan or rotates all three names one place to the left for a delivery. A second extraction must agree with the exact relabelling predicted by the map.
3. A separate call on the original sentence asks whether an actual loan or completed delivery is asserted. Only `happened` proceeds. All three calls use the same frozen model, so their errors may be correlated. This adds no learned parameters.
4. A fixed four-unit ReLU circuit handles loans. A table of six sparse permutation matrices handles deliveries. The host builds the requested proofs from fixed local modules and validated names and runs the checkers before writing any result.

The CLI sends the sentence and its renamed version only to the local endpoint. It has no training step, activation hook, weight modification, fitting step, background service or dependency on another embedding model. It uses up to three calls per input, at temperature zero and seed 11. The host programs run outside Qwen.

The comparison commands run the same extraction separately for each sentence, up to six calls total. The prompts never include the counterpart sentence or proposed assignment. The first unresolved input ends the comparison. The successful pair then uses the same matcher and proof generators as `align`.

In live smoke tests on 21 December 2026 the two comparisons above returned `cba` and `S`. Two further inputs illustrate the boundary.

| First description | Second description | Result |
|---|---|---|
| Paz received a parcel that Nora sent via courier Theo. | Nora delivered Theo's parcel to Paz. | Abstained with `role-conflict` |
| Paz received a book that Nora sent via courier Theo on Monday. | Theo delivered Nora's bicycle to Paz on Friday. | `cba` for participant roles, event identity unestablished |

The book and bicycle example would be a false positive for a query asking for the same delivery. A field tied to the parcel must remain with its original record.

### Replay the two binding responses

```sh
langc run pathc.lang replay 'Tao borrowed a blanket from Suri.' '{"lender":"Suri","borrower":"Tao"}' '{"lender":"Tao","borrower":"Suri"}'
langc run pathc.lang replayDelivery 'Paz received a parcel that Nora sent via courier Theo.' '{"sender":"Nora","courier":"Theo","recipient":"Paz"}' '{"sender":"Theo","courier":"Paz","recipient":"Nora"}' --rzk
```

Replay consumes the two inner JSON objects in order, with the original sentence first. It checks grounding, renaming and the requested formal witnesses. `demo` and `demoDelivery` are built-in replays. Replay makes no occurrence judgement. Its summary carries `mode = replay`. Live summaries carry `mode = qwen`.

### Failure behavior

Each sentence is a nonblank UTF-8 argument of 1 to 1,024 bytes. A participant is one alphabetic name of at most 64 bytes. Internal hyphens and straight apostrophes are supported. Exact spelling matters. A possessive suffix is preserved when renaming. Repeated mentions, multiword names, coreference, ambiguous events and multiple simultaneous relations are outside this prototype’s reliable scope.

| Exit | Meaning |
|---:|---|
| 0 | Success |
| 1 | Invalid arguments |
| 2 | Abstention, including missing names, inconsistent renaming, unconfirmed occurrence or disagreement between two embeddings |
| 3 | Model response error, unreadable file, invalid embedding or mismatched proof attachment |
| 4 | Proof module, checker or circuit error |
| 5 | Shared service busy or worker state unknown |
| 6 | Output write failed |

Decision errors and abstentions produce a JSON reason on stderr and no certificate on stdout. A missing `rzk` for a dual export produces `checker-rzk-unavailable`. Use a trusted working directory and trusted checkers on `PATH`. No code supplied by a model is executed.

## The two claims

**Errand.** [positive.lang](positive.lang) constructs equivalences from a chosen center of each fiber and a contraction at reflexivity. Two Kan fillings extend the contraction to arbitrary fiber points. Every negated interval symbol occurs in an endpoint face test. The path terms use no dimension reversal. The checker itself has a De Morgan interval.

For a permutation `p` on positions, Glue gives a loop of slot types. If `f` is the canonical field, the input field at source slot `s` is `f(p(s))`. The dependent line at parameter `i` sends `x` to `f(unglue x)`. Its two endpoints must compute to the observed mention order and the circuit’s role order. `fieldSquare` carries a path of fields across the same change. The [transport tests](delivery-test.lang) check every permutation against its slot action.

**Rzk.** [presentation.rzk](presentation.rzk) uses the [Dedekind interval `II`](https://rzk-lang.github.io/rzk/en/latest/reference/cube-layer.rzk/) and [extension types](https://rzk-lang.github.io/rzk/en/latest/reference/extension-types.rzk/). Its `Chart A p i` retains the source field and constrains a displayed value on the boundary. At zero the display is the original field. At one it is `p` applied to that field. `event` is a dependent line between these presentations. The generated finite name type has a constructor for each participant. `agreement` checks the displayed endpoints against the concrete tuples. Changing a single destination causes a type error.

Rzk checks a line of presentations. The stronger univalent loop with computed transport is checked in Errand. These are different constructions. The Rzk file uses the normal checker's Dedekind extension, with no holes or postulates. Rzk’s optional RSTT-only restriction excludes `II`. Rzk also documents a [type-in-type consistency limitation](https://rzk-lang.github.io/rzk/en/latest/reference/limitations/hurkens.rzk/). Treat both results as executable prototype evidence.

**Semantic boundary.** A consistent swap of the wrong roles can still produce a well-typed path. Neither proof establishes that the sentence is true, uniquely identifies the people, or even describes a completed event. The model’s judgement is evaluated separately in the [diagnostic](diagnostic.lang).

## Live diagnostic on 21 December 2026

We fixed expectations before each run and compared every participant, every role and the permutation. An expected abstention required exit 2 and no proof. All emitted live bundles passed both checkers.

| Procedure and examples | Correct role maps | Correct abstentions | Total |
|---|---:|---:|---:|
| Name extraction and renaming, original set | 8/8 | 5/6 | 13/14 |
| With occurrence check, same set | 8/8 | 6/6 | 14/14 |
| With occurrence check, fresh matched pairs | 6/6 | 6/6 | 12/12 |

The [baseline](diagnostic-baseline.tsv) accepted “Pia plans to send Ravi a box via courier Gus tomorrow.” Both proofs agreed with the proposed roles. This prompted the occurrence check, so the rerun is development evidence. We then wrote six new positive and negative pairs. On the [guarded run](diagnostic-guarded.tsv), the occurrence check stopped the original false positive and four fresh negatives. Seven remaining negatives stopped at name extraction. One attempt to start the guarded run ended on a local request error before any score. The complete run started from the beginning.

These examples are hand-authored, English and closely related. The original and fresh sets are small. There was no separate baseline run on the fresh pairs. The saved logs retain the scored results. Raw model replies were discarded. The current `langc run diagnostic.lang live` runs both sets with the occurrence check, sequentially, using the local service and both checkers. It stops on a service or checker failure. Keep the two recorded TSV files as historical observations.

The local validation used 28 checks in `tests.lang` and 10 more in `dual-tests.lang`. The suites include deliberately incorrect endpoints for both frames. Errand must reject the modified `agreement` with `PATH_END`. Rzk must reject the modified display, and its classic checker must also accept the original certificate.
