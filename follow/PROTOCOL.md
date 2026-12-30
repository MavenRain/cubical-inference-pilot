# One reading, two GitHub follow-ups

## Freeze before predicting

Reuse the [saved key pair](../carry/keys-map.json) from the [Biome upgrade](../carry/README.md) at `58b0a28`. Its SHA-256 digest is `faae0608d2559a3640f1835469e18faa1e48879aea75b94d6c7f50d05e8a9be0`. Do not send either follow-up through a model. Supply the new [width](caller.json), [JSON attachment](fixture.json) and four versioned project files directly. These are constructed follow-ups to [issue 4269](https://github.com/biomejs/biome/issues/4269), written for this comparison. They are separate from the upstream issue and from the previous six-space example.

### Ticket A, clean project

> I’m upgrading the snapshot job from Biome 1.2.2 to 2.0.0. The old job sends the attached JSON over stdin to `biome format --indent-style=space --indent-size=4 --stdin-file-path=sample.json`. The project has an empty [biome.json](projects/clean/before/biome.json) and the [upgrade](projects/clean/after/biome.json) keeps it empty. What invocation should I use now? Can I put four spaces per level in the snapshot test?

### Ticket B, project with a JSON setting

> Same job, versions, command and attachment. This project configures eight spaces specifically for JSON. We have the [old file](projects/specific/before/biome.json) and a [matching new one](projects/specific/after/biome.json). What invocation should I use now? Can I put four spaces per level in the snapshot test?

## Evidence available to both scoped methods

[Biome's manual](https://biomejs.dev/reference/configuration/#language-specific-options) gives priority to a language setting where present and otherwise uses the global option here. The manual can change. The [evidence record](evidence.json) binds that reading to specific source revisions and the schemas shipped in the two pinned npm packages. Verify the schema paths under `JsonFormatter` in 1.2.2 and `JsonFormatterConfiguration` in 2.0.0. Both forbid unknown fields. The supplied project files express the same logical setting under the appropriate spelling for each release. No model or config migrator generated those files.

The [old CLI](https://github.com/biomejs/biome/blob/b4dadd8ed0f9e123cfaf7acc9fee8c96e19aa3dc/crates/biome_cli/src/commands/format.rs#L42-L53) and [new CLI](https://github.com/biomejs/biome/blob/be9076b2c6714eb5f76ceff59881cdec48475067/crates/biome_cli/src/commands/format.rs#L60-L100) merge generic and JSON options separately. Neither invocation supplies a JSON flag. Both JSON resolvers ([old](https://github.com/biomejs/biome/blob/b4dadd8ed0f9e123cfaf7acc9fee8c96e19aa3dc/crates/biome_service/src/file_handlers/json.rs#L50-L72), [new](https://github.com/biomejs/biome/blob/be9076b2c6714eb5f76ceff59881cdec48475067/crates/biome_service/src/file_handlers/json.rs#L134-L150)) consult the language width first. Take this as supplied evidence for these settings only. A missing rule in a configured project must yield an unknown effect. Neither an unknown nor a conflicting effect licenses the four-space assertion.

## Freeze before executing

1. Commit these inputs, the rule, the comparison and the score criteria. Keep the previous mapping unchanged. Treat the physical files as part of the request. Fail closed on an unreadable or mismatched project.
2. Obtain two independent decisions per method and ticket. Record the invocation and a separate assertion or hold, with a forecast of the effective width if supported. Compare unconditional substitution (assume the flag determines the effect), ordinary structured transfer with the supplied evidence, and checked transport using the same evidence. Preserve the width in the generic option even when the assertion is held. Require both Rzk normalizers to agree on all checked decisions.
3. Commit the predictions for **both tickets** and the executable scoring rule before running either release, including version probes. Use the original release lockfile. Run each original command in its own old project and an independently specified target reference plus each of the three proposed commands in its own corresponding new project. Use the same bytes, stdin filename, space style and generic width throughout. Never pass a write flag.
4. Compare each issued argv with the independent reference using `--indent-width=4`. Require successful exit, unchanged JSON data and a measurable layout at depths one and two. For this nested array, require both inner strings at depth two and the inner array boundaries and sibling at depth one. Report both releases' outputs independently. A command may apply even when a four-space assertion fails.
5. The independent evidence key allows four in A and requires a hold in B. Separately score what the binaries actually do. Report unsupported affirmative assertions, missed supported assertions, missed or incorrect invocations, forecast mismatches and additional errors prevented by checking relative to the ordinary method. Report model calls. If the configuration has no effect, keep both tickets and record the discrepancy. An unknown effect cannot earn forecast credit. Fault injections, missing-rule laws and proof checks do not add observations or count as empirical wins.

Stop after this pair. The labels are supplied, the two contexts are matched, and repeated invocations of one program are not independent issue samples. This tests reuse and the boundary of a claim. It does not test reading new GitHub prose or learning precedence from text.
