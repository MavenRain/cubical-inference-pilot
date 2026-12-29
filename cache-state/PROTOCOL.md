# Can single calls justify a flag switch?

Use the same two-line fixture and the saved [remote evidence for
j1/b](../fresh/attachments/j1-b.json). Keep the old bypass program and
the current memoization worker. Add one control. Its off branch rebuilds
and discards the result. Its on branch is identical to the current
worker's on branch. No additional model calls, rankings or searches.

## Freeze order

1. Check that the workers agree on rendered text and cache events on
   both calls of each cold, constant-setting test. This qualification
   runs only repeated settings. Keep its output out of the evidence.
2. For the old program and both workers record one call at each setting
   from each of two initial states. Start empty or with the exact input
   and expected markup already cached. Record the markup, event and
   resulting cache. Reset before each of the twelve calls. Freeze the
   records before implementing the decisions.
3. Use only these records, the frozen migration and four flag pairs as
   inputs. Compare the old constant-setting restriction, ordinary
   table composition and a typed composition. Predict the target flags
   and both cache assertions, or hold. Freeze all decisions before
   executing the four sequences against each worker. Previous two-call
   answers and traces are excluded.
4. Run both sides of every mapped sequence independently, starting
   empty with no reset between calls. A held case gets a reference run
   for scoring only. Compare both events and both rendered strings
   against the source. Check released flags and assertions exactly.

## Decision rule

Retain all four constant-setting transfers. A switch needs a complete
chain on each side. Call two must consume the state produced by call one
**on its own side**. Compare observable outputs across the migration.
The intermediate states may differ across workers. Final cache equality
and a third call are outside the assertion.

Old on then off must separate the workers. Require zero incorrect
releases. Count justified switches recovered over the old restriction.
Compare the typed decisions with ordinary composition and report a tie.

## Evidence controls

For old off then on, hide only the first call's resulting state, once
on the old side and once on the destination. Also remove the required
second-call row while retaining the row for the other state. Each
intervention must withhold. Removing an unused row must preserve the
answer. Run these controls on both workers and keep them out of the
eight main cases. Stop and reassess paths for GitHub triage afterward.
