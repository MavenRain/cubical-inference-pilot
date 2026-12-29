# Replay the cache transfer test

Use the [pinned Errand compiler](../README.md#try-it-offline)
(`2d780b6979a82f694330d180a5b9863e51c69ec1`) and Rzk 0.11.5 on
`PATH`. From the repository root run

```text
langc run cache-verify.lang verify
```

Expected receipt

```json
{"falseClaimsRejected":12,"frozenFiles":7,"proofModes":2,"replays":6}
```

The [verifier](../cache-verify.lang) checks the hashes of the protocol,
the one attachment, the proposed tests and four existing source files
for the programs, roster, plan and recorder. It then replays the following
six commands in order, requiring byte-for-byte equality with the saved
files. Run the verifier to check the whole chain. Individual commands
read earlier artifacts and print their output without updating any file.

| Command | Compare with |
| --- | --- |
| `langc run cache-propose.lang freeze` | [CI terms and four tests](tests.rzk) |
| `langc run cache-propose.lang nbe` | [Checked decisions](answers.txt) |
| `langc run cache-propose.lang classic` | [Same decisions](answers.txt) |
| `langc run cache-propose.lang propose` | [All three methods](proposals.json) |
| `langc run cache-report.lang grade` | [Scores](results.json) |
| `langc run cache-report.lang inspect` | [Traces](traces.json) |

The [protocol](PROTOCOL.md), proof inputs, checked answers and proposals
were frozen together in local commit `d946121` before executing the
previews. The scorer requires the exact frozen proposal hash and an exact
reconstruction. It refuses any failing source test.

Before grading, both checkers must also reject six false claims for the
expected reasons. They try to approve [off then on](approve-off-on.rzk.fail)
or [on then off](approve-on-off.rzk.fail), [forge equality](forge-switch.rzk.fail),
[change the target](forge-target.rzk.fail), or change the [first](change-first.rzk.fail)
or [second](change-second.rzk.fail) assertion. A crash or an unrelated
failure is an error.

The native checks for the policies, proof interface, executor, report
and verifier run separately.

```text
langc check --json cache-transfer-laws.lang
langc check --json cache-propose-laws.lang
langc check --json cache-run-laws.lang
langc check --json cache-report-laws.lang
langc check --json cache-verify-laws.lang
```

The only required attachment is [j1-b.json](../fresh/attachments/j1-b.json).
No model server, vector database or network access is required.
