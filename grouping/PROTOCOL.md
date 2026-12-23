# Grouping protocol

## Request

Run `langc run grouping.lang search FILE`. Use `-` for standard input. Both paths read at most 1,572,864 bytes. This is a closed experiment over the [frozen questions](../bridges/blind.json). The following is a complete one-presentation request.

```json
{
  "schema": "group-query-v1",
  "query": "Q-A11",
  "families": [
    {
      "source": "S-A11",
      "depth": "three",
      "presentations": [
        [[[0, 2], 6], [[0, 3], 7], [[1, 4], 6], [[1, 5], 7]]
      ]
    }
  ]
}
```

- `query` selects one of the 96 frozen IDs. The caller cannot supply vectors, scores, evidence, proof text or checker verdicts.
- Use one to eight families. The sources are S-A11, S-B11, S-C11 and S-D11. Each can have depth `three`, `four` or both, with at most one record for each source and depth. Extra fields fail validation.
- A family supplies 1 to 32 presentations. Each presentation is an array of exactly four binary trees in the order of the four registered routes. A number indexes a relay, starting at zero. A pair `[x,y]` composes the left subtree followed by the right subtree. A leaf `{"stay":i}` pauses at the interior stop after handoff `i`.
- A supplied family replaces the entry for its source. Unmentioned sources keep their original entries. If both histories are supplied, both appear, in the order three then four. Changing the order of declarations has no effect on ties.

[The parser](../group-input.lang) checks the request shape and reconstructs it before comparison. An unknown, well-formed query returns `unknown-query`. A missing route or repeated family returns `invalid-group-query`. A complete tree outside the checked menu returns `uncertified-presentation`. All three errors use exit code 3 and emit no search results.

## What authorizes a presentation

```sh
langc run group-bank.lang job three S-A11
langc run group-authority.lang certify three S-A11
langc run group-authority.lang certify four S-A11
```

The first command prints the input packet. The other two derive the admitted trees and include the checked journey. In the output, `forms[r]` is the menu for branch `r`. For example, choose one tree from each row to make one presentation. The commands are for inspection. Search obtains fresh results by running the authority itself.

1. [The authority](../group-authority.lang) checks the Errand context proof and asks [the generator](../group-bank.lang) for the selected packet. It sends the same packet to the [three-handoff](../associations/README.md) or [four-handoff](../pentagons/README.md) checker and to the [unit checker](../units/README.md). Each produces a bundle checked in Errand and Rzk. The pilot assumes trusted local tools, code and frozen assets.
2. [The bundle reader](../group-proof.lang) checks the two diagrams, source coverage and route order. The full journey must agree in both bundles. The authority checks the source ID, alias and evidence at the origin. [The catalog](../group-catalog.lang) also requires the original frozen card, four branches and the expected number of distinct forms for each branch.
3. [The tree selector](../group-forms.lang) takes the two vertices of the associator or the five vertices of the pentagon. For each adjacent pair, it takes both paused trees from the checked triangle. It puts the same surrounding legs back around each tree as specified below.
4. [Membership](../group-classes.lang) is exact, branch by branch. A single disallowed tree fails the entire request. No rule erases a relay because its permutation happens to be `abc`.

Here `p q r s` are successive handoffs and `x` is either `[[u,stay],v]` or `[u,[stay,v]]` for the indicated adjacent legs `u,v`. Both reduce to `[u,v]`. The stop index depends on the position in the whole route.

| Depth | Adjacent legs | Context around the paused pair |
|---|---|---|
| Three | p, q | `[x,r]` |
| Three | q, r | `[p,x]` |
| Four | p, q | `[[x,r],s]` |
| Four | q, r | `[[p,x],s]` |
| Four | r, s | `[p,[q,x]]` |

