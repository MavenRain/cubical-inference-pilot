# Infer an option change from two manuals

One real upgrade, [Ruff #7350](https://github.com/astral-sh/ruff/issues/7350). The investigator saw the issue, migration notes, release metadata, documentation and changed filenames during selection. This is a test of what **the reader** can infer from a restricted packet. Prior model knowledge is possible. The change landed after 0.1.15. Use 0.5.0 to test migration after the transition period.

## Order of operations

1. Reserve the deprecation tests at the closing change and its integration tests, plus both executable results. Record revisions in [provenance.json](provenance.json). Installing hashed wheels is allowed. Do not open the test bodies or invoke either binary before step 4 is complete.
2. Supply the release labels and `ruff check --isolated --no-cache --select F821 --show-source -`. The single switch of interest is `--show-source`. Keep all other tokens fixed. For each release extract every `--show-*` and `--output-*` entry in the check options and its same-name configuration schema description when present. Give both sides equal treatment. A card ID names the edition and first help line. Exclude issue text, migration notes, test cases, expected option correspondences, new input and evaluation questions.
3. Freeze the packet, prompt, decoding rules and grounding policy. Ask the shared frozen Qwen reader once for a before citation, an after citation and any single required value, or abstention. No training, retries, alias dictionary or manual repair. Keep the raw reply, including any miss, and freeze the interpreted mapping before introducing the probe.
4. Supply new stdin text, an undefined name with at least four lines on either side. Use the same text for both requests. First require F821 with the offending source line. Then additionally require **exactly three preceding lines** of context. Freeze all three methods' proposed destination arguments or explicit holds, stdin digest and assertions. Commit before unsealing.
5. Consult the upstream regression tests. Independently record the expected invocation in split-token form. Run the source, unmodified copy, proposed commands and upstream control on the identical bytes. A held request runs nothing. Record exact argv, status and streams. Confirm both versions. Do not change a mapping, test input or decision after unsealing.

## Evidence budget

The grounding check is deliberately narrow. It validates the cited pair only. The source citation must bind the supplied switch. A switch needs a positive source-code display statement. A valued option must list the exact value among its CLI choices and bind that value to a source-display clause in its schema. A generic mention elsewhere in the card is insufficient. Only a direct promise of exactly three preceding lines in the relevant text grants the stronger request. No inference of width from sample output. Treat malformed, missing, misattributed or unsupported proposals as failures to transfer. The check cannot pick a replacement.

Literal copying reuses the supplied switch if the source supports the request. Ordinary structured transfer and checked transport require both cited sides to support it and apply the same saved substitution. Preserve the entire surrounding invocation, stdin identity and requested observation. Compare their actual decisions. Test defects introduced on purpose separately from mistakes observed on this case.

## Scoring and stop rule

Require an exact destination command (normalize the upstream spelling of a flag with `=` to two tokens), status 1, F821 and the actual numbered offending line in diagnostic output on both releases, plus an explicit hold on the stronger request. An identifier in the diagnostic heading alone fails. Record command accuracy separately from behavior. If the literal copy also produces the effect, this case cannot establish a behavioral need for migration. Count representation, inference, grounding, proof and execution failures. Report what the upstream test actually checks, any error prevented by checking, and whether ordinary transfer sufficed. Stop after this one comparison.
