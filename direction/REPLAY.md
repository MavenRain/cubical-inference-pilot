# Replaying the shipment direction experiment

Use a clean checkout of the results commit. Run these commands from the repository root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Read the [frozen protocol](PROTOCOL.md) and [results](README.md) for the decision rule and measured comparison.

## Verify the archive

```text
shasum -a 256 -c direction/inputs.sha256
langc run direction-verify.lang replayAll
```

The manifest pins 125 files, including the study code, inputs, saved model exchanges, prior questions, J03 evidence and shared dependencies. The Git commit fixes the complete tree. Expect `{"verified":22}` after the proof checks finish. The [verifier](../direction-verify.lang) compares every regenerated file byte for byte with the archive and requires successful exits and empty diagnostic streams.

| Outputs | Count | What is checked |
| --- | ---: | --- |
| [Design](design.json) | 1 | Balance, name orders, keys and exact sentence non-overlap |
| [Panel J screen](j-screen.json) and [J03 regression](regression.json) | 2 | Previous mistaken approval vetoed, outside all fresh counts |
| Paired results and paired proof files | 12 | Joint and separate status on six panels |
| Screens with guarded proofs | 6 | Sentence cues, vetoes and final field actions |
| [Comparison](summary.json) | 1 | Recomputed outcomes, paired IDs and adoption decision |

All verification commands use archived files and local checkers. No model service is required.

## Inspect one panel

```text
langc run direction-design.lang audit
langc run status-study.lang certificates direction/n-questions.json direction/n-copy-pool.json direction/n-status-pool.json
langc run direction-screen.lang decide direction/n-questions.json direction/n-copy-pool.json direction/n-status-pool.json
langc run status-study.lang score direction/n-questions.json direction/n-copy-pool.json direction/n-status-pool.json direction/n-answers.json
langc run direction-compare.lang summarize
```

Start with [N's questions](n-questions.json). Look up a case ID in the [screen](n-screen.json) to see the names, separate statuses, cues and raw movement. Each side's `veto` is local to that sentence. A veto changes a decision only if the separate method would have issued an action. The screen command takes no key.

Match the ID against [the joint and separate readings](n-results.json) and [their proof records](n-proofs.json). A retained transfer must have identical Errand and Rzk sources in the separate and guarded records. The [comparison](../direction-compare.lang) rebuilds the decisions from the pools and verifies this correspondence. Use `replayAll` to regenerate and check the proof texts themselves.

## Check the original failure

```text
langc run direction-screen.lang decide status/j-questions.json status/j-copy-pool.json status/j-status-pool.json
langc run direction-compare.lang regression
```

Both commands use the [earlier J panel](../status/j-questions.json). Only the second command reads the old key. The expected J03 record has the joint refusal, the mistaken separate approval of `102/IHN`, two vetoes and the guarded refusal.

## Check the laws

```text
langc check --json direction-rule-laws.lang
langc check --json direction-metrics-laws.lang
langc check --json direction-design.lang
langc check --json direction-screen.lang
langc check --json direction-compare.lang
langc check --json direction-verify.lang
langc run neural-check-laws.lang selfTest
```

The entries include laws directly where the compiler's 64-source limit constrains imports. Guest definitions with outer `Path` types contribute to `counts.typed`. The final control checks that both proof checkers accept a valid transfer and reject a changed movement or field. The [original exhaustive sweep](../neural/REPLAY.md#exhaust-the-finite-domain) covers the unchanged finite circuit.

## Collect a separate run

Check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for every `llama-server` worker. Defer if another model is loaded, a worker is stopping or service ownership is unclear. Use the shared service and the [frozen capture order](PROTOCOL.md#capture-and-scoring).

```text
langc run mention-session.lang capture copy direction/n-questions.json
langc run status-capture.lang capture direction/n-questions.json
```

Each command emits one pool of prompts, replies, settings and skips. Store new observations separately. The guarded method needs no additional requests. Fresh outputs can vary even with a fixed seed and temperature zero.
