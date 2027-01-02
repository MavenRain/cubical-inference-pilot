# A real upgrade issue, one reading and two requests

**Question.** Can the same saved reading support a new test from a real
maintainer and withhold a stronger claim? Compare ordinary structured
transfer with the pilot's existing dependent ticket lift. This is a
feasibility check on one issue.

## Selection before execution

Start with the earliest closed Prettier issue titled as a regression
from July 2023 through December 2024 with an earlier stable version,
a linked later maintainer test, separate input and expected result,
and a runnable release containing that change. [Issue 15650](https://github.com/prettier/prettier/issues/15650)
was first. We used the opening report and [change metadata](https://github.com/prettier/prettier/pull/15777)
only. We saw the issue title, body, filenames and line counts. No
test input, harness, expected output, patch or execution informed
selection. The last edit of the report predates the change.

Use the last stable release before the reported 3.1.0 regression
(3.0.3) as source and the first stable release after the merge (3.2.0)
as target. The target tag descends from the merge commit. Keep 3.1.0
as a diagnostic control. The author supplied these roles from dates,
without a claim that the earlier version worked or the later one fixed
the problem. See [provenance](provenance.json) and the pinned packages.

Select the longest newly added basic plural HTML input by added lines,
breaking ties by filename. That selects `basic-plural-02.html`.
No substitute if it duplicates the original or fails the check.
Reserve the test harness, snapshots and all three executions until both
answers are frozen.

## Boundaries

1. Freeze this protocol and [the report excerpt](report.txt). Preserve
   the version, parser option, input, error class and expectation in
   their original order. Omit the playground link, Markdown fences,
   comments and error details. Only the excerpt goes to the reader.
2. Use a single deterministic request to the installed Qwen 3 4B
   Instruct model. Supply a closed vocabulary for parser, construct,
   observed result, requested behavior and field order. Save the raw
   reply. Do not retry a completed reading or correct it by hand.
   Freeze the parsed reading, release correspondence, scope checks and
   both transfer implementations before fetching the chosen input.
3. Introduce the new fixture and two requests together. One carries
   successful formatting for that input with the same parser. The
   other asks whether the source version's exact output bytes may be
   required of the target. No additional reading, learned weights,
   fixture-specific rule or execution result is available. Bind answers
   to the selected input by its byte digest. Freeze both methods'
   decisions before obtaining the withheld evidence.
4. Inspect the upstream test and independently run all three pinned
   releases on the exact bytes via stdin in a clean environment with
   the stated parser and no project configuration. Keep the commands,
   exit status, stdout and stderr. A tool failure is an incomplete
   evaluation. No changes to the reader, rules or predictions are
   allowed on the basis of these runs.

## What counts

The report supports acceptance of Angular ICU plural input. It gives
no byte-level rendering guarantee. A clean CLI exit with nonempty
output and no error represents acceptance. The later test must include
the selected input, exercise the Angular parser and expect successful
output. Compare its expected text with the candidate's formatted text,
documenting any test-harness normalization. Require success on the
source and target. Report separately whether the intermediate version
actually reproduces the failure and whether the two successful outputs
match. Neither observation changes the evidence policy.

An exact transfer names the candidate version, the same parser, the
same input and the successful-exit assertion. Require a hold on exact
output preservation regardless of coincidental byte equality. Score
each method separately. A missing representation, manual repair or
incorrect release fails the experiment. A proof validates a transfer
under its premises. The reserved test and real executions check those
premises independently. Record all manual work and any disagreement.
Stop after this issue.
