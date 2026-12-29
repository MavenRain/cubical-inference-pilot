# Which flag switches preserve a regression check?

**Recording what the first call leaves in the cache recovered three
valid checks.** Ordinary table lookup and checked transport both
identified all seven valid transfers and withheld the one that would
break. The [previous rule](../cache-transfer/README.md) released only
the four constant settings. All three methods avoided incorrect releases.

Consider the [saved GitHub issue](../fresh/attachments/j1-b.json).
The old flag means bypass. The new flag means memoize. The saved
migration reverses each flag. A maintainer wants to keep the same
preview text and the same rebuilt or reused event on each call.

## One switch separates the workers

Start empty and turn bypass **on**, then **off**. The old code rebuilds
twice because the first call leaves nothing to reuse. The corresponding
new settings are **off**, then **on**.

* **Store** saves the first result even with memoization off. The second
  call reuses it. Withhold this check.
* **Discard** drops the first result when memoization is off. The second
  call rebuilds. Transfer the check.

The rendered text is identical throughout. The two new workers also
[agree on both constant tests](constants.json). Those tests alone
cannot tell a maintainer which worker preserves this switch.

| Old bypass | New memoize | Old events | Store events | Discard events |
| --- | --- | --- | --- | --- |
| off, off | on, on | rebuilt, reused | rebuilt, reused | rebuilt, reused |
| off, on | on, off | rebuilt, rebuilt | rebuilt, rebuilt | rebuilt, rebuilt |
| on, off | off, on | rebuilt, rebuilt | **rebuilt, reused** | rebuilt, rebuilt |
| on, on | off, off | rebuilt, rebuilt | rebuilt, rebuilt | rebuilt, rebuilt |

[Proposals fixed before execution](decisions.json) · [Executed sequences](traces.json) · [Scores](results.json)

## What counted as evidence

We froze [twelve one-call observations](observations.json). For each
of three programs and each flag value we ran one call from an empty
cache and another from a cache containing this exact input and preview.
Each row records the rendered string, cache event and resulting state.
The [protocol](PROTOCOL.md) excludes previous two-call traces from
the evidence.

The [ordinary method](../state-compose.lang) looks up call two using
the state returned by call one. The [typed method](composition.rzk)
requires that same connection in the type of a `Journey`. The second
call must start where the first ended, even when two rows have the same
visible output. Each program follows its own states. The old and new
caches can differ internally.

A `StateTransfer` ties both journeys to the setting for each call
derived from the saved migration histories. It checks the preview form
and both cache events. The [encoder](../state-data.lang) handles the
concrete fixture strings. The [reference runs](../state-reference.lang)
execute the programs with a real cache passed between calls. They
derive the destination settings directly from the flag semantics and
check both rendered strings and both events.

| Method | Constant transfers | Switch transfers | Correct holds | Missed transfers | Wrong releases |
| --- | ---: | ---: | ---: | ---: | ---: |
| Constant settings only | 4 | 0 | 1 | 3 | 0 |
| Ordinary composition | 4 | 3 | 1 | 0 | 0 |
| Typed composition | 4 | 3 | 1 | 0 | 0 |

For the separate evidence controls we used the valid off, on switch
on both workers. Hiding the first result's state on either side or
removing the required second row forced all six holds. The alternative
row was still present. Removing an unused row preserved both transfers.
Ordinary and typed composition agreed on all eight controls as well.

## What this says about paths

The extra coverage came from the observations. The proof gives a
reviewer a way to check exactly which rows and migration justify the
answer. It did not beat ordinary composition on any decision here.

This is one known synthetic issue, one input and a deliberately
constructed control. The earlier worker's behavior was already known.
The one-call and two-call tests share the program implementations.
The proof cannot certify that the observations describe real software,
that the final caches agree or that a third call will behave alike.
This comparison used no new model calls, searches or rankings.

[Replay offline](REPLAY.md) · [Project assessment and next test](../ROADMAP.md#current-experiment)
