# Offline replay for the GitHub issue study

Use a clean checkout. Install [the pinned Errand compiler](../README.md#try-it-offline) and [Rzk 0.11.5](https://github.com/rzk-lang/rzk/releases/tag/v0.11.5) on PATH. Run from the repository root. All commands in the offline sections work without a model server.

## One command

```text
langc run ticket-verify.lang verify
```

Expect `{"classicPlans":2,"corruptionsRejected":2,"proofRuns":4,"reproduced":14}`. [The driver](../ticket-verify.lang) compares regenerated outputs byte for byte, compares both plans under the classic checker with the saved default-checker output, runs the general laws and ticket laws under both Rzk checkers, and requires a type error at the intentionally corrupted destination from each. It never invokes the capture or resume entry. A successful replay means the archived experiment reproduces, even if the model made a mistake.

## Read the experiment in order

1. [The protocol and key](https://github.com/MavenRain/cubical-inference-pilot/tree/554b8af4650668f2cffe69c56c763123a485dcc5/tickets) predate measurement. [The saved views](https://github.com/MavenRain/cubical-inference-pilot/tree/552baf595a71728bf522d2d6c7830a4b84d28216/tickets) predate the new field. [The consumer, control results and requests](https://github.com/MavenRain/cubical-inference-pilot/tree/3a0ddfba8b4e81f5e74fabed08f4c4955accde62/tickets) predate fresh collection.
2. Rebuild requests with `langc run ticket-reader.lang requests`. Compare stdout with [requests.json](requests.json). The reader uses one report at a time. It cannot see the cases or key.
3. [The frozen model encodings](https://github.com/MavenRain/cubical-inference-pilot/tree/cf5fa25d6a4a7dcada2c25ab63ff92227e9d5146/tickets) predate evaluation of the fresh routes. Rebuild readings with `langc run ticket-reader.lang readings` from [the ordered reply archive](replies.jsonl). Compare with [fresh.json](fresh.json). A missing or reordered record fails. An invalid model reading becomes unknown.
4. The encoder reads only bindings and metadata. Compare `langc run ticket-files.lang saveSupplied` and `langc run ticket-files.lang saveFresh` with [supplied.rzk](supplied.rzk) and [fresh.rzk](fresh.rzk). The plans come from `langc run ticket-route.lang controlPlan` and `langc run ticket-route.lang freshPlan`. Compare them with [supplied-plan.rzk](supplied-plan.rzk) and [fresh-plan.rzk](fresh-plan.rzk).

## Inspect the computation

Run either plan directly. Only the declaration files and the new consumer appear on these command lines.

```text
rzk typecheck tickets/view.rzk tickets/supplied.rzk tickets/lift.rzk tickets/transfer.rzk tickets/supplied-plan.rzk
rzk typecheck tickets/view.rzk tickets/fresh.rzk tickets/lift.rzk tickets/transfer.rzk tickets/fresh-plan.rzk
```

Rzk prints full normal forms alongside the checking progress. Each result is a typed triple in destination column order. Add `--checker classic` immediately after `typecheck` to change checkers. The [plan](supplied-plan.rzk) contains requests for values, with no target tuples. The [transfer laws](transfer-laws.rzk) check expected endpoints separately.

```text
rzk typecheck tickets/view.rzk tickets/view-laws.rzk tickets/lift.rzk tickets/lift-laws.rzk tickets/extent.rzk
rzk typecheck tickets/view.rzk tickets/supplied.rzk tickets/lift.rzk tickets/transfer.rzk tickets/transfer-laws.rzk
```

Both commands must pass. This next command must fail specifically at `corrupted-destination`, where the assertion says `a,c` instead of `a,b`. A missing checker, parser error or internal error is a failed control.

```text
rzk typecheck tickets/view.rzk tickets/supplied.rzk tickets/lift.rzk tickets/transfer.rzk tickets/corrupt.rzk.fail
```

## Inspect the two arms and score them

Each entry in [ticket-study.lang](../ticket-study.lang) writes to standard output. The first four commands produce one row per query. The remaining commands read the saved traces and grade them against the independent key. Run the one-command verifier to also check that the traces on disk are current.

```text
langc run ticket-study.lang suppliedPath
langc run ticket-study.lang suppliedStructured
langc run ticket-study.lang freshPath
langc run ticket-study.lang freshStructured
langc run ticket-study.lang scoreSuppliedPath
langc run ticket-study.lang scoreSuppliedStructured
langc run ticket-study.lang scoreFreshPath
langc run ticket-study.lang scoreFreshStructured
```

For the [results table](README.md#results), we timed the first four commands individually with `/usr/bin/time -p`. Read `real` in seconds. Check the raw rows and scores separately.

```text
cmp tickets/supplied-path.txt tickets/supplied-structured.txt
cmp tickets/supplied-path.json tickets/supplied-structured.json
cmp tickets/fresh-path.txt tickets/fresh-structured.txt
cmp tickets/fresh-path.json tickets/fresh-structured.json
```

The following commands check the Errand laws. The `Path` terms here are guest definitions. Check for `ok: true` and matching parsed and typed counts. The compiler includes these definitions in `counts.typed` and reports zero separate native laws.

```text
langc check --json ticket-baseline-laws.lang
langc check --json ticket-files-laws.lang
langc check --json ticket-observe-laws.lang
langc check --json ticket-reader-laws.lang
langc check --json ticket-resume-laws.lang
langc check --json ticket-route-laws.lang
langc check --json ticket-schema-laws.lang
langc check --json ticket-score-laws.lang
langc check --json ticket-study-laws.lang
langc check --json ticket-verify-laws.lang
```

## Collection record

The [synthetic issues](reports.json) came from a blinded writing agent. See [the protocol](PROTOCOL.md#independent-cases) for the assignment, edits and independence boundary. Ollama served `qwen3:4b-instruct-2507-q4_K_M` with digest `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0`. The [request archive](requests.json) records the exact prompt and settings per report, including temperature zero and seed 11. The [reply archive](replies.jsonl) stores the model's response string with its report ID. Transport envelopes, timing fields and service metadata are excluded.

| Capture | New replies | Wall time | End condition |
| --- | --- | ---: | --- |
| Initial | N01 | 40.82 s | Service state unknown before N02 |
| First resume | N02 through N14 | 118.56 s | Service state unknown before N15 |
| Second resume | N15 through N20 | 73.19 s | Complete |

Both stops occurred at the shared service check before the next generation. Completed replies were preserved. Each resume validated and re-emitted the ordered prefix and requested only outstanding IDs. No reply was sampled twice. The final file contains one copy of each. For auditing, the SHA-256 of its first line including LF is `8e5a2a5f973014bb3642f0b562da56dfdf24860908fd8367c5866a8208ff9bc6`. For its first 14 lines the digest is `0ee14d542c39fa3819bd00d47ad8b9fd5c6fe3861f7f4c470369cfc9b928d148`.

| Saved artifact | Supplied bytes | Fresh bytes |
| --- | ---: | ---: |
| Requests | 0 | 23,671 |
| Replies | 0 | 2,170 |
| Encoded Rzk reports | 1,087 | 1,982 |
| Rzk plan | 941 | 1,841 |
| Each trace | 1,285 | 2,373 |
| Each score | 2,397 | 4,274 |

## Optional independent replication

Live collection is unnecessary for replay. For a separate replication, use a private clean checkout. Retain the published archive separately. First run `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for any running `llama-server` processes. Defer if another model is loaded, a worker is stopping or service state is unclear. Use only the shared service. Confirm the digest above.

The [reader](../ticket-reader.lang) entry `langc run ticket-reader.lang capture live` checks the generated requests against the frozen copy, reserves `tickets/.reader-attempt`, then writes JSON lines to standard output. Preserve that output even on interruption. Only when the service check is known to have stopped **before** the next generation, copy only the complete JSON lines to `tickets/.reader-attempt/prefix.jsonl`. Keep the trailing service diagnostic with the original capture, outside the JSON file. Repeat the service checks before using `langc run ticket-resume.lang resume live`. The [resume entry](../ticket-resume.lang) reserves the first outstanding ID and emits a full transcript starting with the prefix. Keep its output separate from the input. Never retry an observed reply or treat uncertain completion as a clean stop. A new collection is a separate run and may differ from this one.
