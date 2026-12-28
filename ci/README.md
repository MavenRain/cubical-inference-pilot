# What a saved CI trace can establish

**Use the trace when it is complete and unambiguous.** With the source
ticket already chosen, the trace recovered 11 of 13 justified checks for
each evidence method. Requiring Qwen to agree cut that to eight. Both
policies withheld every incorrect assertion. This was one comparison on
synthetic GitHub issues with known answers.

[Protocol](PROTOCOL.md) · [Replay](REPLAY.md) · [Decisions](decisions.json) · [Scores](results.json) · [Candidate audit](audit.json)

## One later request

In the [attachment for u1/b](attachments/u1-b.json), run `p` of the
first local history recorded the following observations, shown here
in setting order.

| Setting | Old `preview.flag` | New `render.flag` |
| --- | --- | --- |
| Off | K9 | V3 |
| On | V3 | K9 |

The same preview ID refers to the same observed preview within this
run. To reproduce K9, old off must become new on. The second local
history contains two runs, both with that same reversal. The remote
profile has a complete history and an empty one. It cannot justify
either setting.

Only after saving the histories did we introduce the
[request](../reuse/requests.json) for `u1-local`. It starts with the old
flag off and expects the second preview of an unchanged file to rebuild.
The [original proposal](../notes/predictions.json) for source `b` left
the flag off. The trace gives **on, rebuilt**. The policy requiring both
answers to match holds. It cannot change a proposal or switch sources.

## What changed at the same source

Each row covers the same 16 requests, with three candidate sources per
request. Thirteen requests have at least one usable source. A correct
hold means that no candidate qualifies. A miss means a usable source
exists and the policy returns no assertion. An incorrect assertion
counts as a false release, even on an answerable request.

| Original ranking | Release policy | Correct reuses | Correct holds | Misses | False releases |
| --- | --- | ---: | ---: | ---: | ---: |
| Cosine | Original proposal | 4 | 3 | 7 | 2 |
| Cosine | Trace only | **7** | 3 | 6 | **0** |
| Cosine | Require both | 4 | 3 | 9 | 0 |
| Ordinary or checked, each | Original proposal | 8 | 2 | 2 | 4 |
| Ordinary or checked, each | Trace only | **11** | 3 | 2 | **0** |
| Ordinary or checked, each | Require both | 8 | 3 | 5 | 0 |

The combined rule met its [target](PROTOCOL.md#decision-rule). It
retained the exact original correct reuses, released no new assertion
and removed every false release. Compared with the trace alone, it cost
**three correct checks per ranking**.

* Ordinary and checked each lost `u1-local`, `u3-remote` and `u8-remote`.
  The first and last proposals had the wrong flag. Qwen had withheld
  the middle one.
* Cosine lost `u3-remote`, `u7-local` and `u8-remote`. These lists
  overlap. Adding their counts would double count requests.

The [per-request results](details.json) separate the two remaining
misses for both evidence methods. On `u5-local` the selected source
was `e` and only `f` qualified. On `u8-local` the selected source was
`h` and only `g` qualified. The trace correctly withheld both. We kept
the [original choices](../notes/predictions.json) throughout and
consulted no alternate source for release.

Across **all candidates** there were 16 qualified source and request
pairs. A request can have more than one valid source. The trace matched
all 48 [manual labels](../reuse/expected.json), including 32 holds.
Requiring the proposal as well would lose six of the 16 qualified
pairs. The [audit](audit.json) lists them and separately compares the
decoded histories to the [earlier reference](../notes/reference.json)
and the transfers to a [direct replay](../notes-audit.lang).

## Which evidence counts

The [generator](../ci-fixture.lang) used the existing run tables and
assignments. It emitted 24 attachments with 48 profiles, 70 histories
and 93 runs. Each run has four rows. Identifiers deliberately recur.
The [reader](../ci-read.lang) matches rows only within one source,
profile, history and declared run. It treats the row order as irrelevant.

* The [matcher](../ci-match.lang) requires one observation for each
  version and setting. The two distinct IDs on each side must match
  bijectively. A missing, duplicated, ambiguous or unmatched observation
  invalidates that profile. An incorrect source rejects the attachment.
* The [archive](encoded.json) saves the four IDs and inferred mapping
  for each run. It preserves empty and conflicting histories. Releasing
  an assertion requires every history to be nonempty and every run to
  support the same resulting setting. The cache expectation travels
  unchanged.
* The [13 controls](controls.json) include six malformed local profiles,
  four types of missing or conflicting evidence in valid profiles,
  two positive examples and one wrong source. The [results](controls-results.json)
  preserve the remote answers in all 12 correctly labeled attachments.
  The [control proofs](controls.rzk) check both starting settings in
  both profiles, including holds against a concrete proposal.

## What the proof checks

Errand computes the four old-to-new ID comparisons. In Rzk a
[correspondence](witness.rzk) pairs a flag change with evidence that
its permutation matches that grid. The [laws](laws.rzk) show that any
two witnesses for one grid act identically on either old setting, and
that reading the resulting log recovers the witnessed change. The
[frozen terms](frozen.rzk) feed the existing [profile transfer](../reuse/profile.rzk).
The [48 comparisons](cases.rzk) check the original, trace and combined
answer together for each method and request.

The proofs begin with the comparison grid. They cannot establish that
a CI system emitted every row or that two IDs really denote the same
preview. The generator and reference use the same supplied facts.
The [protocol](PROTOCOL.md) and earlier errors were known. This test
demonstrates recovery and reuse in a bounded simulation. It provides
no estimate for real GitHub reports and no accuracy advantage for
checked transport over ordinary lookup.

The [bounded search experiment](../scan/README.md) let each order try
a second source after a hold. It recovered both remaining checks for
the model order. The [roadmap](../ROADMAP.md#current-experiment)
records the next test.
