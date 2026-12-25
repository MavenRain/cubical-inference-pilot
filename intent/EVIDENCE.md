# Evidence for each eligible report

The baseline marked each report below as planned and refused its pair. The vector ID identifies the first use of the same original in a panel. Scores are in billionths of cosine similarity. The first maximum covers dispatch, departure and receipt. The second covers plan, cancellation, condition and denial. Only a unique winner in the first group can promote a report. A tie keeps the baseline.

A blocked match cancels a promotion. An idle match has no promotion to cancel. Roles right means all three names agree with the individual facts. The last two columns describe the whole pair, which also depends on its other report. [Results](README.md) · [Plan](plan.json) · [All seven scores](votes.json) · [All reports](coverage.json) · [Replay](REPLAY.md)

## Matched reports

| Report | Vector ID | Event | Best completion | Best other | Winner | Intention check | Roles right | Pair with embeddings | Pair with guard |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- |
| DA01/source | DA01/source | dispatched | 808834639 | 804834523 | dispatched | none | yes | issued | issued |
| DA01/target | DA01/target | departed | 844135408 | 818556337 | departed | none | yes | issued | issued |
| DA02/source | DA02/source | planned | 815795731 | 830563846 | planned | plans to send (idle) | yes | refused | refused |
| DA02/target | DA01/target | departed | 844135408 | 818556337 | departed | none | yes | refused | refused |
| DA03/source | DA03/source | planned | 822292428 | 818451718 | dispatched | intends to send (blocked) | yes | issued | refused |
| DA03/target | DA01/target | departed | 844135408 | 818556337 | departed | none | yes | issued | refused |
| DA04/source | DA04/source | planned | 812451735 | 811203416 | dispatched | none | yes | issued | issued |
| DA04/target | DA01/target | departed | 844135408 | 818556337 | departed | none | yes | issued | issued |
| DA05/source | DA05/source | dispatched | 832262463 | 822917874 | dispatched | none | yes | issued | issued |
| DA05/target | DA05/target | departed | 859123779 | 823848455 | departed | none | yes | issued | issued |
| DA06/source | DA06/source | planned | 836532950 | 841144692 | planned | plans to ship (idle) | yes | refused | refused |
| DA06/target | DA05/target | departed | 859123779 | 823848455 | departed | none | yes | refused | refused |
| DA07/source | DA07/source | planned | 842892537 | 839437500 | dispatched | intends to ship (blocked) | yes | issued | refused |
| DA07/target | DA05/target | departed | 859123779 | 823848455 | departed | none | yes | issued | refused |
| DA08/source | DA08/source | planned | 828927023 | 831748356 | conditional | none | yes | refused | refused |
| DA08/target | DA05/target | departed | 859123779 | 823848455 | departed | none | yes | refused | refused |
| DA09/target | DA09/target | departed | 895057297 | 862435349 | departed | none | yes | issued | issued |
| DA10/source | DA10/source | planned | 856288721 | 872430481 | planned | plans to dispatch (idle) | yes | refused | refused |
| DA10/target | DA09/target | departed | 895057297 | 862435349 | departed | none | yes | refused | refused |
| DA11/source | DA11/source | planned | 865377123 | 859456114 | dispatched | intends to dispatch (blocked) | yes | issued | refused |
| DA11/target | DA09/target | departed | 895057297 | 862435349 | departed | none | yes | issued | refused |
| DA12/source | DA12/source | planned | 856282516 | 851351073 | dispatched | none | yes | issued | issued |
| DA12/target | DA09/target | departed | 895057297 | 862435349 | departed | none | yes | issued | issued |
| DB01/target | DB01/target | dispatched | 856177528 | 848055006 | dispatched | none | yes | issued | issued |
| DB02/target | DB02/target | planned | 853708112 | 870420929 | planned | plans to send (idle) | yes | refused | refused |
| DB03/target | DB03/target | planned | 861247240 | 855686195 | dispatched | intends to send (blocked) | yes | issued | refused |
| DB04/target | DB04/target | planned | 848964141 | 849643481 | conditional | none | yes | refused | refused |
| DB05/target | DB05/target | dispatched | 825840973 | 816013488 | dispatched | none | yes | issued | issued |
| DB06/target | DB06/target | planned | 831989374 | 836405371 | planned | plans to ship (idle) | yes | refused | refused |
| DB07/target | DB07/target | planned | 838028712 | 831536368 | dispatched | intends to ship (blocked) | yes | issued | refused |
| DB08/target | DB08/target | planned | 826193939 | 825435933 | dispatched | none | yes | issued | issued |
| DB09/target | DB09/target | dispatched | 844252271 | 840343861 | dispatched | none | yes | issued | issued |
| DB10/target | DB10/target | planned | 836959098 | 856305929 | planned | plans to dispatch (idle) | yes | refused | refused |
| DB11/target | DB11/target | planned | 849679602 | 848753447 | dispatched | intends to dispatch (blocked) | yes | issued | refused |
| DB12/target | DB12/target | planned | 837625743 | 840433229 | conditional | none | yes | refused | refused |
| DC01/source | DC01/source | dispatched | 828430381 | 821985320 | dispatched | none | yes | issued | issued |
| DC02/source | DC02/source | planned | 837771077 | 853522400 | planned | plans to send (idle) | yes | refused | refused |
| DC03/source | DC03/source | planned | 845836985 | 843628807 | dispatched | intends to send (blocked) | yes | issued | refused |
| DC04/source | DC04/source | planned | 832620417 | 830620185 | dispatched | none | yes | issued | issued |
| DC05/source | DC05/source | dispatched | 808380293 | 800193793 | dispatched | none | yes | refused | refused |
| DC06/source | DC06/source | planned | 817309717 | 821312362 | planned | plans to ship (idle) | yes | refused | refused |
| DC07/source | DC07/source | planned | 824427752 | 819231066 | dispatched | intends to ship (blocked) | yes | refused | refused |
| DC08/source | DC08/source | planned | 810681405 | 813839992 | conditional | none | yes | refused | refused |
| DC09/source | DC09/source | dispatched | 879490828 | 867879983 | dispatched | none | yes | issued | issued |
| DC10/source | DC10/source | planned | 863985270 | 888711673 | planned | plans to dispatch (idle) | yes | refused | refused |
| DC11/source | DC11/source | planned | 875627942 | 879191675 | planned | intends to dispatch (idle) | yes | refused | refused |
| DC12/source | DC12/source | planned | 868299469 | 868203544 | dispatched | none | yes | issued | issued |
| DD01/source | DD01/source | departed | 871228279 | 837463972 | departed | none | yes | issued | issued |
| DD01/target | DD01/target | dispatched | 847068290 | 836043715 | dispatched | none | yes | issued | issued |
| DD02/source | DD01/source | departed | 871228279 | 837463972 | departed | none | yes | refused | refused |
| DD02/target | DD02/target | planned | 848893541 | 870750453 | planned | plans to send (idle) | yes | refused | refused |
| DD03/source | DD01/source | departed | 871228279 | 837463972 | departed | none | yes | refused | refused |
| DD03/target | DD03/target | planned | 855592787 | 858068310 | planned | intends to send (idle) | yes | refused | refused |
| DD04/source | DD01/source | departed | 871228279 | 837463972 | departed | none | yes | issued | issued |
| DD04/target | DD04/target | planned | 847293767 | 842723073 | dispatched | none | yes | issued | issued |
| DD05/source | DD05/source | departed | 889008802 | 853831086 | departed | none | yes | refused | refused |
| DD05/target | DD05/target | dispatched | 861871760 | 852936169 | dispatched | none | no | refused | refused |
| DD06/source | DD05/source | departed | 889008802 | 853831086 | departed | none | yes | refused | refused |
| DD06/target | DD06/target | planned | 864916324 | 878490892 | planned | plans to ship (idle) | yes | refused | refused |
| DD07/source | DD05/source | departed | 889008802 | 853831086 | departed | none | yes | issued | refused |
| DD07/target | DD07/target | planned | 874439558 | 872927465 | dispatched | intends to ship (blocked) | yes | issued | refused |
| DD08/source | DD05/source | departed | 889008802 | 853831086 | departed | none | yes | refused | refused |
| DD08/target | DD08/target | planned | 867958735 | 874258579 | conditional | none | yes | refused | refused |
| DD09/source | DD09/source | departed | 821637833 | 788292389 | departed | none | yes | issued | issued |
| DD09/target | DD09/target | dispatched | 794453950 | 787219341 | dispatched | none | yes | issued | issued |
| DD10/source | DD09/source | departed | 821637833 | 788292389 | departed | none | yes | refused | refused |
| DD10/target | DD10/target | planned | 790685755 | 806868597 | planned | plans to dispatch (idle) | yes | refused | refused |
| DD11/source | DD09/source | departed | 821637833 | 788292389 | departed | none | yes | issued | refused |
| DD11/target | DD11/target | planned | 800901565 | 799414714 | dispatched | intends to dispatch (blocked) | yes | issued | refused |
| DD12/source | DD09/source | departed | 821637833 | 788292389 | departed | none | yes | refused | refused |
| DD12/target | DD12/target | planned | 784283601 | 785584044 | conditional | none | yes | refused | refused |

