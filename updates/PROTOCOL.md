# Can a later comment safely unlock a transfer?

This [M2 test](https://github.com/MavenRain/cubical-inference-pilot/blob/8ebe6491744c84ef0600ed564c2fa7a34f509676/ROADMAP.md#current-experiment)
uses the previous [frozen plans](../stated/plans.rzk) and [six
migrations](../stated/saved.rzk). The histories are E, no records,
and F, equally credible records calling Paste 3 both old and upgraded.
Do not read the original thread, send a model request or train anything.

## Before the update

Commit the [starting histories](frozen.rzk), rules and [answer key](key.json)
before applying either update. The inputs are

* **Roles**, the primary comparison, which retained six pairs in each
  history.
* **Pair**, the other saved reader, which declined in both histories.
  Its refusal includes no reason.
* **Control**, a supplied distinction between no labels and two
  incompatible labels for the same paste. We supply the disputed
  paste and any independent constraints. We supply no destinations.

Each method uses the same transition function. Only the starting
state differs. Never pass a method name, case ID, expected answer or
future assertion to that function.

## One sequence for every history

Record the initial state. Apply each event to the previous result.

1. **Label.** “Paste 3 is the upgraded run.”
2. **Correction.** “I checked the record calling Paste 3 the old run.
   That entry was wrong. Paste 3 is the upgraded run.”

These are typed inputs. An ordinary label narrows an open set. A
dispute stays closed until a correction retracts the old label for
that same paste. Apply the corrected role to the independent constraints.
On an open set, a correction confirms the upgrade without discarding
earlier restrictions. The second event therefore also tests repetition
in E. An invalid reading stays invalid.

We give the pair reader a conservative policy. A bare refusal has no
witness or dispute target. Keep it closed on a plain label and restart
from the six migrations on an explicit correction. Score a bare refusal
separately from recognizing the disputed paste.

## Decision rule

Record the state, eligible ordered pairs, placement and citation at
all three steps in each of six histories. A disputed history permits
zero pairs. The mask stored alongside the dispute protects independent
constraints for a later correction. It contributes no current votes.

Freeze the computed histories before choosing a new case-sensitive
assertion on the second old column. Keep the [agreement rule](../partial/agreement.rzk)
unchanged. Use both Rzk checkers. Verify the update separately from
transport and replay the latter without the update code or key.

The [frozen orders](../stated/orders.txt) show that 1 to 3 and 2 to 3
both exchange columns. The new label must place the assertion on the
left and cite Paste 3 in E. Both fields must stay held in F until
correction. Require exact pairs, the correct state including the
dispute target, and both field answers. Count a wrong positive as
both false and missed. Check the exact payload separately from its
position. Report the first mismatch in E then F, in event order.

Stop after this comparison. It measures the consequence of storing
the dispute. Recognizing disputes and corrections in prose is outside
this test.
