# M5 protocol for comparing two descriptions

Freeze this design and [request batch](requests.json) before asking the
reader about any [second comment](../wording/comments.json). The first
results and both sets of comments are already known at base `c6b7570`.
This is one diagnostic on the existing synthetic bank. No new author,
training, embeddings, vocabulary filter, prompt search or selection of
a better wording.

## Order of operations

1. Use the [original protocol](../notes/PROTOCOL.md), [prompt](../notes/prompt.txt),
   request builder, sender, timeout handling and decoder. Check the shared
   service and local model ID `0edcdef34593` before starting. Use
   `qwen3:4b-instruct-2507-q4_K_M` in JSON mode with temperature 0, seed 11,
   context 4096, output limit 448 and keep-alive 60s. Run the numbered
   slots in order, including 12 and 15 separately despite identical text.
   Each call sees just the prompt and the one unlabelled comment.
   Keep every first attempt. Timeout, incomplete output and unreadable
   replies retain the original failure policy. Resume only unattempted
   slots after an interruption.
2. Freeze the replies and decoded readings without the slot map, ticket
   links, late requests, old predictions, reference readings or manual
   key. Then attach the [order](../wording/order.json) and
   [links](../notes/links.json) and freeze both profiles' histories
   before exposing the [16 requests](../reuse/requests.json).
3. Compute the second answers with the same checked transfer. Inspect
   each of the three [original nominees](../notes/predictions.json) per
   request at exactly its nominated source and profile. No reranking,
   substitution or fallback. Save the second answer on its own even
   when the first abstained. The [agreement rule](../agreement-gate.lang)
   keeps an existing assertion only if the second answer has the same
   flag and cache expectation. A hold on either side forces a hold.
   Different sources invalidate the comparison.
4. Freeze the side-by-side decisions, second-only predictions, gated
   predictions and concrete proof instances before grading against the
   [manual key](../reuse/expected.json). Check both Rzk evaluators.
   Type checking tests consistency with the saved readings, independently
   of how well the reader understood the prose.

## Single decision

Count each method separately over 16 requests. Partition comparisons
into identical assertions, two holds, first alone, second alone and
different assertions. The last three are disagreements. Distinguish
repeated wrong assertions from wrong first answers suppressed, and
lost correct reuses from correct answers available only on the second
reading. Track the source and request of each change. Count distinct
shared mistakes separately from method totals.

Pass only if the same eight correct reuses for each evidence method and
four for cosine survive, with no false releases or new assertions.
A repeated wrong answer refutes agreement as a sufficient check. Stop
after this comparison even on failure. The two descriptions share facts
and the model is the same. This cannot license release from one comment.