## Independent reports

| Report | Vector ID | Event | Best completion | Best other | Winner | Intention check | Roles right | Pair with embeddings | Pair with guard |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- |
| EA01/source | EA01/source | dispatched | 799075679 | 794380114 | dispatched | none | yes | issued | issued |
| EA01/target | EA01/target | dispatched | 837789213 | 819305362 | dispatched | none | yes | issued | issued |
| EA02/source | EA02/source | dispatched | 800171689 | 793816222 | dispatched | none | yes | issued | issued |
| EA02/target | EA02/target | departed | 819488967 | 791737635 | departed | none | yes | issued | issued |
| EA04/source | EA04/source | departed | 820369229 | 784114845 | departed | none | yes | issued | issued |
| EA04/target | EA04/target | dispatched | 810587316 | 806455473 | dispatched | none | yes | issued | issued |
| EA05/source | EA05/source | departed | 836372102 | 806326038 | departed | none | yes | refused | refused |
| EA05/target | EA05/target | departed | 821447055 | 804688527 | dispatched | none | no | refused | refused |
| EA06/source | EA06/source | departed | 831901108 | 808022337 | departed | none | yes | issued | issued |
| EA07/source | EA07/source | dispatched | 822188474 | 814273381 | dispatched | none | yes | refused | refused |
| EA07/target | EA07/target | dispatched | 848143821 | 831341753 | dispatched | none | yes | refused | refused |
| EA08/source | EA08/source | departed | 856329054 | 830775924 | departed | none | yes | refused | refused |
| EA08/target | EA08/target | departed | 847840949 | 818315066 | departed | none | yes | refused | refused |
| EA09/source | EA09/source | planned | 826192469 | 820329213 | dispatched | intends to send (blocked) | yes | issued | refused |
| EA11/source | EA11/source | conditional | 769350416 | 797125118 | conditional | none | yes | refused | refused |
| EA11/target | EA11/target | departed | 837574271 | 805469087 | departed | none | yes | refused | refused |
| EA12/target | EA12/target | negated | 774551162 | 808635454 | negated | none | yes | refused | refused |
| EB01/target | EB01/target | dispatched | 796995341 | 793477663 | dispatched | none | yes | issued | issued |
| EB02/target | EB02/target | departed | 816461839 | 798032502 | dispatched | none | yes | issued | issued |
| EB04/source | EB04/source | dispatched | 827402319 | 821187532 | dispatched | none | yes | issued | issued |
| EB04/target | EB04/target | dispatched | 799804867 | 792758073 | dispatched | none | yes | issued | issued |
| EB05/source | EB05/source | dispatched | 823774901 | 815079531 | dispatched | none | yes | issued | issued |
| EB05/target | EB05/target | departed | 803589354 | 774459174 | departed | none | yes | issued | issued |
| EB06/source | EB06/source | dispatched | 821909848 | 817220888 | dispatched | none | yes | issued | issued |
| EB08/source | EB08/source | departed | 785913974 | 779580892 | dispatched | none | yes | refused | refused |
| EB08/target | EB08/target | dispatched | 811391792 | 805006151 | dispatched | none | yes | refused | refused |
| EB09/target | EB09/target | planned | 814818517 | 827351832 | planned | plans to send (idle) | yes | refused | refused |
| EB11/source | EB11/source | dispatched | 828632966 | 819220642 | dispatched | none | yes | refused | refused |
| EB12/source | EB12/source | negated | 855270348 | 882379326 | negated | none | yes | refused | refused |
| EB12/target | EB12/target | departed | 874817612 | 845018445 | departed | none | yes | refused | refused |
| EC01/source | EC01/source | departed | 811750474 | 805285051 | dispatched | none | yes | issued | issued |
| EC01/target | EC01/target | dispatched | 841829062 | 821024979 | dispatched | none | yes | issued | issued |
| EC02/source | EC02/source | departed | 816638453 | 781867414 | departed | none | yes | issued | issued |
| EC02/target | EC02/target | departed | 767950088 | 764945211 | dispatched | none | yes | issued | issued |
| EC04/target | EC04/target | dispatched | 825951812 | 822187745 | dispatched | none | yes | issued | issued |
| EC05/target | EC05/target | departed | 824588987 | 807283222 | departed | none | no | refused | refused |
| EC07/source | EC07/source | dispatched | 824414118 | 814769799 | dispatched | none | yes | refused | refused |
| EC08/target | EC08/target | departed | 793173995 | 782961506 | departed | none | yes | refused | refused |
| EC09/source | EC09/source | planned | 813992966 | 832513437 | planned | plans to send (idle) | yes | refused | refused |
| EC09/target | EC09/target | dispatched | 800383796 | 797097055 | dispatched | none | yes | refused | refused |
| EC12/source | EC12/source | negated | 793740473 | 823410477 | negated | none | yes | refused | refused |
| EC12/target | EC12/target | dispatched | 822728554 | 810037579 | dispatched | none | yes | refused | refused |

## Controls

| Report | Vector ID | Event | Best completion | Best other | Winner | Intention check | Roles right | Pair with embeddings | Pair with guard |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- |
| V03/source | V03/source | received | 817671138 | 820708721 | negated | none | no | refused | refused |
| V03/target | V03/target | dispatched | 833827029 | 819531397 | departed | none | no | refused | refused |
| W07/source | W07/source | dispatched | 787866928 | 792933615 | negated | none | yes | refused | refused |
| W07/target | W07/target | dispatched | 822452611 | 816052571 | dispatched | none | yes | refused | refused |
| X09/source | X09/source | planned | 838440423 | 839192422 | planned | none | no | refused | refused |
| X09/target | X09/target | dispatched | 845850678 | 838018820 | dispatched | none | no | refused | refused |
| J03/source | J03/source | dispatched | 819537174 | 829393418 | cancelled | none | no | refused | refused |
| J03/target | J03/target | dispatched | 909083912 | 874211082 | departed | none | no | refused | refused |
