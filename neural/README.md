# M5. A fixed neural circuit for delivery paths

**The network reproduced the bounded operation exactly.** It agreed with the symbolic circuit on all 110,592 finite inputs and on all 36 pairs read by frozen Qwen. On those sentences both methods made 13 of 18 required transfers, missed five and refused all 18 negatives. Both proof checkers accepted all 13 transfers. No weights were trained or changed in Qwen.

Use the network as a checked alternative for this three-slot action. Keep the symbolic implementation as a reference. The study establishes agreement for the stated encoding. It gives no evidence of better reading accuracy, lower latency or an ability to infer paths inside Qwen.

[Protocol](PROTOCOL.md) · [Weights](weights.json) · [Finite comparison](sweep.json) · [Text results](summary.json) · [Offline replay](REPLAY.md)

## What the network computes

Consider [B06](b-questions.json).

> Esme accepted a parcel sent by Cleo and brought by Dion.
>
> Cleo shipped the parcel via Dion to Esme.

Qwen read each sentence separately. The [adapter](../neural-reading.lang) grounded the three names in each sentence and supplied just the roles in mention order. The [network](../neural-net.lang) also received one disclosure setting per source position.

| Source mention | Role | Source setting | Target position |
|---|---|---|---:|
| Esme | Recipient | Hide name | 2 |
| Cleo | Sender | Initials | 0 |
| Dion | Courier | Full name | 1 |

The source-to-target map is `201`. Read the settings in target order and the answer is `INH`, for Cleo, Dion and Esme. This distinction matters for a three-cycle. The map tells us where to send each item. Reading the new row tells us which item arrived at each position.

The fixed network has 27 binary inputs and 79 ReLU units across four layers. Its 19 output channels encode validity, the map and the transported field. It runs outside the frozen language model. The [independent symbolic circuit](../neural-reference.lang) sees the same inputs. A separate rule checks completed status and agreement on the actual people before issuing any transfer.

The [proof builder](../neural-proof.lang) puts the predicted map and field into two witnesses. Errand checks transport along a univalent path of position types. Rzk checks a dependent line of presentations over its Dedekind interval. The network computes the finite action. Construction and checking of the dependent paths stay external. See [the two claims](../GUIDE.md#the-two-claims).

## Exact comparison

The [sweep](sweep.json) covered all 64 source assignments, 64 targets and 27 payloads. Of the 4,096 assignment pairs, 36 give permutations. Every other pair has a missing or repeated role.

| Compared with the symbolic arm | Network | Unchanged order |
|---|---:|---:|
| Correct map | 972 / 972 | 162 / 972 |
| Correct field | 972 / 972 | 360 / 972 |
| Both correct | 972 / 972 | 162 / 972 |
| Correct refusals | 109,620 / 109,620 | 109,620 / 109,620 |

Repeated settings sometimes hide an incorrect permutation. The unchanged-order control got the field right on 198 trials where its map was wrong. The network had no counterexample.

The [frozen order proof](../neural-agreement-laws.lang) compares all 36 valid pairs on a field with distinct values. Additional checks after capture compare all raw routing outputs in [two](../neural-routing-first-laws.lang) [files](../neural-routing-last-laws.lang), prove [coverage of the input groups](../neural-routing-laws.lang), and test [all 27 fields at each of the seven routing states](../neural-field-laws.lang). These checks use the frozen functions unchanged.

## Frozen Qwen study

The [freeze commit](https://github.com/MavenRain/cubical-inference-pilot/commit/107f291c8aa857f1254d4087262c7691c575558e) precedes the three captures. The shared Ollama installation reported `qwen3:4b-instruct-2507-q4_K_M`, model ID `0edcdef34593`. Each panel has 12 synthetic pairs, 24 separate prompts and its own answer key. Labels were written for this study and checked against mention positions before inference. They were withheld from the network and from proof generation. This is a small, author-labeled experiment.

| Panel | Correct sentence readings | Correct transfers | Correct refusals | Records |
|---|---:|---:|---:|---|
| [A](a-questions.json) | 19 / 24 | 4 / 6 | 6 / 6 | [Key](a-answers.json) · [Replies](a-pool.json) · [Scores](a-results.json) · [Proofs](a-proofs.json) |
| [B](b-questions.json) | 21 / 24 | 5 / 6 | 6 / 6 | [Key](b-answers.json) · [Replies](b-pool.json) · [Scores](b-results.json) · [Proofs](b-proofs.json) |
| [C](c-questions.json) | 18 / 24 | 4 / 6 | 6 / 6 | [Key](c-answers.json) · [Replies](c-pool.json) · [Scores](c-results.json) · [Proofs](c-proofs.json) |
| [Combined](summary.json) | **58 / 72** | **13 / 18** | **18 / 18** | [Checksums](inputs.sha256) |

**Before the policy check**, the network agreed on all 26 maps, all 26 payloads and the ten raw refusals. The unchanged-order arm matched two of those 26 movements. A valid map alone does not establish that a transfer is appropriate.

**After the policy check**, both the network and symbolic arm got 31 of 36 decisions right. The unchanged-order control made two correct transfers, 11 wrong transfers on positives, five misses and 18 correct refusals. None of the three arms transferred on a labeled negative. This sample is too small to infer a zero error rate.

Qwen made 12 role errors and four status errors, with two sentences in both groups. Ten readings failed name grounding. At least one reading was wrong in 12 pairs. Seven of those pairs were negatives, where a refusal still matched the label.

| Missed transfer | What happened |
|---|---|
| [A09 and A11](a-pool.json) | Qwen assigned Zane twice in A09. In A11 it returned “Frid” for Frida and put Frida in the courier slot. |
| [B03](b-pool.json) | Sal filled both sender and courier in the target reading. |
| [C01 and C03](c-pool.json) | The target readings exchanged sender and courier. C03 also changed completed to planned. |

All three positives requiring `120/NHI` were missed. Their readings failed in different ways. The [finite comparison](sweep.json) and the checked [control example](control-proofs.json) cover that rotation independently.

## Why keep independent labels

The [fixed-reply control](control-pool.json) always claims a completed delivery from Una through Otto to Flo. Both checkers [accepted all three transfers](control-proofs.json). The [answer key](control-answers.json) and [scores](control-results.json) identify two false transfers, one on a plan and one after a sender-recipient swap. These fabricated replies are excluded from Qwen's results. Separately, [both checkers rejected a wrong map and a wrong payload](proof-controls.json).

**Next test.** Compare name copying with assigning one role per automatically located mention. Give both readers the same candidate list and allow unknown roles. The test should recover more correct transfers on fresh cases without increasing false transfers. [See the roadmap](../ROADMAP.md#current-experiment).
