# Project assessment

**The bounded construction works. Automatic encoding of unfamiliar GitHub issues remains unproven.** We can stop the research pilot here if the question is whether frozen models and typed transport can work together. The remaining application question is whether a maintainer can give the tool a new ticket and trust the resulting check.

## Original goal

Encode a GitHub issue once, without training. Produce a typed representation with a path between specified presentations. Later, use a dependent path (`PathP`) to carry a new field or request, or withhold it when evidence is missing. The long-term aim is a usable construction in Dedekind cubical type theory.

| Part of the goal | Evidence | Remaining limit |
| --- | --- | --- |
| Frozen text reading | [One real report](pilot/real-issue/report.txt) produced a [typed reading](pilot/real-issue/reading.rzk) with Qwen and a deterministic encoder. | People selected the excerpt, candidate labels, release roles and transfer policy. |
| Path and dependent transport | [Layout witness](pilot/tickets/view.rzk) and [dependent lift](pilot/tickets/lift.rzk) carried a previously unseen payload. [Two concrete decisions](pilot/real-issue/witness.rzk) checked in both Rzk modes. | A path between presentations does not certify that the report was interpreted correctly. |
| Useful new information | The saved reading supported a successful-parse check on a [different file](pilot/real-issue/basic-plural-02.html). The [executions](pilot/real-issue/runs.json) validated that check. | Ordinary structured code got the same answers. |
| Retrieval and automatic evidence | On [synthetic upgrades with supplied facts](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/reuse/README.md), structured and checked methods each recovered 13 of 13 justified checks. Cosine recovered seven. | On the [same task with frozen readings](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/notes/README.md), both recovered 8 of 13 and each released four incorrect checks. |
| Neural integration | A [fixed circuit](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/neural/README.md) reproduced a finite symbolic operation on all 110,592 inputs. | The circuit ran outside Qwen. We have no general model that emits reliable paths from arbitrary prose. |

The [five research milestones](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/ROADMAP.md#milestones-in-order) all produced evidence. Their denominators and assumptions differ. Adding the scores together would conceal the main failure, a well-typed answer derived from a wrong reading.

## Current experiment

**Recommended final test. One command, unfamiliar tickets, then a decision.** Pause further prompt variations, proof dimensions and retrieval benchmarks. The existing command replays a fixed case. The shortest useful extension is to remove that dependency on the known issue.

1. **Make one input portable.** Accept an exported GitHub title and body under a single declared regression frame. Save the model reply, quoted evidence, typed reading and generated witness, or an explicit hold with a reason. Keep the mapping of versions and the admissible checks explicit. Allow no per-ticket code or manual edits to the inferred labels.
2. **Freeze one small held-out test.** Use three previously unused real reports in that frame with independent executable references. If fewer qualify, report the shortfall. For each, reveal a new input and two requests only after encoding, one justified and one plausible but unsupported. Reuse the same reading for ordinary and checked transfer. Record each prediction before running the reference. Count erroneous releases, verified transfers, holds, model calls and any errors prevented only by checking.
3. **Close the pilot.** For this small demonstration, require all three justified checks to work, all three unsupported requests to be withheld and every released witness to check. A clean pass demonstrates the declared scope only. A miss or an unsafe release identifies a limit to report. Either outcome ends this test. Keep ordinary comparison as the implementation baseline on a tie and retain proofs where an auditable certificate is useful.

No follow-up study is queued. A decision to broaden the domain or pursue a general embedding model would start a separate project phase.

[Run the pilot](README.md#try-it-offline) · [Prior experiments and replay instructions](ARCHIVE.md)
