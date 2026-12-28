# Replay the issue retrieval comparison

Use a clean checkout with [the pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`), Rzk 0.11.5 and the
SQLite CLI on `PATH`. The measured run used SQLite 3.51.0 with JSON,
ordered aggregates and math functions. Run at the repository root.

```text
langc run reuse-verify.lang verify
```

The [verifier](../reuse-verify.lang) requires byte-for-byte reproduction.
It should print

```json
{"comparisons":18,"corruptionsRejected":12,"proofRuns":2}
```

There is no live model step, training, GitHub access or network request
during replay. The [raw embedding response](nomic.json) is an input.
The replay checks the exact request and response digests, dimensions
and scores. A digest cannot attest to which service produced a file.

## Frozen inputs and outputs

The commits below separate the steps of one experiment.

| Stage | Commit | What was fixed |
| --- | --- | --- |
| Bank | `f6ad2df` | [Protocol](PROTOCOL.md), [typed tickets](../reuse-bank.lang), [pools](tickets.json), [two scopes per link](readings.json) and [request](request.json) |
| Vectors | `6382c61` | One batch, [digest binding](binding.json) and [8 by 8 cosine matrix](cosines.json) |
| Requests | `b43e3be` | [Requested assertions](requests.json) and [manual source and assertion labels](expected.json) |
| Rules | `033e7af` | Prediction code and profile proofs |
| Predictions | `8a25da1` | All candidates, first choices and checked results, before grading |
| Grading | `91e4b01` | [Counts](results.json), [decision records](details.json), [candidate audit](audit.json) and replay |

The key was written manually from the supplied facts, separately from
both implementations. This is a controlled synthetic test by one author.
It has no independent human annotator. Four exports of the rules commit
kept the key out of prediction. Only the cosine matrix was supplied to
vector ranking. Ordinary lookup and Rzk got the same readings and late
requests, then each ranked with the same matrix and its own candidate
results. The last export combined their nominees with the checked table.
No grader existed in those exports. A replay reproduces their outputs
in a single checkout.

## Checks in order

| Count | Rebuilt and compared |
| ---: | --- |
| 5 | Tickets, embedding request, binding, cosine matrix and [frozen mapping declarations](../config/frozen.rzk) |
| 6 | [Ordinary results](ordinary.json), [candidate terms](candidates.rzk), [queries](queries.rzk), [transcript](answers.txt) under each checker, [decoded results](checked.json) |
| 4 | [Cosine](by-cosine.json), [ordinary](by-ordinary.json) and [checked](by-checked.json) first choices, then [shared releases](predictions.json) |
| 3 | Results, details and candidate audit |

To inspect a step, run its entry point. These commands print the selected
artifact without changing the stored files.

```text
langc run reuse-vectors.lang cosines
langc run reuse-evidence.lang ordinary
langc run reuse-checked.lang nbe
langc run reuse-rank.lang checked
langc run reuse-release.lang predict
langc run reuse-score.lang score
langc run reuse-audit.lang audit
```

[SQLite](../benchmark/cosine.sql) scores the 768-dimensional vectors.
Rows follow u1 through u8 and columns follow a through h. The
[ranker](../reuse-rank.lang) maps both axes to IDs before it restricts
a row to the original pool order. A missing score or a missing decision
is an input failure. A present null decision means hold.

Both Rzk modes check the inherited M3 proofs, the [profile
laws](profile-laws.rzk) and all candidate terms. Each must reject
[using the other profile](borrow-profile.rzk.fail),
[substituting another source](fall-through.rzk.fail),
[keeping a reversed flag](keep-old.rzk.fail),
[changing the expectation](change-expectation.rzk.fail),
[discarding a supported result](discard-usable.rzk.fail) and
[inventing a usable source](invent-source.rzk.fail). The diagnostic
must identify the failed equality and its definition. A missing file
or parse failure fails replay.

The Errand laws separately exercise the [ordering](../reuse-order-laws.lang),
[release](../reuse-release-laws.lang), [grading](../reuse-grade-laws.lang)
and [decision rule](../reuse-score-laws.lang). For example, run
`langc check --json reuse-order-laws.lang` to check pool order on ties,
a negative cosine, excluded sources and missing data.
