# M5 follow-up protocol

## Decision

Does asking frozen Qwen for a role at each numbered mention recover more correct delivery transfers than asking it to copy a name for each role?

Prefer the numbered reader only if it recovers strictly more exact transfers and issues no more false transfers than copying, with zero circuit disagreements and both proofs for every issued transfer in both arms. Keep copying on a tie. A failed check or an incomplete panel blocks a decision. This is a descriptive rule for this pilot. No significance or generalization claim follows from it.

Commit the code, prompts, questions, labels, [design audit](design.json) and scoring rule before the first live call. No training, new weights, role repair, threshold selection or rerolling unfavorable replies. Keep offline fixtures separate from observations. Compare only the two readers here. The earlier [M5 experiment](../neural/PROTOCOL.md) used different sentences and gave its reader no candidate list.

## Paired data

Four new synthetic panels D through G contain 48 pairs and 96 distinct sentences. Each panel contains six completed transfers, one for each possible change of mention order. The six negatives swap each pair of participant roles once, replace one participant once, plan a delivery once and cancel one once. Each role order occurs four times in each of the four groups defined by source or target and positive or negative.

Each question contains two bare sentences and a case ID. Hand-written keys record sender, courier, recipient, status and a literal expected movement or `refuse`. The [key checker](../neural-label.lang) independently locates those names and compares the movement with a direct name match. The [design audit](../mention-design.lang) checks classes, uniqueness and order balance. This verifies internal consistency. The sentences and keys have the same author and lack independent human adjudication.

## One shared extractor

[Extraction](../mention-spans.lang) sees one trimmed sentence. Use the existing token boundaries, remove a final straight or curly possessive ending and retain valid names beginning with an ASCII capital. Ignore a fixed list of function words only at sentence start. Keep the entire candidate list in order. Admit exactly three distinct, uniquely grounded names, rejecting case aliases and duplicates. Do not use an answer, a name dictionary or the other sentence to choose a triple.

A skipped side gets no model call and contributes an empty reading. Attempt its partner independently. Capitalized places and lowercase names deliberately test the limits of this heuristic. A wrong triple that passes the extractor goes to both readers unchanged. Only after proof checks compare each extracted triple to the key in mention order and classify it as `exact`, `wrong` or `skipped`.

## One observation per reader and admitted sentence

Both readers get the same [user message](../mention-prompts.lang) with frame, role list, states, the numbered candidate list and one sentence. They never see an ID, side, partner sentence, answer, field or proof. Only the output direction in the instruction and the three string keys in the role schema change.

- `copy` maps each of sender, courier and recipient to an exact candidate name.
- `numbered` maps each of the one-based keys `1`, `2`, `3` to a role.

Both use unconstrained string values for assignments and the same status choices, including `?`. Both allow unknown assignments. [Decoding](../mention-reader.lang) requires a complete bijection grounded on those exact candidates. No filling gaps, spelling correction or reassignment. A malformed or unknown assignment yields no usable roles. Only a completed status on both sides permits transfer. A bad status can veto an otherwise usable assignment.

Use the shared local `qwen3:4b-instruct-2507-q4_K_M` model, seed 11, temperature 0, context 4096, at most 384 generated tokens, no streaming and a 60-second keep-alive. Process each panel in file order, source then target. Collect copy first on D and F and numbered first on E and G. Archive every returned reply with its prompt, settings and skipped sentences. Document any service interruption. Never substitute a fixture or retry because of a model answer.

## Fixed computation and measurement

The [session](../mention-session.lang) reuses the [M5 trial](../neural-trial.lang), the fixed network, the symbolic reference and the existing policy. Both readings must say completed and agree on the people in each semantic role. The three source fields are hide, initials and name (`HIN`). Movement codes use zero-based destination positions for each source mention, followed by the destination field in target order. For example, `120/NHI` moves the first source field to the second target position.

Require exact agreement of the circuit and reference, including refusals. [Both proof checkers](../neural-study.lang) run on every issued action before the score command opens its key. Errand checks a univalent `PathP` and Rzk checks the Dedekind presentation. Both are relative to the proposed reading. Neither proves it is faithful to the text.

- Keep all 48 pairs and all 96 sides per arm in the original [M5 counts](../neural-score.lang). An exact positive needs both the labeled movement and field. A refusal on a positive is a miss. Any action on a negative or any wrong action on a positive is a false transfer. Count negative approvals separately. Report proofs on erroneous readings even when the action happens to match.
- Report attempted readings separately. Subtract skipped sides from sides, ungrounded, role, status and joint side errors. Role errors include failures to ground. Grounded role errors exclude them. An admitted wrong triple stays in this denominator. Count a sentence once in side errors even when both role and status are wrong.
- [Match cases](../mention-comparison.lang) across readers with identical extraction records, IDs and expected actions. Recount decisions and check proof references. Report IDs recovered by both, by only one or by neither, and false transfers shared or unique to an arm. The [decision rule](../mention-contrast.lang) uses end-to-end actions on all pairs.
