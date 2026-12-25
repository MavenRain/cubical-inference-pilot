# Writing review

The [first snapshot](https://github.com/MavenRain/cubical-inference-pilot/tree/6e5cf7a581f4bebfa1d3d54a814af5e259b91ead/contrast) fixed the [facts and assignments](assignments.json), [brief](AUTHORSHIP.md), [references](anchors.json) and [test protocol](PROTOCOL.md) before writing.

A new GPT-6.1-sol writing agent received the brief and individual numbered facts in a fresh context. The agent had no conversation history, pair map, previous examples, decision rules, references or model outputs in its writing material. The [first submission](wording.json) contains all 144 reports, tickets 101 through 244. Its SHA-256 is `aecf5153fe92a17ea57a633e2bbb00ac35656904830c2297a445fe1aa4fe55a1`.

I read all 144 sentences against their tickets before testing extraction or scoring. Each preserved the incident, item and three named roles. For example, I read “Usha has set off with Brad's cable for Clara.” as a departure with Brad as sender, Usha as courier and Clara as recipient. I counted an item delivered to a named recipient as received. These interpretations use the roles in the writing brief. A possessive alone can be ambiguous outside that setting.

There was one submission, no corrections, no rewrites and no exclusions. The [validation record](validation.json) and [design audit](design.json) retain all 72 pairs. None of the 144 sentences repeat verbatim within this set or among 888 earlier sentences. Different wording can still use familiar sentence patterns.

The fresh set includes 36 same-role completions, 12 swaps and 24 pairs with one uncompleted side. Each of the seven event counts matches across source and target. All six mention movements occur among the 36 positives. The five historical pairs are scored separately. This is one synthetic writer, with the event labels supplied to the writer and withheld from the reader.
