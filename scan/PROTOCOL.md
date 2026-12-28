# M5 protocol for at most two inspections

Use the same [16 requests](../reuse/requests.json) and three-ticket
pools as the [CI experiment](../ci/README.md). Earlier outcomes,
including the two selection misses, are known. This measures the
cost of two fixed search policies on an existing synthetic bank.
The bank is fixed, so the comparison cannot estimate accuracy on new issues.

## Freeze before inspection

1. Use the [saved similarities](../reuse/cosines.json) in descending
   order. Break ties by position in the original pool.
2. In the other order put tickets with an assertion in the
   [frozen Qwen table](../notes/checked.json) first. Within each group
   use the same similarity and pool position rules. Use only the
   presence of an assertion. Its proposed flag and expectation do
   not decide a release.
3. Save both permutations before reading any attachment in this
   experiment. Require their first choices to match the
   [original nominations](../notes/predictions.json), including
   ordinary and checked nominations for the model order.
   Do not change the rankings after a hold.

## Inspection

Count one read for one attachment opened for one request under one
order. Charge repeated reads across orders and requests separately.
There is no shared cache. Use the [frozen reader](../ci/PROTOCOL.md)
for the named source and just the requested profile. Preserve every
history and run within it. Missing or corrupt input files abort replay.
A readable but unsupported profile yields a hold.

Freeze the observations and checked answers at the one-read limit.
Require an exact match to the [previous trace-only result](../ci/trace.json)
before extending the run. Reuse that prefix without charging it twice
in the two-read total. Only a checked hold can authorize reading the
second file. Return the first supported assertion with its source.
After two holds, withhold. Never open the third file. Log each actual
inspection, the stop reason and the selected answer. A held output
names the last source inspected for auditing. No evidence may be
combined across sources or requests.

## Decision

Freeze both limits, proofs and inspection logs before consulting the
[manual key](../reuse/expected.json). Compare correct reuses, correct
holds, misses, false releases and attachment reads per order and limit.
Check which request IDs were recovered and retained. Require zero
false releases, preservation of every earlier correct reuse and no
use of unseen evidence. A failed requirement rules out adoption.

At two reads prefer more correct reuses with no extra reads, or the
same number with fewer reads. Report a tradeoff if gaining reuses
costs more reads. Favor cosine on an exact tie. Count only attachment
opens, excluding the prior cost of producing vectors and proposals,
verification and scoring. No model calls, prompt changes, tuning or
additional comparisons. Stop after this test.