[The context proof](../group-context.lang) maps a square through a function that plugs a composite into a larger route. `bringTriangle` fixes the two reductions, including the reassociation followed by left removal. `removeAfterRotation` handles the second paused vertex. `appliedLaw` checks the projected square for any two-leg certificate issuer. `carriedTriangle` supplies the delivery issuer and rebuilds the displayed field with its indexed receipt. These context results are checked in Errand. The two source bundles provide the underlying Errand and Rzk checks. See [the unit proof assumptions](../units/README.md#what-the-checkers-establish).

[The interior law](../group-context-laws.lang) compares the whole mapped square with the pointwise image of the specified filler. Swapping the two reductions and reversing the new square preserves the endpoints but fails this law.

The accepted language is finite. The host selects JSON trees and validates membership. There is no general decision procedure here for path equality, arbitrary nested pauses, equivalent English descriptions or all expressions in a free category. The connection to search is implemented and tested in Errand. The ranking statistics are measurements.

## From histories to a shortlist

[The frozen replay](../group-frozen.lang) checks the two corpora and branching registry against their generators and reuses the sealed [Nomic responses](../bridges/nomic.json). Both role-mode archives must contain the entire identity table reconstructed from the registry, including intermediate marks and withheld fields. It reproduces the ordered IDs, integer scores, role errors, tracking and receipt records from the saved [supplied](../branches/vector-dual.json) and [Qwen](../branches/qwen-vector-dual.json) vector runs. Any mismatch stops the study.

For an accepted presentation the comparison key is the full deterministic JSON serialization of `[sourceID,[sourceCard,journey]]`. This retains the intermediate registrations, relay actions, field traces and original evidence. Grouping uses equality of the complete keys within a source. The candidate labels and `contextSha256` values are references for readers. Neither is used as the equality test.

[The ranker](../group-rank.lang) keeps one representative per key before the stable top-four insertion in [hybrid-rank.lang](../hybrid-rank.lang). Ties respect the original catalog order. The three views for a given scenario all copy the same frozen score for each source.

The ranker validates every score and aligns all 48 source rows before applying a cutoff. Each source contributes at least one candidate to each view, so at least four candidates score as high as the fourth source in the verified frozen ranking. The ranker skips scores strictly below that bound and retains all ties. It also skips rows strictly below the current fourth score of a particular list. Earlier sources arrive last in the right fold and win ties. These bounds depend on retaining every source and keeping its score fixed.

[The full scan](../group-full-scan.lang) compares the optimized lists with [three separate passes](../group-rank-laws.lang) over the same certified candidates. The passes use neither cutoff. For every query and view, all four positions must agree on the score, history label and complete proof key. This check shares the insertion rule. The separate prefix replay below checks the ordering without calling that rule.

| View | Entries |
|---|---|
| `frozen` | Original source IDs before the experiment |
| `reference` | One per requested history, plus untouched sources |
| `expanded` | Every supplied presentation, including repeats |
| `grouped` | First presentation of each checked equivalence class, plus untouched sources |

The [field policy](../group-evidence.lang) evaluates the resulting list of source cards against the original dispute index. It keeps hit order and multiplicity. A repeated ID in a source list can represent two different histories. See the ranking and the `histories` array for that distinction. The four-handoff gate is a synthetic test of provenance. It leaves the original card, evidence policy and query scores fixed.

The [measurement code](../group-measure.lang) reuses an evidence result within a query only if the ordered input source IDs and scores agree, including repetitions. [The independent ranking replay](../group-oracle.lang) recomputes the policy for the predicted reference and expanded rankings without that reuse. The audit projects each field to its status, value and ordered source IDs. The comparison counts use the complete internal hit records.

## Why the replay works

For this benchmark every source still contributes at least one candidate at its old score. A source below the original fourth slot cannot enter the new top four. The replay expands the original four in place, using the known history labels and up to four copies of each label, then truncates at four. This gives an independent prediction without the new sorter, proof keys or grouping code. It checks one selected scenario at a time, including the candidate census, every scored prefix, both role modes and the evidence totals. It shares the frozen field policy with search.

The proof manifest check verifies ordered family labels, counts, distinct digest encodings and total bundle bytes. Reproducing the proofs and their exact identifiers requires rerunning the benchmark. The oracle accepts a report file or `-` for standard input. The compact study uses `null` for the per-query arrays and cannot pass as the full audit.

See [measured results and test commands](README.md#measured-results).
