# Replay the frozen embedding comparison

From the repository root in a clean checkout, put [the pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH` alongside `sqlite3`. The recorded run used SQLite 3.51.0 with JSON, math functions and ordered aggregates. The full comparison replays offline.

## Verify the full study

```text
shasum -a 256 -c contrast/inputs.sha256
langc run contrast-verify.lang replayAll
```

Check all 218 hashes and expect `{"verified":37}`. The [manifest](inputs.sha256) covers the implementation, protocols, writing, questions, keys, controls, reader exchanges, fixed weights, cosine query and raw vector response. The [verifier](../contrast-verify.lang) regenerates the following files and requires byte equality, including each proof source. Missing data, a failing command, diagnostic output or a changed result stops verification.

| Stage | Files | What is recomputed |
| --- | ---: | --- |
| Assignments and references | 2 | Ticket order, report pairs, labeled reference sentences |
| Questions and answers | 12 | Reports, roles, events, mention order and expected action |
| Validation and design | 2 | Writing and comparisons with earlier examples |
| Embedding evidence | 5 | Eligible reports, request, request and response hashes, cosines and decisions |
| Proof archives | 7 | Both conditions on six fresh panels and five historical controls |
| Scored panels | 7 | Readings, decisions and answers after proof checks |
| Comparison and coverage | 2 | Pair outcomes and every individual report |

The [first commit](https://github.com/MavenRain/cubical-inference-pilot/commit/6e5cf7a581f4bebfa1d3d54a814af5e259b91ead) fixes the design before writing. The [second commit](https://github.com/MavenRain/cubical-inference-pilot/commit/e9366d09b510398ede6bf2509c5cfa43c8baab5b) fixes the wording, questions, keys and evaluator before collection. Fresh generations can differ. Treat [the submitted wording](wording.json), Qwen exchanges and [raw embedding response](nomic.json) as observations.

## Trace one decision

Start with panel CA. These commands print their output and read their dependencies from the archived files.

```text
langc run contrast-author.lang assignments
langc run contrast-prompt.lang reference
langc run contrast-prepare.lang panel questions ca
langc run contrast-prepare.lang panel answers ca
langc run contrast-prepare.lang validate
langc run contrast-design.lang audit
langc run contrast-plan.lang prepare
langc run contrast-votes.lang prepare
langc run contrast-cosine.lang seal
langc run contrast-cosine.lang cosines
langc run contrast-votes.lang decide
langc run contrast-verify.lang evidenceOnly
```

Match [the pair and side](plan.json) to its [seven scores](votes.json). The first seven [inputs](request.json) are the reference sentences. Row zero in [the score table](cosines.json) corresponds to input seven, counting from zero. Scores are integer billionths. The [binding](binding.json) hashes the request and the raw response, including whitespace. It lets replay detect mismatched files. It does not attest to the service that produced a response.

`evidenceOnly` checks those five evidence files and should print `{"verified":5}`. It reads no answer keys. Each proof and grading command runs this check first.

```text
langc run contrast-study.lang certificates ca
langc run contrast-study.lang score ca
langc run contrast-compare.lang summarize
langc run contrast-coverage.lang measure
```

Use `cb` through `cf` for the other fresh panels or `regression` for the controls. [Certificates](ca-proofs.json) include the earlier dispatch corrections and both lists of actions. Scoring regenerates both sets of proofs and checks them before reading the answers. The [comparison](summary.json) checks decision agreement and the IDs of issued actions against both lists. Full replay also verifies the contents of the proof sources. [Coverage](coverage.json) records skipped reports, queries, changes and status errors even for pairs that were refused.

## Check the laws

```text
langc check --json contrast-author.lang
langc check --json contrast-bank.lang
langc check --json contrast-choice-laws.lang
langc check --json contrast-choice.lang
langc check --json contrast-compare.lang
langc check --json contrast-cosine.lang
langc check --json contrast-coverage.lang
langc check --json contrast-design.lang
langc check --json contrast-plan.lang
langc check --json contrast-prepare.lang
langc check --json contrast-prompt.lang
langc check --json contrast-study.lang
langc check --json contrast-text-laws.lang
langc check --json contrast-text.lang
langc check --json contrast-update-laws.lang
langc check --json contrast-update.lang
langc check --json contrast-verify.lang
langc check --json contrast-votes.lang
langc run neural-check-laws.lang selfTest
```

The pinned compiler includes the guest definitions with outer `Path` types in `counts.typed`. The final command checks that both proof checkers accept a correct transfer and reject changes to its movement or disclosure field. The [fixed circuit](../neural/REPLAY.md#exhaust-the-finite-domain) is unchanged.

## Collect a separate run

Use a separate checkout and the [frozen procedure](PROTOCOL.md#collection-order). Before each live batch, run `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for all `llama-server` workers. Defer if another model is loaded, a worker is stopping or ownership is unclear. Use the shared Ollama service and the model digests in the protocol.

```text
langc run mention-session.lang capture copy contrast/ca-questions.json
```

Save the complete output as `contrast/ca-copy-pool.json` in that checkout. Continue in order through CF, then collect `clauses/regression-questions.json` into `contrast/regression-copy-pool.json`. Keep all skips and use the same exchanges for both conditions.

Regenerate [the plan](plan.json) and [the request](request.json) in sequence, saving each command's output before running the next. If the plan has at least one query, wait for Qwen to release the worker, check the service again and send one batch.

```text
curl -q -fsS --noproxy 127.0.0.1 --max-time 180 --header 'Content-Type: application/json' --data-binary @contrast/request.json http://127.0.0.1:11434/api/embed
```

Save the response bytes unchanged as `contrast/nomic.json`. For an empty plan, skip this call and save JSON `null`. Regenerate the binding, cosine table and votes in that order. Check the evidence, save all panels' proofs before grading, then save each score and both summaries. Use a new manifest for new observations. The published hashes describe the original run only.
