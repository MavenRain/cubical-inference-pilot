# M1. Generic semantic frames

**Hiring worked with two new JSON inputs.** The [declaration](hiring.json) names the employer and employee, permits changes of mention order and gives the hiring event ownership of the record ID. The [fixtures](hiring-cases.json) supply bindings, event evidence and expected decisions. The [frozen interpreter](https://github.com/MavenRain/cubical-inference-pilot/commit/b05059b9c9847e3d1e3b60f819cd84a188902a5f) produced all eight expected decisions. Adding hiring required no compiler, interpreter, proof template or test runner changes.

The source says “Alice hired Bob.” The supplied event is `H-42`, its status is `hired` and the hiring record ID is `HR-17`. The table compares the expected results with the [measured results](results/hiring.jsonl).

| Target or controlled change | Expected | Observed | Checked witnesses |
| --- | --- | --- | --- |
| Bob was hired by Alice. | Carry HR-17 | HR-17, order [1, 0] | [Roles and movement0](results/passive.json) |
| Bob hired Alice. | Abstain | `role-conflict` | None |
| Alice considered hiring Bob. | Refuse the field | `status-not-allowed` | [Roles only](results/considered.json) |
| Alice hired Bob again, event H-43. | Refuse the field | `key-mismatch` | Roles only |
| Same passive sentence, no event ID | Refuse the field | `missing-key` | Roles only |
| No supplied event status | Refuse the field | `missing-status` | Roles only |
| Target already says HR-18 | Preserve the target | `field-conflict` | Roles only |
| Alice hired Pat. | Abstain | `participant-mismatch` | None |

The passive and reversed sentences have the same mention order. Their role bindings differ. The considered case holds the event ID fixed to isolate the status check. Even with matching roles and ID, the declaration allows a record transfer only between two completed hires. An abstention produces no path. A field refusal can accompany a valid role path.

**Scope.** These are synthetic development cases. The runner reads the sentence as a label for people inspecting the data. It passes the supplied bindings to the interpreter. It never asks a model to infer a binding, event status or identity. Success tests reuse of the declaration language. It gives no estimate of accuracy on raw text or unseen domains.

## Reproduce the experiment

Run from the repository root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Both checkers run locally. No model, embeddings, training or network access are needed.

```sh
langc run frame-cases.lang check frames/hiring.json frames/hiring-cases.json
langc run frame-cases.lang bundle frames/hiring.json frames/hiring-cases.json passive
langc run frame-cases.lang bundle frames/hiring.json frames/hiring-cases.json considered
```

The first command emits one JSON line per case with `expected`, `actual`, `matched` and `checkedBy`. It fails on a disagreement or checker error. The next two commands return self-contained source text under `errand` and `rzk`. The positive bundle contains `movement0` in both. The considered bundle has a role witness and an Errand decision that records the refusal.

To compare two files directly, pass the declaration first. Add `--bundle` for the corresponding proofs.

```sh
langc run frames.lang compare frames/loan.json examples/lender-first.json examples/borrower-first.json
langc run frames.lang compare frames/delivery.json examples/fields/book.json examples/fields/later-delivery.json
```

In the second example, carrier POST and parcel P-104 match. Tracking number T-17 follows the parcel. The event ID changes, so receipt R-28 stays behind. Compare with [same-delivery.json](../examples/fields/same-delivery.json), where both fields travel.

A successful comparison exits 0 and includes both checker names. Inspect each field's status to see which transfers were authorized. An alignment refusal exits 2. Bad usage, malformed data, and checker failures exit 1, 3, and 4 respectively. The [fixture runner](../frame-cases.lang) can check an expected abstention and exit 0.

## What changed before the freeze

The [original comparators](../alignment.lang) use separate two-person and three-person representations. The [new interpreter](../frames.lang) uses one [role algorithm](../frame-route.lang), one [owner policy](../frame-fields.lang) and two reusable proof generators. Its frame-dependent inputs are [loan](loan.json), [delivery](delivery.json) and [hiring](hiring.json). A [compatibility adapter](../frame-import.lang) validates old embedding summaries and delivery records before translating them, including flattening a parcel into carrier and parcel keys. Imported proof bundles are unsupported.

Before adding hiring we compared every ordered pair within each of three existing sets. The [reference code](../frame-reference.lang) calls the original `compareClaims`, `loanChange`, `deliveryChange` and `authorize` functions. It translates the old results into the common reporting format. For example, a parcel mismatch becomes a mismatch on the first differing key. The [matrix runner](../frame-matrix.lang) checks both orders, forward and inverse positions, and each field's complete result. The old loan examples contain no agreement evidence. Their new missing-key result comes from the loan declaration and a separate test expectation.

| Cases and raw records | Matched / total | Checked alignments | Abstentions | Transferred fields |
| --- | ---: | ---: | ---: | --- |
| [2 loan orders](results/loans.jsonl) | 4 / 4 | 4 | 0 | 0 |
| [6 delivery orders and 2 conflicts](results/deliveries.jsonl) | 64 / 64 | 38 | 26 | 0 |
| [10 delivery records](results/fields.jsonl) | 100 / 100 | 100 | 0 | 21 tracking, 9 receipts |
| [Loan agreement fixtures](results/loan-cases.jsonl) | 4 / 4 | 3 | 1 | 1 agreement |
| [One](results/unary.jsonl) and [eight](results/eight.jsonl) role limits | 2 / 2 | 2 | 0 | 1 test field |
| [Hiring after the freeze](results/hiring.jsonl) | 8 / 8 | 6 | 2 | 1 hiring record ID |

In 13 of the 100 delivery-record pairs, tracking transferred and the receipt was refused. Pairs include identity comparisons and both directions. They share input records, so the counts describe regression coverage. The one-role identity and eight-role rotation are structural checks. All accepted alignments passed both checkers. The six extra pre-freeze fixtures and the eight hiring cases have hand-written expectations.

```sh
langc run frame-matrix.lang loans
langc run frame-matrix.lang deliveries
langc run frame-matrix.lang fields
langc run frame-cases.lang check frames/loan.json frames/loan-cases.json
langc run frame-cases.lang check frames/limits/unary.json frames/limits/unary-cases.json
langc run frame-cases.lang check frames/limits/eight.json frames/limits/eight-cases.json
langc run frame-tests.lang checks
```

The [14 integration checks](../frame-tests.lang) include two unmodified proof controls, seven edits rejected at the expected proof obligations, and five CLI checks. To audit the freeze, run `git diff --name-only b05059b 8432b33 -- '*.lang' '*.rzk'`. The result is empty. The [hiring commit](https://github.com/MavenRain/cubical-inference-pilot/commit/8432b33b5e470848288cee7b6ebca858046b86cb) adds the two inputs, generated results and documentation.

### Follow-up on larger frames

After the data-only experiment, a separate stress test found that the pinned Errand checker exhausted its memory arena when it checked eight transfers over seven or eight roles. Each field repeated the full chart proof. The [grouped construction](../frame-group.lang) now checks each field over its label and owner and transports the ordered group over the chart once. Rzk continues to check each field over the chart. The hiring experiment uses a single field and its saved proofs are unchanged.

```sh
langc run frame-cases.lang check frames/limits/many.json frames/limits/many-cases.json
langc run frame-group-tests.lang checks
```

The [eight-field fixture](limits/many-cases.json) exercises two owners. The [results](results/many.jsonl) show all eight fields moving for the same entry. When the entry changes, only item fields at positions 0, 2, 4 and 6 move. The [negative checks](../frame-group-tests.lang) reject a repeated group member, a substituted label and a changed value. These cases exercise the declared size limits. The checker still has finite memory and a timeout.

## Write a declaration

Every [declaration](../frame-schema.lang) has schema `semantic-frame-v1`, a frame name and five settings.

| Setting | Meaning |
| --- | --- |
| `roles` | One to eight distinct semantic roles. Each must bind to a different name. |
| `order` | `permutation` permits arbitrary reordering that preserves the bindings. `fixed` requires the same role sequence in both mentions. |
| `states` | Vocabulary of possible event states. A missing state is represented by JSON null. |
| `owners` | Each owner names its required keys, whether identical intervals are required, and the subset of eligible states. Empty owner states ignore status entirely. Otherwise both sides must supply the same eligible state. |
| `fields` | Each field belongs to one declared owner. Every owner must be used. Fields are checked separately in declaration order. |

All declaration lists have at most eight entries. Owners require at least one key. Symbols start with a letter and occupy at most 32 bytes. Key and field values occupy at most 48 bytes and may start with a digit. Both use ASCII alphanumeric groups separated by single hyphens.

For a new frame use [bound-frame-v1](../frame-bound.lang). Here is a target record for `frames.lang compare`.

```json
{
  "schema": "bound-frame-v1",
  "frame": "hiring",
  "roles": {"employer": "Alice", "employee": "Bob"},
  "mentions": ["Bob", "Alice"],
  "keys": {"event": "H-42"},
  "status": "hired",
  "interval": null,
  "fields": {}
}
```

Use each name exactly once in `mentions`. Names follow the pilot's [name grammar](../spans.lang). Use empty objects for absent keys or field values and null for an unknown interval or status. An interval is a half-open pair of UTC seconds with `0 <= start < end <= 253402300800`. Unknown entries and malformed values fail validation. The CLI reads up to 65,536 bytes per input.

A field can move when its owner requirements agree, its source supplies a value and its target has either no value or that same value. No conflict is overwritten. The first failed condition determines the refusal, in order of declared keys, interval, state, then value. These checks depend on the supplied evidence. Matching text and participants alone cannot establish event identity.

## What the proofs say

- [Errand](../frame-errand.lang) regenerates a decision from typed inputs and checks it against the complete reported transport, including refusals. The [slot generator](../frame-slots.lang) builds a finite type and an equivalence for the permutation. The role `PathP` follows its univalent line. A single [field path](../frame-view.lang) lives over that role chart, the frame and field label, and the owner's selected evidence. For multiple transfers, each `movement` preserves its label and owner and `allFields` places the group over the changing chart.
- [Rzk](../frame-rzk.lang) checks both inverse equations on a tuple layout. Over the [Dedekind interval](../presentation.rzk) it checks a dependent line of presentations with the two supplied role rows at the boundaries. For each grant it checks a dependent cell indexed by the chart and an encoded owner stamp. The two endpoints carry the same value.
- `forward[i]` is the zero-based target position of source mention `i`. The inverse reads back from the target. `movement0` denotes the first declared field's witness. A refused field has no movement witness.

The checkers establish different claims. Rzk does not independently evaluate the owner policy. Neither checker decides whether a sentence was read correctly or whether an identifier is genuine. [M2](../synthesis/README.md) replaces the supplied role and status bindings with frozen model readings and measures the errors.
