# M3. Cross-domain generalization

**The frozen M2 pipeline made correct transfers and explicit negative decisions in both new domains. Coverage fell sharply on scheduling.** The primary rule required a paired reading and an isolated reading to agree. It confirmed 15 of 24 ownership pairs and 8 of 24 scheduling pairs. Every confirmed reading and decision matched the reference. The other 25 pairs received no decision.

| Agreement | Exact decisions | Withheld | Checked alignments | Role conflicts | Field refusals | Correct transfers | False transfers |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Ownership | 15/24 | 9 | 14 | 1 | 10 | 18/22 | 0 |
| Scheduling | 8/24 | 16 | 5 | 3 | 3 | 7/22 | 0 |

[Replay offline](REPLAY.md) · [All counts](summary.json) · [Frozen plan](PROTOCOL.md) · [Data](#data) · [Roadmap](../ROADMAP.md#current-experiment)

## What did agreement cost?

Reading each sentence alone gave **40 exact decisions and 36 correct transfers**. Agreement gave 23 and 25 respectively. Neither method made a false transfer in this study. Requiring agreement withheld 17 additional correct decisions and lost 11 transfers. The [M2 delivery error](../synthesis/results/false-grant-D25.json) shows why the result on this small sample cannot establish that the isolated reader is safe.

| Exact under agreement | Paraphrase | Role reversal | Status change | Evidence change | Both paraphrase and evidence change |
| --- | ---: | ---: | ---: | ---: | ---: |
| Ownership | 6/6 | 1/6 | 2/6 | 6/6 | 6/6 |
| Scheduling | 2/6 | 3/6 | 0/6 | 3/6 | 2/6 |

Each source contributes one case to each of the first four columns. The last column counts groups in which both versions of the same sentence pair received the right answer as only the supplied evidence changed. A refusal needs a reason. Withholding a case does not earn credit for a negative decision.

## What changed

We [committed both sets of inputs and labels](https://github.com/MavenRain/cubical-inference-pilot/commit/28ad06332de6dfefff5476bb2aaaf591c4466814) before either domain ran. The supplied control matched all 48 cases before model capture. We sent the same frozen Qwen model 48 paired and 48 isolated requests in four batches. No generation was retried or corrected.

- [Ownership](../frames/ownership.json) adds seller and buyer roles, sale states, item and transaction keys and two fields. It covers ownership changes through sales.
- [Scheduling](../frames/scheduling.json) adds organizer, instructor and student roles, lesson states, calendar and booking identifiers, a time window and two fields.
- Each domain adds questions and reference labels. A small [replay entry](../domains-study.lang) registers the batch names and groups the existing verifier's totals. No change to the M2 prompts, model settings, validation, agreement, frame interpreter, scoring or proof construction was needed.

### How to read the tables

The **supplied** control uses the reference readings. **Paired** keeps the model's proposed roles, status, mention order and index map. Two variants compute the map by name or compute both order and map from the text. **Isolated** asks for roles and status one sentence at a time. **Agreement** requires both the isolated reading and the paired reading with computed order and map to validate and match. Both readings use the same model.

**Exact** requires the readings of both endpoints, the correspondence and the decision to match the reference. **Right decisions** counts correct outcomes even if the input was wrong. **Withheld** includes invalid proposals, explicit model abstentions or missing agreement. **Checked** counts aligned pairs accepted by both checkers. **Wrong input** is the subset with a mistaken reading. The last three columns count individual field transfers. All methods had zero checker failures. The [summary](summary.json) records model abstentions, invalid proposals, alignment conflicts and field refusals separately.

## Ownership

| Method | Exact | Right decisions | Withheld | Checked | Wrong input | Right transfers | False | Missing |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Supplied | 24 | 24 | 0 | 18 | 0 | 22 | 0 | 0 |
| Paired | 5 | 7 | 14 | 9 | 5 | 8 | 6 | 14 |
| Compute map | 15 | 18 | 3 | 20 | 6 | 21 | 6 | 1 |
| Compute order and map | 15 | 19 | 1 | 22 | 8 | 22 | 8 | 0 |
| Isolated | 24 | 24 | 0 | 18 | 0 | 22 | 0 | 0 |
| Agreement | 15 | 15 | 9 | 14 | 0 | 18 | 0 | 4 |

Agreement confirmed all six paraphrases and all six evidence changes. It recognized one of six reversals (O12) as a role conflict and confirmed two of six status changes (O23 and O43). The remaining nine cases were withheld. The 14 checked alignments included ten field refusals.

### What moved in the violin sale

> Anika sold a violin to Bram.
>
> Bram bought the violin from Anika.

Qwen assigned the roles correctly in [O11](../synthesis/replies/ownership-a.json) but returned the identity map `[0,1]` for the reversed order. Matching the names gives `[1,0]`. The isolated reading agrees on the roles and state. O14 repeats exactly these two sentences. Only the supplied sale ID changes, from `X-71` to `X-97` on the target.

| Checked case | Inventory tag | Bill of sale |
| --- | --- | --- |
| [O11, same item and sale](ownership-O11.json) | Transfer T-361 | Transfer B-44 |
| [O14, same item and different sale](ownership-O14.json) | Transfer T-361 | Refuse because the sale ID differs |

The same permutation supports two different field decisions. The inventory tag belongs to the item. The bill of sale belongs to a particular transaction.

### When a proof accepts the wrong sale

> Diego bought a blue bicycle from Celia.
>
> Diego sold the blue bicycle to Celia.

In [O22](../synthesis/replies/ownership-a.json), the paired reading kept Diego as buyer and Celia as seller. The names really do occur in the same order. The [proof](false-transfer-O22.json) checked the identity map and carried both T-809 and B-17. The [reference](../synthesis/labels/ownership-a.json) requires a role conflict. The isolated reader caught the reversal and agreement withheld the pair. Computing a better map cannot fix a role assignment like this one.

All eight false field transfers with computed order and map came from four reversals. The paired input was wrong about the target in [O22](../synthesis/replies/ownership-a.json) and [O52](../synthesis/replies/ownership-b.json), and about the source in O32 and O62. Each mistake made both endpoints appear to have the same roles. The original paired and map-only methods also granted both fields in O22, O52 and O62.

A different error gave the right field decisions in O13, O33, O53 and O63 with computed order and map. The paired reader assigned the target's offer or cancellation to the completed source sale too. The interpreter still refused the bill of sale. In O42 the paired reader wrote `H` for Hana as seller. Validation rejected that name.

## Scheduling

| Method | Exact | Right decisions | Withheld | Checked | Wrong input | Right transfers | False | Missing |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Supplied | 24 | 24 | 0 | 18 | 0 | 22 | 0 | 0 |
| Paired | 1 | 1 | 23 | 1 | 0 | 1 | 0 | 21 |
| Compute map | 9 | 13 | 11 | 11 | 4 | 14 | 0 | 8 |
| Compute order and map | 10 | 15 | 8 | 13 | 6 | 15 | 2 | 7 |
| Isolated | 16 | 16 | 8 | 11 | 0 | 14 | 0 | 8 |
| Agreement | 8 | 8 | 16 | 5 | 0 | 7 | 0 | 15 |

Agreement confirmed seven cases in [batch A](../synthesis/results/scheduling-a-isolated.json) and only S44 in [batch B](../synthesis/results/scheduling-b-isolated.json). It confirmed three role conflicts and three field refusals on evidence changes. It withheld every status change. The primary method therefore demonstrated no successful status-based refusal on this domain.

### When changing the time matters

In [S11](scheduling-S11.json), “Mara scheduled a lesson for Nico with Oren as instructor” becomes “Oren was scheduled by Mara to teach Nico.” The names move from organizer, student, instructor to instructor, organizer, student. The forward map is `[1,2,0]`, with inverse `[2,0,1]`. The agenda and room reservation both transfer.

[S34](scheduling-S34.json) uses the same sentences and keys as S31. The source interval is 40 to 55. The target interval is 45 to 60. They overlap, but the booking requires identical intervals. The interpreter carries agenda A-93 and refuses the room reservation with `interval-overlap`.

The isolated reader correctly recognized the proposal or cancellation in [S13, S23 and S33](../synthesis/sentences/scheduling-a.json) but supplied `?` for the organizer. The reference treats the person proposing or cancelling the lesson as its organizer. A cancellation alone need not establish that role in real use. There were also explicit cues the paired reader missed. It gave `?` for the source organizer in [S21, S23 and S24](../synthesis/replies/scheduling-a.json) despite “scheduled by Priya”. The isolated reader identified Priya in that same source.

In [batch B](../synthesis/sentences/scheduling-b.json) the isolated reader left the organizer unknown on S43. It left the student unknown in “For Dev, instructor Cora will give the lesson that Blake has booked.” That single reply affected S61 and S64. It also left a role unknown in S62 and S63.

### How the readings failed

- **S41 and S44.** The same text with a different booking ID produced different [paired replies](../synthesis/replies/scheduling-b.json). In S41 the target mention list contained `W` instead of Wren. The circuit could not validate it. In S44 the list was correct and the booking change blocked the reservation. Only S44 received a confirmed decision in this pair of cases. The paired prompt includes evidence, so identical text need not produce identical replies.
- **S13, S33, S43, S53 and S63.** After computing order and map, the paired method still used `proposed` for a scheduled source lesson. The target status was right, and the reservation was refused for the right reason. These are the five correct decisions with wrong readings in that method.
- **S62.** The [target](../synthesis/questions/scheduling-b.json) makes Dev the organizer and Blake the student. The paired answer kept Blake as organizer and Dev as student. Deriving order and map from the text led to a [checked but incorrect transfer](false-transfer-S62.json) of agenda A-12 and reservation R-453. Agreement withheld it.

Across both domains, the original paired reader proposed a wrong map on 37 of 48 pairs. Computing the order and map raised exact results from 6 to 25, but false transfers rose from 6 to 10. The [scoring procedure](../synthesis/PROTOCOL.md#interpretation) counts errors in overlapping categories. For instance, an unknown role can leave a mention list and map incomplete. It also counts the same problem more than once when a sentence recurs in several cases.

## Data

The [experiment plan](PROTOCOL.md#cases) links each question file and its separately stored labels. Each recording includes exact prompts, model settings and unedited response strings. The three score files for each batch contain the six methods, with case-level diagnostics.

| Batch | Paired replies | Isolated replies | Supplied and paired | Both computed maps | Isolated and agreement |
| --- | --- | --- | --- | --- | --- |
| Ownership A | [Pairs](../synthesis/replies/ownership-a.json) | [Sentences](../synthesis/sentences/ownership-a.json) | [Scores](../synthesis/results/ownership-a.json) | [Scores](../synthesis/results/ownership-a-grounding.json) | [Scores](../synthesis/results/ownership-a-isolated.json) |
| Ownership B | [Pairs](../synthesis/replies/ownership-b.json) | [Sentences](../synthesis/sentences/ownership-b.json) | [Scores](../synthesis/results/ownership-b.json) | [Scores](../synthesis/results/ownership-b-grounding.json) | [Scores](../synthesis/results/ownership-b-isolated.json) |
| Scheduling A | [Pairs](../synthesis/replies/scheduling-a.json) | [Sentences](../synthesis/sentences/scheduling-a.json) | [Scores](../synthesis/results/scheduling-a.json) | [Scores](../synthesis/results/scheduling-a-grounding.json) | [Scores](../synthesis/results/scheduling-a-isolated.json) |
| Scheduling B | [Pairs](../synthesis/replies/scheduling-b.json) | [Sentences](../synthesis/sentences/scheduling-b.json) | [Scores](../synthesis/results/scheduling-b.json) | [Scores](../synthesis/results/scheduling-b-grounding.json) | [Scores](../synthesis/results/scheduling-b-isolated.json) |

### Limits

These are 12 synthetic source sentences with four contrasts each. Wording repeats to isolate changes in supplied evidence. The author specified the labels in advance. No separate human panel adjudicated them. The sentences have distinct one-token names and known frames. The caller provides identity keys, time intervals and source fields. A broader evaluation would need to test how to select the right frame and establish that evidence.

Errand checks the policy and dependent transport. Rzk checks the Dedekind line of presentations and the granted field cells. It does not independently decide the field policy. Neither checker can certify a model's interpretation of the English text. See [what the witnesses mean](../synthesis/README.md#what-the-witnesses-mean).
