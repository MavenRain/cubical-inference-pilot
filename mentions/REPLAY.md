# Replay the paired readers

Use a clean checkout of the measured commit. Work from the repository root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. Replay uses the saved strings and never contacts a model. Read the [protocol](PROTOCOL.md) for scoring and [results](README.md) for interpretation.

## Verify the archive

```text
shasum -a 256 -c mentions/inputs.sha256
langc run mention-verify.lang replayAll
```

Expect `{"verified":18}`. Replay recomputes the [balance audit](design.json), eight score files and eight certificate files, then the [paired comparison](summary.json). Every saved result must match byte for byte. A wrong pool, missing checker, unexpected return code, different output or diagnostic on stderr stops replay. Input hashes pin the new source, protocol, questions, keys, prompts with raw replies and selected shared dependencies. The Git revision fixes the full codebase.

## Inspect one comparison

```text
langc run mention-design.lang audit
langc run mention-session.lang certificates copy mentions/d-questions.json mentions/d-copy-pool.json
langc run mention-session.lang score copy mentions/d-questions.json mentions/d-copy-pool.json mentions/d-answers.json
langc run mention-session.lang score numbered mentions/d-questions.json mentions/d-numbered-pool.json mentions/d-answers.json
langc run mention-comparison.lang summarize
```

The certificate command needs no key. Each score command recreates the common schedule from the sentences, checks the reader and settings, validates the ordered prompts and skips, and proves every issued action before reading the key. The summary command consumes the eight result files on disk. Use the full replay to verify those files against the saved replies.

## Check the laws

```text
langc check --json mention-comparison-laws.lang
langc check --json mention-contrast-laws.lang
langc check --json mention-design-laws.lang
langc check --json mention-prompts-laws.lang
langc check --json mention-reader-laws.lang
langc check --json mention-results-laws.lang
langc check --json mention-session-laws.lang
langc check --json mention-spans-laws.lang
langc check --json mention-verify-laws.lang
langc run neural-check-laws.lang selfTest
```

These ordinary guest `def` declarations with outer `Path` types count under `counts.typed`. The final control requires both checkers to accept a valid transfer and reject changes to the map and the field. To rerun the full 110,592-input circuit sweep, follow the [original M5 instructions](../neural/REPLAY.md#exhaust-the-finite-domain).

## Optional new observations

Live calls are separate from verification. Use the shared Ollama instance at `127.0.0.1:11434`. First check `env OLLAMA_HOST=127.0.0.1:11434 ollama ps` and account for any `llama-server` processes. Defer if another model is loaded, a worker is stopping or ownership is unclear. The existing runner repeats its checks before each request.

```text
langc run mention-session.lang capture copy mentions/d-questions.json
langc run mention-session.lang capture numbered mentions/d-questions.json
```

Capture takes only a reader and a question file. It prints a new pool. Keep it separate from the frozen archive. Live output can vary even at temperature zero.
