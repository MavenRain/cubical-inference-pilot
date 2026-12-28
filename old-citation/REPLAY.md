# Replay the old citation comparison offline

Use a clean checkout with the [pinned Errand compiler](../README.md#try-it-offline)
at `2d780b6979a82f694330d180a5b9863e51c69ec1` and Rzk 0.11.5 on
`PATH`. From the repository root, run

```text
langc run oldcite-verify.lang verify
```

The [verifier](../oldcite-verify.lang) needs no network, model server,
issue text, comment text or model responses. It should print

```json
{"comparisons":9,"corruptionsRejected":18,"proofRuns":2}
```

## What gets checked

- Nine byte comparisons cover the [lookup](values.json), [groups of
  identical answers](classes.json), [direct enumeration](enumerated.json),
  [query plan](queries.rzk), the same [trace](answers.txt) in both
  `nbe` and `classic` modes, [checked answers](checked.json),
  [aggregate scores](results.json) and [per-row decisions](details.json).
- Each mode checks the [field laws](field-laws.rzk), [soundness of
  releases](soundness.rzk) and [collision](collision.rzk). Each must
  reject nine false claims at the expected definition with the expected
  mismatch. A crash or unrelated failure cannot count as a rejection.
- Replay tests reproducibility. The [scorer](../oldcite-score.lang)
  separately evaluates the [decision rule](PROTOCOL.md#decision)
  for each policy and requires both to pass. To inspect its outputs, run

```text
langc run oldcite-score.lang score
langc run oldcite-score.lang details
```

## Freeze and input boundaries

1. [eb11154](https://github.com/MavenRain/cubical-inference-pilot/commit/eb11154fb4aff84200a32ed52cb69c55de994f34) fixed the [question and decision rule](PROTOCOL.md).
2. [5bc7559](https://github.com/MavenRain/cubical-inference-pilot/commit/5bc7559f39366a9cb8f596e96cf0fb94a527cbc3) defined the [lookup](../oldcite-values.lang) and
   [enumeration](../oldcite-enumerate.lang). The lookup used only
   [previous answers](../holdout/answers.txt) as case data. The
   [archive reader](../oldcite-archive.lang) read only [masks](../holdout/states.rzk)
   and [group membership](../holdout/groups.rzk) for enumeration.
3. [c6c5e33](https://github.com/MavenRain/cubical-inference-pilot/commit/c6c5e33cbdd887570ac0e2210ff5567cd2a7d7ad) added the [field](field.rzk) and [queries](queries.rzk).
   This computation used the saved states and groups, [frozen
   migrations](../holdout/saved.rzk), [attachment](../holdout/assertion.rzk)
   and shared Rzk definitions. It had no previous answer file or labels.
4. [3e9d00d](https://github.com/MavenRain/cubical-inference-pilot/commit/3e9d00d385a067f1d4b5573c71e4e802c708d896) froze the predictions from separate exports, the partition
   by earlier answers, the common trace and the release proof.
5. [5466972](https://github.com/MavenRain/cubical-inference-pilot/commit/5466972d88aee3a2ebee2f04068d13d386c25f2f) added the [grader](../oldcite-grade.lang), collision proof,
   negative controls and results. Only scoring used the [reference
   pairs](../holdout/expected.json). A nonempty set with one distinct
   first coordinate requires a citation. All other sets require a hold.

These cases were public before this study. Separate exports keep the
scoring file out of the computations that predict answers. They cannot
make these cases unseen. The replay also passed in an export containing
only the six linked files from `holdout/` plus this study and its code
and proof dependencies.
