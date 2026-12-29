# Which ticket should a maintainer inspect first?

**Use Qwen to prioritize tickets and CI to decide which check transfers.**
On eight new synthetic GitHub issues the model order recovered **10 of
13 justified checks in 22 reads**. Cosine recovered **7 in 27**. Both
held all three requests without a usable source. Neither released an
incorrect assertion.

The [decision rule](PROTOCOL.md#decision-before-any-rankings) was fixed
before collecting the text. This was one prospective comparison with
[the same policies](../scan/README.md) that had been tested on familiar
issues. [Replay it offline](REPLAY.md).

## Results

Each issue has three candidate tickets and two later requests, one local
and one remote. Each request asks which new flag reproduces the old cache
behavior on the second preview of an unchanged input. A release must name
a supported ticket and give the correct new setting and cache outcome.
A miss is a hold when at least one candidate supports a check.

| Order | Read limit | Correct reuses | Correct holds | Misses | False releases | Reads |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Cosine | 1 | 5 | 3 | 8 | 0 | 16 |
| Qwen then cosine | 1 | 10 | 3 | 3 | 0 | 16 |
| Cosine | 2 | 7 | 3 | 6 | 0 | 27 |
| Qwen then cosine | 2 | 10 | 3 | 3 | 0 | 22 |

The [scores](results.json) and [request judgments](details.json) show
that both orders retained every correct one-read result. Cosine gained
`j3-remote` and `j8-remote` on its second reads. The model order found
both immediately. Its six second reads added no recoveries here.
On the [earlier bank](../scan/results.json) two second reads did recover
checks. Keep the two-read ceiling for this comparison.

With two reads the model's three additional successes were `j1-remote`,
`j4-local` and `j5-local`. For each, it put the only usable ticket first
and cosine put it third. The model proposed **the wrong flag in all
three**. Each release came from the selected trace.

## A useful ranking with a wrong answer

For [`j1`](reports.json) the docs pane shows stale highlighting after
an upgrade. The maintainer wants to migrate a cache regression check.
The [remote request](requests.json) starts with `preview.flag` off and
expects cache reuse. Qwen's [reading of comment V](readings.json)
suggested that off stayed off. Its proposal moved ticket `b` to the front.

Both remote histories in [the attachment](attachments/j1-b.json) give
the same pairing. In each run the old **off** and new **on** rows share
the identifier `B2`. The other two share `Z8`. Compare identifiers only
inside a run. The [checked result](one.json) uses `render.flag` **on**
and retains the expectation of reuse. The [executable reference](reference.json)
agrees. The identity of the UI bug itself is outside this claim.

The [proposal audit](audit.json) compares all 48 source and profile
pairs with the sealed key after scoring. Of 18 proposals, six were
exact, seven had the wrong flag for a usable source, and five lacked
support. Four more supported pairs received no proposal. In 26 pairs
both sides withheld. Among the model's ten correct first choices, CI
corrected four flags and confirmed six.

## Where both orders stopped short

Both missed `j2-remote`, `j6-remote` and `j7-remote`. In every case the
only supported source ranked third. The reader rejected the remote
structures for those sources in [replies S, W and R](replies.jsonl).
For instance, W returned three arrays of booleans, outside the
[specified format](../notes/prompt.txt).

For `j6-remote`, [comment H](comments.json) explicitly omitted one
observation. The reader filled it in, moving `h` ahead of `f`. The
[trace](attachments/j6-h.json) lacks the old on row. Both checks
withheld, and the search stopped before `g`. The third source's status
comes from the [independent key](expected.json) during grading. Search
never used that attachment for this request.

## What changed in this test

- A writer with no project history received only the [brief](brief.txt),
  [issue facts](report-facts.txt) and [shuffled run facts](facts.txt).
  We kept the [first wording](wording.tsv). The frozen reader received
  one comment at a time without the reports, issue IDs, late requests
  or reference outcomes.
- The [reference](../fresh-reference.lang) runs the old and new
  [preview implementations](../fresh-preview.lang) from a cold cache,
  then repeats the input. It compares rendered text and cache events
  on both calls for both settings. A unique match must agree across
  every run. Missing histories, empty histories and missing observations
  independently bar release. A [separate recorder](../fresh-monitor.lang)
  emits only run-local identifiers for the second cache event.
- Cosine ranks the frozen report embeddings. The other order puts
  candidates with a proposed assertion first. Both use descending
  cosine within a group and original pool order to break ties.
  A checked hold alone permits the second read.
- Each [individual replay](../fresh-inspect.lang) reproduced its log
  with only the visited attachments present. For early success the
  [proof](cases.rzk) quantifies over every possible unseen second
  finding. Both Rzk checkers and ordinary lookup agreed on the 48
  proposals and the 49 inspected profiles, counting repeats.

## Cost and scope

Each visit costs one read. Repeated opens count again, and the two-read
total includes the first visit once. The [measured commands](timing.json)
took 1.389 seconds for one Nomic batch of 16 reports and 137.280 seconds
for 24 additional Qwen calls. The model order uses both. These are
single local timings including startup and loading, separate from proof
replay and grading. Five fewer reads do not establish a wall-time saving.

**M5 supports model-guided inspection in this bounded setting.** Both
banks are small and synthetic. The executable reference avoids the
reader, matching algorithm and transport code, but shares the fixture
and run plan with the recorder. A fixture bug can affect both. The
tickets supply context for the preview check. The study does not
establish duplicate detection or performance on real repositories.

Proofs check the transfer under the recorded assumptions. Agreement with
ordinary lookup leaves the practical advantage of a path representation
open. The [two-call follow-up](../cache-transfer/README.md) reused the
remote evidence for ticket `b` on issue `j1`. Independently mapping each
call broke one regression test even though all rendered text matched.
