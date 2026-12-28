# Reusing regression checks across GitHub issues

**Six more usable checks came from choosing a source for the requested
execution profile.** The two methods that used migration evidence tied.
Both recovered all 13 justified checks on this synthetic bank. Cosine
retrieved seven. The three methods correctly withheld the other three
requests.

[Protocol](PROTOCOL.md) · [Tickets and pools](tickets.json) ·
[Late requests](requests.json) · [Results](results.json) ·
[All decisions](details.json) · [Offline replay](REPLAY.md)

## One ticket, two answers

In upgrade **u8** the search panel goes gray on the second visit to
a CSV row. Earlier issue **h** describes almost the same symptom.
Issue **g** is about a diff viewer. Both have test harnesses for the
preview cache. The maintainer asks for the **same** regression check on
both profiles. With `preview.flag` on, the second preview must reuse
the cached result.

| Where the test runs | What the supplied migration evidence says | First usable source | New assertion |
| --- | --- | --- | --- |
| Local | For h, two histories disagree about the flag polarity. For g, the runs agree that it stays the same. | g | `render.flag` on, expect reuse |
| Remote worker | For h, both histories reverse the polarity. For g, one history disagrees internally. | h | `render.flag` off, expect reuse |

The [same target vector](cosines.json) scored h at 0.925 and g at
0.676. Cosine chose h twice. Its local answer was a safe hold. Both
other methods changed sources with the profile. The expected behavior
survived the change of setting.

## What changed across the bank

Eight earlier reports and eight upgrades were embedded once in a single
batch. Each upgrade had a fixed pool of three. We introduced one local
and one remote request for each upgrade after freezing the vectors,
pools and [readings](readings.json). The 16 requests are paired within
eight upgrades.

| First-choice rule | Correct reuses out of 13 | Correct holds out of 3 | Misses | False releases | Selection errors | Transfer errors |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Cosine](by-cosine.json) | 7 | 3 | 6 | 0 | 6 | 0 |
| [Ordinary lookup](by-ordinary.json) | 13 | 3 | 0 | 0 | 0 | 0 |
| [Checked transport](by-checked.json) | 13 | 3 | 0 | 0 | 0 | 0 |

All six misses involved a blocked first choice with a usable alternative.
The shared [release check](../reuse-release.lang) withheld the assertion
on that source. It never tried a second ticket. These are **all** changes
of first choice between methods. Scores are rounded for display.

| Request | Cosine source and score | Why it held | Both evidence methods and score | Recovered assertion |
| --- | --- | --- | --- | --- |
| u1 local | a, 0.922 | Opposing histories | b, 0.700 | On, rebuild |
| u2 local | b, 0.918 | Empty history | d, 0.679 | On, reuse |
| u2 remote | b, 0.918 | Opposing histories | c, 0.632 | On, rebuild |
| u5 local | e, 0.900 | Opposing histories | f, 0.634 | Off, reuse |
| u5 remote | e, 0.900 | Conflicting runs and an empty history | h, 0.626 | Off, rebuild |
| u8 local | h, 0.925 | Opposing histories | g, 0.676 | On, reuse |

Within an upgrade, the local and remote winners differed on u1 (b and a),
u2 (d and c), u5 (f and h) and u8 (g and h) for both evidence methods.
Cosine never switched. Neither profile on u4 had a usable source.
On u6 the local check succeeded and the remote check had to hold.

## What the tie establishes

The [ordinary rule](../reuse-evidence.lang) tested the requested column
of every supplied table. [Rzk](profile.rzk) projected the requested
profile and computed the [checked transfer](../config/transport.rzk)
of the old assertion. Both ranked candidates with a supported result
first. All three methods used the [same ordering](../reuse-order.lang)
by cosine and original pool position within a tie. All released only the
[nominated ticket's checked result](predictions.json).

The [manual key](expected.json) lists an assertion or a hold for each
source. It allows more than one correct answer. On u3 local, for example,
h requires off and c requires on. Both must still reuse the cached
result. The [candidate audit](audit.json) found that ordinary and checked
results each matched all 48 labels, including 16 qualified sources.
Their nominees and released assertions agreed on every request.

The [decision rule](PROTOCOL.md#score-and-stop) supports using the
requested profile in retrieval. It gives **no evidence of an accuracy
advantage specific to paths**. The added value demonstrated by the
[proofs](profile-laws.rzk) is a checkable guarantee about the result
under the supplied readings. The proofs show that another profile
cannot change the answer and that a release preserves the payload and
requires agreement on the new setting in the requested profile.

The close wording matches and obstacles were constructed deliberately.
The harnesses, pool membership and migration records were supplied.
Only the profile affects eligibility here. The old setting and payload
determine the assertion to move. We did not infer migration evidence
from text, run real repositories' tests, or establish that two tickets
share a root cause. The [frozen reader study](../notes/README.md)
later replaced the supplied readings with interpretations of new
synthetic comments. Four incorrect checks passed both evidence methods.
