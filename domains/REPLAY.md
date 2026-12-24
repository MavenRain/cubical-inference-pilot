# Reproduce M3 offline

Run the commands at the repository root with the [pinned Errand compiler and Rzk 0.11.5](../README.md#try-it-offline) on `PATH`. There is no model call during replay.

## Verify all results

```sh
langc check --json domains-study-laws.lang
langc run domains-study.lang verify
```

The [M3 entry](../domains-study.lang) names four batches. It calls the [M2 verifier](../synthesis-study.lang), which checks 12 reports byte for byte before emitting the two sets of totals. Compare stdout with [summary.json](summary.json). A clean replay means the stored results are reproducible. Inspect the counts for incorrect transfers, missing transfers, withheld cases and checker failures. See [verification errors](../synthesis/REPLAY.md#verify-every-score-offline).

## Inspect a batch

These commands run agreement without labels and then evaluate all six methods for the first ownership batch. The control uses the reference roles. The first score pairs that control with the original Qwen proposal. The second computes the map, then both order and map. The third compares the isolated and agreement methods.

```sh
langc run synthesis-isolated.lang agree frames/ownership.json synthesis/questions/ownership-a.json synthesis/sentences/ownership-a.json synthesis/replies/ownership-a.json
langc run synthesis.lang control frames/ownership.json synthesis/questions/ownership-a.json synthesis/labels/ownership-a.json
langc run synthesis.lang score frames/ownership.json synthesis/questions/ownership-a.json synthesis/replies/ownership-a.json synthesis/labels/ownership-a.json
langc run synthesis-names.lang score frames/ownership.json synthesis/questions/ownership-a.json synthesis/replies/ownership-a.json synthesis/labels/ownership-a.json
langc run synthesis-isolated.lang score frames/ownership.json synthesis/questions/ownership-a.json synthesis/sentences/ownership-a.json synthesis/replies/ownership-a.json synthesis/labels/ownership-a.json
```

For the other batches substitute `ownership-b`, `scheduling-a` or `scheduling-b` in all batch filenames. Both scheduling batches use `frames/scheduling.json`. The [recordings and results](README.md#data) are separate from the [questions and labels](PROTOCOL.md#cases).

## Inspect a witness

The following two commands export the same ownership alignment under different evidence. The third inspects the original paired method on a role reversal. The fourth requests the same case with agreement required.

```sh
langc run synthesis-isolated.lang confirmed frames/ownership.json synthesis/questions/ownership-a.json synthesis/sentences/ownership-a.json synthesis/replies/ownership-a.json O11
langc run synthesis-isolated.lang confirmed frames/ownership.json synthesis/questions/ownership-a.json synthesis/sentences/ownership-a.json synthesis/replies/ownership-a.json O14
langc run synthesis.lang bundle frames/ownership.json synthesis/questions/ownership-a.json synthesis/replies/ownership-a.json O22
langc run synthesis-isolated.lang confirmed frames/ownership.json synthesis/questions/ownership-a.json synthesis/sentences/ownership-a.json synthesis/replies/ownership-a.json O22
```

The first three return JSON with `decision`, `checkedBy`, `errand` and `rzk`. Compare [O11](ownership-O11.json), [O14](ownership-O14.json) and [O22](false-transfer-O22.json). The last command should exit with code 3 and `unconfirmed-reading` on stderr. It should emit no proof.

For a three-person alignment and a partial transfer with a changed time window, compare [S11](scheduling-S11.json) and [S34](scheduling-S34.json).

```sh
langc run synthesis-isolated.lang confirmed frames/scheduling.json synthesis/questions/scheduling-a.json synthesis/sentences/scheduling-a.json synthesis/replies/scheduling-a.json S11
langc run synthesis-isolated.lang confirmed frames/scheduling.json synthesis/questions/scheduling-a.json synthesis/sentences/scheduling-a.json synthesis/replies/scheduling-a.json S34
```

Inspect the false transfer on S62 using the method that computes mention order and the map. Compare its [checked bundle](false-transfer-S62.json) with the agreement command, which should withhold the case with exit code 3.

```sh
langc run synthesis-names.lang bundle frames/scheduling.json synthesis/questions/scheduling-b.json synthesis/replies/scheduling-b.json S62
langc run synthesis-isolated.lang confirmed frames/scheduling.json synthesis/questions/scheduling-b.json synthesis/sentences/scheduling-b.json synthesis/replies/scheduling-b.json S62
```

## Record a new run

The [frozen protocol](PROTOCOL.md) fixes the case order, model and settings. For a new recording, follow the [live capture checks](../synthesis/REPLAY.md#tests-and-live-capture) first. Use `synthesis.lang capture` for pairs and `synthesis-isolated.lang capture` for isolated sentences, passing just the frame and question file. Keep new outputs in separate files and substitute them in the individual score commands. The batch verifier compares replayed scores with the published reports. New generations can vary even with fixed settings.
