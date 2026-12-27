# Expected counts from the run facts

This is a hand calculation for the [protocol](PROTOCOL.md), made before
the new assertion. Look down the [CSV columns](../selection/thread.md).
Pastes 1 and 3 have the same order. Paste 2 has the opposite order.

Each of the three roles can be unknown or assigned to one of three
pastes. The six bijections give the following counts.

| Roles supplied | Inputs | Consistent inputs | Pairs per consistent input |
| --- | ---: | ---: | ---: |
| None | 1 | 1 | 6 |
| One | 3 × 3 = 9 | 9 | 2 |
| Two | 3 × 9 = 27 | 3 × 6 = 18 | 1 |
| Three | 27 | 6 | 1 |

Of 64 inputs, 30 are inconsistent. There are 24 with a unique pair.
Each of the six complete assignments appears once with all roles known
and three times with one role omitted. Four assignments exchange
columns, two preserve them. The unique cases therefore give 16 exchanges,
8 preservations and 24 citations. With all roles unknown, neither
answer follows.

## All two-pair cases

A pair lists the old paste followed by the upgraded paste. Only the
agreement policy can give advice on these inputs.

| ID | Possible pairs | Column action | Cite upgraded paste |
| --- | --- | --- | --- |
| 100 | 12, 13 | Hold | Hold |
| 200 | 21, 23 | Exchange | Hold |
| 300 | 31, 32 | Hold | Hold |
| 010 | 21, 31 | Hold | 1 |
| 020 | 12, 32 | Exchange | 2 |
| 030 | 13, 23 | Hold | 3 |
| 001 | 23, 32 | Exchange | Hold |
| 002 | 13, 31 | Preserve | Hold |
| 003 | 12, 21 | Exchange | Hold |

This adds four exchanges, one preservation and three citations. Across
all 64 cases, agreement should yield **29 placements and 27 citations**.
The policy requiring a single pair should miss five placements and three
citations. Neither should give false advice.

The totals are a cross-check. The executable reference must still check
every input, including the precise ordered pairs and upgraded ID.
