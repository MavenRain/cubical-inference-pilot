# Which saved migration fits this issue?

**Qwen recovered two supported checks. Exact lookup recovered one.** Both selected correctly on three of four synthetic GitHub issues. They missed different tickets, and that difference mattered when the commands ran. Neither transfer method released an unsupported answer.

| Ticket and requested check | Exact selection | Qwen selection | What a maintainer could reuse |
| --- | --- | --- | --- |
| [Lint annotation](queue/identifier.txt) needs the offending line | Ruff | Ruff | Both released `--output-format full`. Ruff printed F821 at 1:1 and the numbered source line. |
| [Artifact index](queue/paths.json) must stay on one line | None | Biome indentation | Neither released a command. The ticket used `--line-width=100`, which has no entry. |
| [CI warning](queue/manifest.json) must stay on stderr | Prettier | Prettier | Both found the record. The old proposal changed `warn` to `log`, so the saved record has no approved destination. |
| [Sidebar snapshot](queue/sidebar.json) needs eight spaces | None | Biome indentation | Only Qwen selected the formatter. Its two transfers emitted `--indent-width=8` and produced eight and sixteen spaces at consecutive depths. |

[Read the four issues](tickets.json) · [Compare the predictions](answers.json) · [Inspect the executions](runs.json) · [Replay the study](REPLAY.md)

## Where the difference came from

The snapshot discussion quoted two complete jobs. The first ran a Prettier warning check. The second fed a JSON snapshot to Biome. Exact lookup found two records and abstained. Qwen chose the one the reporter described. Only the Biome mapping could issue a command here.

The model also made the only wrong positive selection. On the artifact index it chose the Biome indentation record even though the old command only set line width. The [command check](../catalog-match.lang) could not bind an indentation value. Both transfer methods therefore held the answer. The [selections](selections.json) retain this error even though the [proof input](requests.rzk) contains an abstention after binding. A hold in the proof does not imply the reader abstained.

Both withheld requests have working reference commands. The old and new versions of Biome printed the same 95-byte line before the newline. Prettier printed the file warning with no stdout on both releases, although the wording of the second warning changed. These commands establish what the tools can do. They confer no permission on a missing or rejected mapping.

## Results

| Reader | Selection credit | Reader abstentions | Invalid replies | New model calls |
| --- | ---: | ---: | ---: | ---: |
| Exact executable and flag | 3/4 | 2 | 0 | 0 |
| Frozen Qwen | 3/4 | 0 | 0 | 4 |

| Reader and transfer | Command credit | Assertion credit | Verified effects | Missed supported | Justified holds | Unsupported releases |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Exact, ordinary | 1 | 1 | 1 | 1 | 2 | 0 |
| Exact, checked | 1 | 1 | 1 | 1 | 2 | 0 |
| Qwen, ordinary | 2 | 2 | 2 | 0 | 2 | 0 |
| Qwen, checked | 2 | 2 | 2 | 0 | 2 | 0 |

Each row covers the same four tickets. Two were supported. Each policy used one selection per ticket across both methods. All four source and target pairs passed their observation checks. Each released command also ran independently, giving eight reference captures and six method captures. That leaves three working references unrecovered for exact lookup and two for Qwen per method. See the [per-ticket scores](results.json) and [frozen decision rule](PROTOCOL.md#scoring).

**Decision.** Qwen wins this batch on verified effects at equal unsupported releases. The four calls bought one additional answer. Ordinary transfer remains the baseline. Checking prevented zero additional errors and introduced zero. The shared command check blocked the mistaken binding before either transfer ran.

## What was checked

The [catalog](catalog.json) reuses three saved readings across Ruff 0.1.15 to 0.5.0, Biome 1.2.2 to 2.0.0 and Prettier 2.8.8 to 3.0.0. The [reader](../catalog-reader.lang) saw one ticket, its attachment and the descriptions of the source options. It received no destination, approval flag or gold selection. Each [raw reply](replies/) came from one local `qwen3:4b-instruct-2507-q4_K_M` request. There was no training, retry or new mapping inference.

Ordinary transfer looks up an approved destination directly. In the [dependent path](transfer.rzk), the request determines the types of the old and new options. The path keeps the ticket and requested width fixed. A permitted entry supplies the new option. The [planner](../catalog-plan.lang) decodes the endpoint and renders it with the same command vocabulary used by ordinary transfer. The [witness](witness.rzk) checks all eight decisions. Both Rzk checkers rejected changes to the width, ticket or option family, an invented binding, a release after abstention and a release of the rejected proposal. Those deliberately false claims are separate from the measured method errors.

The proof concerns the supplied binding and the declared migration. It cannot establish which job a person meant or what a formatter will print. The labels and process checks address those questions separately.

## Limits and next test

One author constructed the four reports and the key. The commands already have token boundaries. Qwen also reads prose and option descriptions. There was only one ambiguous thread, and its irrelevant job had a rejected record. These cases cannot establish a general advantage for model selection, or how often the proof layer adds protection on real issues.

The [next test](../ROADMAP.md#current-experiment) should ask whether calling the reader only on competing matches still helps when **both** jobs can release an answer.
