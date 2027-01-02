# Research archive

The full experiments remain in Git history. The compact branch keeps one real GitHub issue and its executable proof. It has no dependency on a second checkout.

| Snapshot | Contents | Root entries | Tracked files |
| --- | --- | ---: | ---: |
| [Previous default branch](https://github.com/MavenRain/cubical-inference-pilot/blob/c90c63a2f315a0e8c23e9726b1c43e99a2cd6881/README.md) at `c90c63a` | Work through the GitHub retrieval comparison | 1,212 | 2,849 |
| [Full public pilot](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/README.md) at `8d56483` | All of the above plus the frozen reader, executable upgrades and catalog | 1,523 | 3,668 |

Most clutter came from keeping each experiment's modules and laws beside every other experiment at the repository root. The old default branch had 1,128 top-level `.lang` files, including 348 ending in `-laws.lang`. Many replay commands also rely on relative filenames and pinned input hashes. Opening the original revision preserves those assumptions.

## Reproduce an earlier experiment

From the root of a full clone, with a new destination beside it, run

```text
git worktree add --detach ../cubical-experiments 8d564838ecdeb5ebc790da93674823cede97084b
```

Use the [original instructions](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/README.md#try-it-offline) in that directory. For the exact previous default branch, substitute `c90c63a2f315a0e8c23e9726b1c43e99a2cd6881`. A shallow clone may need more history. The links below also open the archived files directly.

| Research question | Starting points |
| --- | --- |
| What do the cubical constructions establish? | [Guide](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/GUIDE.md), [field transfer](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/frames/README.md), [automatic synthesis](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/synthesis/README.md), [coherence](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/pentagons/README.md) |
| Which stages use a model? | [Cross-domain tests](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/domains/README.md), [ranking](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/ranking/README.md), [external fixed network](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/neural/README.md) |
| What goes wrong on GitHub tickets? | [Initial tickets](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/tickets/README.md), [supplied evidence](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/reuse/README.md), [frozen readings](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/notes/README.md), [fresh reports](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/fresh/README.md) |
| Can we test the result in actual software? | [Prettier parsing](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/real-issue/README.md), [Ruff](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/option-map/README.md), [Prettier logging](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/logging/README.md), [Biome](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/carry/README.md), [follow-ups](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/follow/README.md), [catalog](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/catalog/README.md) |

For the full sequence and decisions, see the [archived roadmap](https://github.com/MavenRain/cubical-inference-pilot/blob/8d564838ecdeb5ebc790da93674823cede97084b/ROADMAP.md). In the current [pilot](pilot/), the six issue modules, their six law files, the Rzk sources and the frozen data come from that revision. The supporting Errand files retain just the helper definitions the example uses.
