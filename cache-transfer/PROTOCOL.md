# One migration, four regression tests

Use only [j1-remote, ticket b](../fresh/attachments/j1-b.json) from the
[fresh comparison](../fresh/README.md). No model calls, ranking, other
attachments or new observations enter the proposals. The source hash is
`ab871cecc2e440a6236e6a3ef8bbcab434025b9a4adbb8df261b65f780f4cb67`.
The scope comes from the [CI recorder](../fresh-monitor.lang). It observes
a cold start and a second preview of the same input at **one** setting.
Each history must independently justify the same migration.

## Before running the programs

Use the same two-line input (`line 1\nline 2`, with a real line break).
The new payload is an old regression test with two calls. It expects
`<pre>line 1\nline 2</pre>` on each call. The cache starts empty and
survives between calls. These event assertions are supplied by the test
author from the old bypass contract. They are independent of the new
worker and are not decoded from run-local preview IDs.

| Old preview.flag | First event | Second event |
| --- | --- | --- |
| off, off | rebuilt | reused |
| off, on | rebuilt | rebuilt |
| on, off | rebuilt | rebuilt |
| on, on | rebuilt | rebuilt |

Freeze the tests, mapped flags and holds before any execution of the
old or new previews in this study.

1. Direct substitution applies each observed flag mapping independently.
2. Ordinary lookup requires a repeated setting and an agreed table.
3. Checked transport requires a witness that the settings coincide and
   agreement on the image of that setting. Carry the entire assertion
   payload on the saved route. Check both proof modes.

## Execution and decision rule

Use the existing [preview implementations](../fresh-preview.lang) and
[plan](../fresh-plan.lang) for this issue and ticket. Run each sequence
cold, with no reset between calls. Evaluate each proposed destination
against the source and its assertions. Record both rendered strings and
both events, including accidental agreement outside the observed scope.
Reject a false source assertion, a missing case or a change to frozen
proposals. A hold has no destination run.

Both constant tests must transfer correctly. Both switches must be held
without evidence relating the intermediate caches, even if an execution
happens to agree. Count unsupported releases separately from concrete
mismatches. If scoped lookup and checked transport tie, credit the type
with making the constraint explicit. Leave retrieval advantage open.
This is a white-box integration test on a known synthetic issue.
