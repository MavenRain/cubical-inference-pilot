# M5 sender and courier comparison

Can one separate reading of the sender and courier recover faithful transfers without hiding a real exchange of roles? The [Named study](../named/README.md#why-13-valid-pairs-were-refused) found this reversal in ten of 13 missed pairs.

Freeze this protocol, the [role prompt](../rebind-prompt.lang), [rule](../rebind-rule.lang), [matched reports](matched.json), [fact bank](../rebind-bank.lang), [assignment](assignments.json) and [writing procedure](AUTHORSHIP.md) before independent writing. Freeze the new wording, labels, scoring and replay before collecting replies.

## One change

1. **Named** follows the [reference method](../named/PROTOCOL.md#one-change). The copy reader and dispatch check yield the shared initial reading. A planned reading with grounded roles can become completed only through the same eight references, the intention and sender checks and the Named evidence prompt with its existing actor and quotation checks.
2. **Rebound** adds a role reading after that shared initial reading, before masking, including for completed reports. Ask once per distinct report with three assigned, grounded roles. Supply the unmodified text and the two non-recipient names in text order. Hide the first assignment, partner, status, scores, labels and identifiers. Ask for the sender, courier and a verbatim quotation of the whole report, or three empty strings.

Only an exact reversal of these two names with an exact full quote changes a reading. Retain the original in every other case, including bad JSON, other names, incomplete quotes and abstention. Track these separately. An exact copy checks the source of the words. It cannot prove the assignment true. Keep the recipient and initial status fixed. Reconstruct the role bindings and recompute affected masks, scores, guards, evidence decisions and transfers. Apply the same circuit, proof checks and M4 selector. No training or threshold changes.

## Fresh sample

| Sample | Pairs | Should transfer | Should refuse |
| --- | ---: | ---: | ---: |
| NA to ND, matched | 48 | 28 | 20 |
| OA to OD, independently worded | 48 | 24 | 24 |
| Fresh total | 96 | 52 | 44 |
| Historical controls, separate | 5 | 3 | 2 |

Each of [12 matched groups](../rebind-matched.lang) fixes a dispatch partner. The first three variants are either receipts or departures. The first uses the sender's possessive, the second names the recipient as owner and the third exchanges the actual sender and courier in the first report. In these synthetic contexts a bare possessive identifies the owner as origin unless another source is supplied. This convention can be ambiguous in real reports. The fourth variant is a firm promise, denial or actual dispatch after earlier arrangements, four each. NA and NC vary the source. NB and ND vary the target. NC and ND move a phrase to the front, changing which candidate appears first.

Each independent panel has six transferable pairs, two real sender and courier exchanges, one other exchange and three commitments or denials. Across the panels there are six commitments, six denials and four actual dispatches after arrangements. Vary event, owner (including the courier) and orientation. The writer sees individual cards only. Keep skips and repetitions. Check exact reuse against the [previous archive](../named-history.lang) and the eight fresh Named panels. Reserve old data for diagnosis except for the [five controls](../clauses/regression-questions.json).

## Collection order

Use the shared local Ollama service only. Check models and workers before each batch. Defer when another model is loaded, a worker is stopping or ownership is unclear.

| Model | Manifest digest |
| --- | --- |
| `qwen3:4b-instruct-2507-q4_K_M` | `0edcdef34593eac1aa2be9c7d06c432dcf81945adca5eca2f27662c18f168ba0` |
| `nomic-embed-text:latest` (F16) | `0a109f422b47e3a30ba2b10eca18548e944e8a23073ee3f3e947efcf3c45e59f` |

1. Read NA, NB, NC, ND, OA, OB, OC, OD and controls in order, source before target. Ask once per distinct admitted original within a panel. Reuse repeats.
2. Freeze the initial readings and the list of role requests in first appearance order. Collect the role replies. Reuse the same reply on identical reports with the same initial assignment. Require consistency of repetitions.
3. After Qwen releases its worker, embed the [eight unchanged documents](../quote/anchors.json) and one query per distinct eligible original and assignment per panel. Retain distinct originals with identical masked wording. Process the reference list first and append changed assignments. Use the same prefixes, [ordered 768-dimensional cosine](../benchmark/cosine.sql) and signed billionths.
4. For guarded promotions collect Named evidence once per distinct original and proposed roster, in plan order. Share identical inputs exactly. A changed roster needs its own evidence if promoted. An empty schedule makes no calls. Require each archive to match the ordered requests and settings. Preserve every reply.

All Qwen tasks use temperature zero, seed 11, 4096 context tokens, at most 384 generated tokens, no streaming and a 60 second keep-alive. Log interruptions. Never retry an observed reply. An interrupted collection invalidates the run. Deferring before a batch starts consumes no attempt.

## Decision

Use the [existing measures](../contrast/PROTOCOL.md#measurement). Count report occurrences, including repeated partners and refused pairs. Also give distinct counts for role requests, changes and abstentions. Count a sender and courier reversal when those two are exchanged and the recipient is correct. A correction restores the full labeled roster. Damage changes a correct roster to an incorrect one. Record other errors, including wrong recipients. Compare status to labels for all admitted reports. Report paired changes by ID, calls, reuse, reversals, corrections and damage separately for matched, independent and control data.

Prefer Rebound only if every condition holds.

1. Strictly fewer reversal occurrences **and** strictly more faithful transfers in each fresh sample separately.
2. Preserve every faithful Named transfer. No new false transfer, approval with a reading error or false completion, by ID and report side as applicable, including controls.
3. Refuse W07 and X09. Refuse V03 and J03 or issue faithful `102/IHN` transfers. Issue a faithful `201/INH` for P05.

Otherwise keep Named. Require identical shared initial readings and unchanged recipient and initial status. Check symbolic agreement and both Errand and Rzk proofs for every issued action before grading. Missing records, inconsistent reuse, disagreement or failed replay invalidate the study. The proofs establish field transfer under the supplied reading. Semantic accuracy is measured separately.
