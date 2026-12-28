# Preview cache changes after upgrading the sync client

Synthetic GitHub issue. No external report or real user data.

## Report

Our migration rewrites `preview.flag` as `render.flag`. A preview
sometimes gets rebuilt after upgrading, even with an unchanged file.
The release and compatibility builds use the same key names. On one
build the switch controls reuse, and on the other it controls bypass.
The exporter omitted the build label. Which setting in the new file
will reproduce the old behavior?

## Maintainer's run notes

We checked both old settings in each run and recorded which new
setting reproduced the same behavior.

| Run | Old false needs | Old true needs |
| --- | --- | --- |
| ash | false | true |
| bay | true | false |
| cedar | false | true |
| dune | true | false |

These are separate logs. A history says which logs remain plausible
for an upgrade. Several histories can remain possible when the report
has more than one reading. Please keep an empty history visible. It
means that reading has no usable log.

For the controlled comparison, history 0 has no log, 1 has ash, 2 has
bay, 3 has ash and bay, 4 has ash and cedar, and 5 has bay and dune.
The experiment varies which of these histories survive.
