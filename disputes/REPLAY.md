# Replay the dispute recognition study

Use the [pinned Errand compiler](../README.md#try-it-offline) at commit
`2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on `PATH`.
Run this command from the root of a clean checkout. It needs no
network, model weights or running Ollama service.

```text
langc run dispute-verify.lang verify
```

Expected output

```json
{"comparisons":19,"corruptionsRejected":18,"proofRuns":2}
```

## Freeze boundaries

1. [62accd9](https://github.com/MavenRain/cubical-inference-pilot/commit/62accd964bdc1880bb6a4d2dbe5c914f2bc87c4a) records the [protocol](PROTOCOL.md), [issue](thread.md),
   [comments](comments.json), [pairings](pairing.json) and [key](key.json).
2. [602bd79](https://github.com/MavenRain/cubical-inference-pilot/commit/602bd7937baf5217813fa1cc7ab0a0b82fdda789) fixes all 18 [requests](requests.json), the
   [interpretation rules](../dispute-compose.lang), the [reference
   labels](../dispute-reference.lang) and the six [migrations](saved.rzk).
   The capture directory contained the reader and its imports, the
   [unchanged prompt](../stated/roles.txt), issue, comments, pairings
   and requests. The key and reference code stayed outside it.
3. [16efd28](https://github.com/MavenRain/cubical-inference-pilot/commit/16efd28334b26002dabd73d20eae23999c7a72d2) records the first [replies](replies.jsonl),
   [audit](audit.json) and twelve [histories](histories.rzk). The
   [binding equalities](binding.rzk) connect each initial value to
   the claims actually decoded.
4. [e07ee5c](https://github.com/MavenRain/cubical-inference-pilot/commit/e07ee5cb8bc03f773e8dd826256b0defe0fccaf3) saves the [common events](events.rzk) and all
   36 [stages](states.rzk) with [equalities](steps-binding.rzk).
   The [fresh assertion](assertion.rzk) came after this commit.

## What replay checks

* Reconstruct the three pastes, six orders, saved migrations and
  [route proofs](routes-laws.rzk). Rebuild the request bodies from
  the source text. Generation is outside the replay boundary.
* Check the ordered log and rebuild the claims, histories and proofs.
  The [two interpreters](compose.rzk) distinguish unknown roles,
  refusal, malformed evidence, incompatible claims and a named
  old versus upgraded dispute.
* Compute the [updates](steps.rzk) using the histories, [fixed policy](../updates/change.rzk)
  and events. Check both normalized traces against [steps.txt](steps.txt).
  Rebuild the saved stages and their proof terms.
* Run the [queries](queries.rzk) from those stages, the six migrations
  and the [agreement rule](../partial/agreement.rzk). Check both
  traces against [answers.txt](answers.txt). The update and field
  computations each ran separately with only their Rzk dependencies.
* The [scorer](../dispute-score.lang) checks the key, the absence of
  the new literal from earlier inputs ignoring case, the order of
  cases and stages, explicit roles, states, retained constraints,
  eligible pairs and field decisions. Reproduce [results.json](results.json)
  byte for byte.
* Check the [positive laws](assertion-laws.rzk) and reject nine false
  equalities per mode. Each rejection must report the expected
  mismatch in the intended file. A syntax error or crash fails replay.

To examine a single stage, look up the case in [audit.json](audit.json)
and the corresponding entry under `together.steps` or `separate.steps`
in [results.json](results.json). For example, `separate-C-label`
retains two possible pairs but permits no vote. Its successor
`separate-C-corrected` permits only 3 to 2.

The [verifier](../dispute-verify.lang) checks consistency with the
frozen inputs. It cannot establish that the synthetic labels are true
or authenticate model authorship. The freeze commits let readers
inspect those inputs independently.
