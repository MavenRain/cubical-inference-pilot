# M5 study protocol

## Decision

Can a fixed neural circuit alongside frozen Qwen implement a three-person change of coordinates and its action on a field? Require exact agreement with the existing symbolic circuit on the bounded grid and the fresh proposals, including refusals. A malformed activation, disagreement or failed proof blocks substitution. Record the failing input. Semantic errors still count even when the circuits agree.

Freeze this protocol, code, [weights](weights.json), three question sets and their hand-written keys in Git before asking Qwen about the new sentences. No training, model edits, threshold tuning, rerolls or selection of successful readings. Keep the original reference and the existing proof checkers. This is a test of a sidecar. Qwen's hidden states and weights are outside the experiment.

## Encoding and network

The [forward function](../neural-net.lang) takes exactly two triples of optional roles in mention order and one source disclosure triple. It has no text, names, status, labels, alignments, destination field or symbolic control as inputs. The external adapter may use those names and statuses for a separate policy decision.

- Each role row in the source `S` and target `T` has three channels, ordered sender (`a`), courier (`b`), recipient (`c`). A present role activates one channel. A missing role (`_`) activates none.
- Each disclosure row in `D` activates one of hide name (`H`), show initials (`I`) or show full name (`N`).
- The 27 inputs are binary. All axes have three values starting at zero. Index `i` is a source mention, `j` a target mention, `r` a role and `k` a disclosure channel.
- A kernel `[b,u,v]` acts as `max(0, b + u x + v y)`. Each group sum in the manifest gives every contributing input the corresponding shared weight. There are four kernel templates. All coefficients and biases belong to `{-1,0,1}`. The arithmetic is exact on this domain.

| Layer | Units | Affine inputs before ReLU |
|---|---:|---|
| 1 | 33 | 27 matches `S[i,r] + T[j,r] - 1` and six missing-role detectors `1 - sum_i S[i,r]` or `1 - sum_j T[j,r]` |
| 2 | 10 | Validity `1 - E` and nine edges `sum_r match[i,j,r] - E`, where `E` sums the six activated detectors |
| 3 | 27 | Copy gates `edge[i,j] + D[i,k] - 1` with a skip connection from the source field |
| 4 | 9 | Target field `sum_i copy[i,j,k]` |

The network has 79 ReLU units and 19 output channels, counting the ten layer 2 outputs retained alongside the nine field channels. Three rows carry at most three assignments. If all roles occur, each occurs once. Otherwise at least one detector fires, including for a duplicate. Each mention pair matches at most one role, so a single defect suppresses all edges and all field outputs.

The [decoder](../neural-decode.lang) accepts only validity 1, three distinct one-hot destination rows, and three one-hot disclosure rows. An entirely zero output means refusal. Any other output is a fault. A map such as `120` sends source positions 0, 1, 2 to target positions 1, 2, 0. Thus the payload `HIN` arrives as `NHI`. The decision code is `120/NHI`.

## Arms and bounded comparison

The [symbolic arm](../neural-reference.lang) recognizes each valid role order with `readControl`, computes `chartChange` and uses `route3` to move the field. The unchanged-order control has the same admission rule and returns the identity and the input field. Neither arm supplies answers to the network.

Run the [sweep](../neural-sweep.lang) over the Cartesian product of 64 source assignments, 64 targets and 27 source payloads. Cache only the two field-independent layers for each assignment pair. The 36 valid order pairs give 972 transfer trials. The other 4,060 pairs give 109,620 refusal trials. Count exact maps, payloads and joint matches over transfers, and correct refusals separately. The [aggregator](../neural-exhaustive.lang) checks each named batch against a combinatorial count before adding its measured values. On a disagreement the worker prints the first counterexample and fails.

## Fresh sentences

Use panels [A](a-questions.json), [B](b-questions.json) and [C](c-questions.json), each with 12 pairs of synthetic sentences and a separate [A](a-answers.json), [B](b-answers.json) or [C](c-answers.json) key. Each panel has six affirmative pairs covering the six changes of coordinates and six negatives. Three negatives swap two roles, one replaces a participant, one describes a plan and one a cancellation. All names are fictitious. Source field `HIN` is fixed so every change is observable. The study assumes the same item and event within a positive pair. It does not resolve real-world identities or occurrences.

Use the unchanged [single-sentence prompt](../synthesis-readings.lang) and [delivery declaration](../frames/delivery.json). The model is `qwen3:4b-instruct-2507-q4_K_M` on the shared Ollama service, with temperature 0, seed 11, context 4096 and prediction cap 384. Each prompt contains the frame, role names, event states and one sentence. Save every prompt and raw response with the settings. No pair identifier, other sentence, key, decision or field is in the prompt. A capture failure invalidates an unfinished batch. Preserve completed captures and disclose any retry.

The [adapter](../neural-reading.lang) requires three distinct names, each grounded exactly once in its sentence. It puts their proposed roles in token order. An unusable role assignment becomes three empty slots. Compare raw operations on those same readings before applying the shared rule. Permit a transfer only for two completed events with the same grounded name in each semantic role. Other readings cause a refusal. Run both proof checkers on every permitted neural transfer before opening the scoring key.

## Scoring

The keys name each sender, courier and recipient, the event state and the literal expected decision. [Preflight](../neural-label.lang) checks their IDs, locates names independently and cross-checks the hand-written movement by matching people directly. The keys never choose a reading or a circuit output.

- Report role errors, status errors and their union over all 72 sentence readings. Count a pair error when either reading fails. Role errors include missing grounding or a wrong mention assignment.
- For all 36 pairs, compare each raw operation to the symbolic one. Separate exact permutation, payload and joint matches on raw transfers from matches on raw refusals.
- After the shared rule, a correct transfer requires the exact labeled map and field. A false transfer is any issued decision on a negative or a wrong movement on a positive. Report unauthorized transfers on negatives separately. A refusal on a positive is a miss. Count correct refusals on negatives. A fault cannot earn refusal credit.
- Count checked transfers made with an erroneous reading even if the output happens to match. Errand checks a univalent `PathP` and its boundary. Rzk independently checks a Dedekind presentation and its endpoints. Both check consistency relative to proposed roles. Neither establishes what the sentences mean.

Keep the [fixed-reply control](control-questions.json) separate. Its fabricated responses always name Una, Otto and Flo as sender, courier and recipient and claim completion. Two of the three pairs intentionally induce false transfers. The [proof controls](../neural-check-laws.lang) require both checkers to accept the valid fixture and to reject separately altered maps and payloads. A missing checker fails that test.
