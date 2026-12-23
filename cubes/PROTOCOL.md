# Comparing route proofs

This experiment measures the cost of checking the agreement of route comparisons. It uses the same synthetic records, registries, admission policy and role labels as the [branch experiment](../branches/README.md). No models run during measurement.

## Paired exports

For Q-A11, run the reference and cube exports on the same labeled bank and branching registry. Require equal decisions, source identifiers, ordered route evidence and transfer statements for both fields. Inspect the two adjacent triples per field. Save a self-contained receipt proof in each language.

Repeat on the [fixed seven-row networks](../branch-width.lang) with the Q-A10 source and query. The five layouts have 1, 2, 4, 8 and 8 complete paths. The last also has seven prefix shortcuts. Keep the existing comparisons to route zero, include every shortcut square and add one cube for each pair of consecutive alternatives. Expect 0, 0, 2, 6 and 6 cubes per field. The one- and two-path controls must produce identical proof text in both modes.

Only use programs returned by a successful dual check. Count the UTF-8 bytes in each decoded program string, including declarations and whitespace. Exclude JSON formatting, route metadata, checker progress and any extra newline printed by an extraction command. Report the original size, the extended size and the signed difference per field and checker. Compare the original sizes with the [published measurements](../branches/sizes.json). Treat checker failure, missing fields or incomparable inputs as errors.

## Counterexamples and controls

Replace a middle face with the face of a different route that reaches the same parcel. Also change a field boundary while leaving the route and its value at the source intact. Require type errors in both compilers. A parse error, timeout or missing executable fails this test.

Reverse the registry and the order of successors at each split. Check the full Q-A11 output for byte equality. Exercise the ordinary export and a case with no accepted supporting source. These checks test proof construction and reproducibility. The experiment makes no inference about accuracy on natural text.
