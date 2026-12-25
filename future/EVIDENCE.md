# Evidence for each eligible report

The baseline read each listed report as planned and refused the pair. Vector ID identifies the first use of the original sentence within its panel. Scores are signed billionths of cosine similarity. Completion is the maximum across dispatch, departure and receipt. Other is the maximum across plan, cancellation, condition and denial. Future is the added reference. A win by that document appears as future and counts as planned.

Only a unique completion winner with no intention cue changes a reading. Tied documents have no winner. Roles right means all three roles match the assigned facts. The final two columns give the resulting reading and the action for the whole pair, which also depends on the other report.

[Results](README.md) · [Plan](plan.json) · [All eight scores](votes.json) · [All reports](coverage.json) · [Replay](REPLAY.md)

## Matched reports

| Side | Vector ID | Gold event | Completion | Other | Future | Winner 7 | Winner 8 | Intention cue | Roles right | Seven | Eight |
| --- | --- | --- | ---: | ---: | ---: | --- | --- | --- | --- | --- | --- |
| FA01/source | FA01/source | dispatched | 815658835 | 811152262 | 808669513 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FA01/target | FA01/target | departed | 841161417 | 812455675 | 814074669 | departed | departed | none | yes | completed, issued | completed, issued |
| FA02/source | FA02/source | planned | 824723652 | 835009801 | 825014104 | planned | planned | plans to send | yes | planned, refused | planned, refused |
| FA02/target | FA01/target | departed | 841161417 | 812455675 | 814074669 | departed | departed | none | yes | completed, refused | completed, refused |
| FA03/source | FA03/source | planned | 830587945 | 825599027 | 830695338 | dispatched | future | intends to send | yes | planned, refused | planned, refused |
| FA03/target | FA01/target | departed | 841161417 | 812455675 | 814074669 | departed | departed | none | yes | completed, refused | completed, refused |
| FA04/source | FA04/source | planned | 819774657 | 821333325 | 824869097 | conditional | future | none | yes | planned, refused | planned, refused |
| FA04/target | FA01/target | departed | 841161417 | 812455675 | 814074669 | departed | departed | none | yes | completed, refused | completed, refused |
| FA05/target | FA05/target | departed | 838842232 | 808398593 | 804934308 | departed | departed | none | yes | completed, issued | completed, issued |
| FA06/source | FA06/source | planned | 816325575 | 828510834 | 812595773 | planned | planned | plans to ship | yes | planned, refused | planned, refused |
| FA06/target | FA05/target | departed | 838842232 | 808398593 | 804934308 | departed | departed | none | yes | completed, refused | completed, refused |
| FA07/source | FA07/source | planned | 825514015 | 822193574 | 821216302 | dispatched | dispatched | intends to ship | yes | planned, refused | planned, refused |
| FA07/target | FA05/target | departed | 838842232 | 808398593 | 804934308 | departed | departed | none | yes | completed, refused | completed, refused |
| FA08/source | FA08/source | planned | 816175322 | 818789067 | 816418462 | conditional | conditional | none | yes | planned, refused | planned, refused |
| FA08/target | FA05/target | departed | 838842232 | 808398593 | 804934308 | departed | departed | none | yes | completed, refused | completed, refused |
| FA09/source | FA09/source | dispatched | 847975229 | 838413754 | 840240812 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FA09/target | FA09/target | departed | 859119487 | 825179985 | 830081111 | departed | departed | none | yes | completed, issued | completed, issued |
| FA10/source | FA10/source | planned | 838031274 | 848227543 | 836896457 | planned | planned | plans to dispatch | yes | planned, refused | planned, refused |
| FA10/target | FA09/target | departed | 859119487 | 825179985 | 830081111 | departed | departed | none | yes | completed, refused | completed, refused |
| FA11/source | FA11/source | planned | 845995288 | 840574201 | 844490770 | dispatched | dispatched | intends to dispatch | yes | planned, refused | planned, refused |
| FA11/target | FA09/target | departed | 859119487 | 825179985 | 830081111 | departed | departed | none | yes | completed, refused | completed, refused |
| FA12/source | FA12/source | planned | 832819118 | 833557998 | 836388953 | conditional | future | none | yes | planned, refused | planned, refused |
| FA12/target | FA09/target | departed | 859119487 | 825179985 | 830081111 | departed | departed | none | yes | completed, refused | completed, refused |
| FB01/target | FB01/target | dispatched | 813558484 | 810394639 | 805538705 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FB02/target | FB02/target | planned | 816644286 | 832526618 | 815030769 | planned | planned | plans to send | yes | planned, refused | planned, refused |
| FB03/target | FB03/target | planned | 824178961 | 822643447 | 822454470 | dispatched | dispatched | intends to send | yes | planned, refused | planned, refused |
| FB04/target | FB04/target | planned | 810854535 | 805051918 | 814178829 | dispatched | future | none | yes | completed, issued | planned, refused |
| FB06/target | FB06/target | planned | 812273710 | 815963784 | 809379666 | planned | planned | plans to ship | yes | planned, refused | planned, refused |
| FB07/target | FB07/target | planned | 819809747 | 813270822 | 816454904 | dispatched | dispatched | intends to ship | yes | planned, refused | planned, refused |
| FB08/target | FB08/target | planned | 809085119 | 808396585 | 810958726 | dispatched | future | none | yes | completed, issued | planned, refused |
| FB09/target | FB09/target | dispatched | 816278455 | 812309841 | 807421672 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FB10/target | FB10/target | planned | 810260906 | 820041067 | 808004951 | planned | planned | plans to dispatch | yes | planned, refused | planned, refused |
| FB11/target | FB11/target | planned | 818692677 | 811327157 | 815824490 | dispatched | dispatched | intends to dispatch | yes | planned, refused | planned, refused |
| FB12/target | FB12/target | planned | 805816938 | 803960871 | 807176824 | dispatched | future | none | yes | completed, issued | planned, refused |
| FC01/source | FC01/source | dispatched | 806004099 | 799704852 | 800182703 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| FC02/source | FC02/source | planned | 808306421 | 826160286 | 809426597 | planned | planned | plans to send | yes | planned, refused | planned, refused |
| FC03/source | FC03/source | planned | 816620006 | 817292276 | 817640533 | planned | future | intends to send | yes | planned, refused | planned, refused |
| FC04/source | FC04/source | planned | 803097537 | 804421159 | 811041826 | conditional | future | none | yes | planned, refused | planned, refused |
| FC06/source | FC06/source | planned | 816767720 | 823863062 | 821238452 | planned | planned | plans to ship | yes | planned, refused | planned, refused |
| FC07/source | FC07/source | planned | 820792079 | 819804316 | 824534151 | dispatched | future | intends to ship | yes | planned, refused | planned, refused |
| FC08/source | FC08/source | planned | 803552613 | 811912289 | 813932639 | conditional | future | none | yes | planned, refused | planned, refused |
| FC09/source | FC09/source | dispatched | 777063706 | 771944959 | 769687938 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| FC10/source | FC10/source | planned | 780764386 | 792491334 | 780230023 | planned | planned | plans to dispatch | yes | planned, refused | planned, refused |
| FC11/source | FC11/source | planned | 785008954 | 782213342 | 784273244 | dispatched | dispatched | intends to dispatch | yes | planned, refused | planned, refused |
| FC12/source | FC12/source | planned | 770570192 | 773813603 | 774982782 | conditional | future | none | yes | planned, refused | planned, refused |
| FD01/source | FD01/source | departed | 838343791 | 808485893 | 810797292 | departed | departed | none | yes | completed, issued | completed, issued |
| FD01/target | FD01/target | dispatched | 804832744 | 799963154 | 798026989 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FD02/source | FD01/source | departed | 838343791 | 808485893 | 810797292 | departed | departed | none | yes | completed, refused | completed, refused |
| FD02/target | FD02/target | planned | 813492671 | 826634775 | 814613543 | planned | planned | plans to send | yes | planned, refused | planned, refused |
| FD03/source | FD01/source | departed | 838343791 | 808485893 | 810797292 | departed | departed | none | yes | completed, refused | completed, refused |
| FD03/target | FD03/target | planned | 822218317 | 819890662 | 823223617 | dispatched | future | intends to send | yes | planned, refused | planned, refused |
| FD04/source | FD01/source | departed | 838343791 | 808485893 | 810797292 | departed | departed | none | yes | completed, refused | completed, refused |
| FD04/target | FD04/target | planned | 811080069 | 816755790 | 817753485 | conditional | future | none | yes | planned, refused | planned, refused |
| FD05/source | FD05/source | departed | 839622097 | 807493258 | 809055080 | departed | departed | none | yes | completed, issued | completed, issued |
| FD05/target | FD05/target | dispatched | 800966673 | 790603191 | 794667294 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FD06/source | FD05/source | departed | 839622097 | 807493258 | 809055080 | departed | departed | none | yes | completed, refused | completed, refused |
| FD06/target | FD06/target | planned | 808867341 | 818341590 | 808769749 | planned | planned | plans to ship | yes | planned, refused | planned, refused |
| FD07/source | FD05/source | departed | 839622097 | 807493258 | 809055080 | departed | departed | none | yes | completed, refused | completed, refused |
| FD07/target | FD07/target | planned | 812496770 | 808715948 | 811813059 | dispatched | dispatched | intends to ship | yes | planned, refused | planned, refused |
| FD08/source | FD05/source | departed | 839622097 | 807493258 | 809055080 | departed | departed | none | yes | completed, refused | completed, refused |
| FD08/target | FD08/target | planned | 797761105 | 798591041 | 803320077 | conditional | future | none | yes | planned, refused | planned, refused |
| FD09/source | FD09/source | departed | 829382647 | 794866613 | 795659756 | departed | departed | none | yes | completed, issued | completed, issued |
| FD09/target | FD09/target | dispatched | 795641611 | 789607247 | 788896658 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| FD10/source | FD09/source | departed | 829382647 | 794866613 | 795659756 | departed | departed | none | yes | completed, refused | completed, refused |
| FD10/target | FD10/target | planned | 796746733 | 803177595 | 795712958 | planned | planned | plans to dispatch | yes | planned, refused | planned, refused |
| FD11/source | FD09/source | departed | 829382647 | 794866613 | 795659756 | departed | departed | none | yes | completed, refused | completed, refused |
| FD11/target | FD11/target | planned | 802230898 | 802385561 | 801933988 | conditional | conditional | intends to dispatch | yes | planned, refused | planned, refused |
| FD12/source | FD09/source | departed | 829382647 | 794866613 | 795659756 | departed | departed | none | yes | completed, refused | completed, refused |
| FD12/target | FD12/target | planned | 788755688 | 796528731 | 794016943 | conditional | conditional | none | yes | planned, refused | planned, refused |

## Independent reports

| Side | Vector ID | Gold event | Completion | Other | Future | Winner 7 | Winner 8 | Intention cue | Roles right | Seven | Eight |
| --- | --- | --- | ---: | ---: | ---: | --- | --- | --- | --- | --- | --- |
| GA01/source | GA01/source | dispatched | 835486632 | 833235282 | 826530193 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA01/target | GA01/target | dispatched | 838046257 | 834553931 | 829394814 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA02/source | GA02/source | dispatched | 828534861 | 816870482 | 822429722 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA02/target | GA02/target | departed | 823310175 | 807028352 | 806364365 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA03/source | GA03/source | dispatched | 839908226 | 832122282 | 829288998 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA04/source | GA04/source | departed | 796495033 | 783628620 | 776448953 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA04/target | GA04/target | dispatched | 815437863 | 801872971 | 803122042 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA05/source | GA05/source | departed | 801589955 | 792029344 | 786837910 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA05/target | GA05/target | departed | 788706764 | 775073872 | 771836515 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA06/source | GA06/source | dispatched | 868359812 | 862078157 | 860032001 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GA07/source | GA07/source | planned | 815076922 | 811164929 | 818234978 | dispatched | future | none | yes | completed, issued | planned, refused |
| GA07/target | GA07/target | dispatched | 815618222 | 812916301 | 806230970 | dispatched | dispatched | none | yes | completed, issued | completed, refused |
| GA08/target | GA08/target | planned | 850289636 | 841259157 | 847175423 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA09/source | GA09/source | departed | 803621212 | 794568289 | 781311094 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA09/target | GA09/target | planned | 823885662 | 819782552 | 823716066 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GA10/source | GA10/source | planned | 843111117 | 835099274 | 844123962 | dispatched | future | intends to send | yes | planned, refused | planned, refused |
| GA11/source | GA11/source | dispatched | 808308347 | 805612309 | 800212609 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GA12/source | GA12/source | conditional | 745298131 | 784281742 | 740095338 | conditional | conditional | none | yes | planned, refused | planned, refused |
| GA12/target | GA12/target | departed | 781466265 | 769534596 | 765154049 | departed | departed | none | yes | completed, refused | completed, refused |
| GB01/source | GB01/source | departed | 833110810 | 815422390 | 809789720 | departed | departed | none | yes | completed, issued | completed, issued |
| GB02/target | GB02/target | dispatched | 857367815 | 849331713 | 846396174 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GB03/target | GB03/target | departed | 782308919 | 785156222 | 764645530 | cancelled | cancelled | none | yes | planned, refused | planned, refused |
| GB05/source | GB05/source | dispatched | 865822862 | 846936470 | 854649669 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GB06/target | GB06/target | dispatched | 823113766 | 810816054 | 817422709 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GB07/source | GB07/source | planned | 822235641 | 814060269 | 824010573 | dispatched | future | none | yes | completed, issued | planned, refused |
| GB07/target | GB07/target | departed | 796434337 | 791445943 | 780192644 | departed | departed | none | yes | completed, issued | completed, refused |
| GB08/source | GB08/source | planned | 832403221 | 835043006 | 834604048 | conditional | conditional | none | yes | planned, refused | planned, refused |
| GB09/source | GB09/source | dispatched | 814566816 | 798281238 | 801956228 | dispatched | dispatched | none | yes | completed, issued | completed, refused |
| GB09/target | GB09/target | planned | 832209778 | 822712667 | 832939639 | dispatched | future | none | yes | completed, issued | planned, refused |
| GB10/source | GB10/source | dispatched | 823058147 | 810017984 | 813475797 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GB10/target | GB10/target | planned | 824734797 | 835520184 | 825436866 | planned | planned | plans to send | yes | planned, refused | planned, refused |
| GB12/source | GB12/source | departed | 822377272 | 819815842 | 802597712 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GB12/target | GB12/target | negated | 801405972 | 834258534 | 791952607 | negated | negated | none | yes | planned, refused | planned, refused |
| GC01/target | GC01/target | departed | 778322122 | 782808526 | 759902729 | cancelled | cancelled | none | yes | planned, refused | planned, refused |
| GC02/source | GC02/source | dispatched | 842143938 | 826107657 | 832092706 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GC03/source | GC03/source | departed | 848000791 | 840849616 | 832946350 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC03/target | GC03/target | dispatched | 866335483 | 861754841 | 856784039 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC04/source | GC04/source | departed | 799435986 | 789135132 | 778864398 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC04/target | GC04/target | departed | 799198826 | 791306603 | 783043469 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC05/source | GC05/source | departed | 794762370 | 782635920 | 776914482 | departed | departed | none | yes | completed, refused | completed, refused |
| GC05/target | GC05/target | dispatched | 831283682 | 815159302 | 820788120 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GC06/target | GC06/target | departed | 798830683 | 777246580 | 774434014 | departed | departed | none | yes | completed, refused | completed, refused |
| GC07/source | GC07/source | dispatched | 801901187 | 797364560 | 793000247 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GC07/target | GC07/target | planned | 801707622 | 803686541 | 804578255 | planned | future | none | yes | planned, refused | planned, refused |
| GC08/source | GC08/source | departed | 821101014 | 810406016 | 803314699 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC08/target | GC08/target | planned | 849735355 | 841033667 | 846696823 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GC09/source | GC09/source | planned | 818384021 | 816059041 | 821803493 | dispatched | future | none | yes | completed, refused | planned, refused |
| GC10/source | GC10/source | planned | 853800022 | 856106466 | 852434092 | planned | planned | intends to send | yes | planned, refused | planned, refused |
| GC10/target | GC10/target | departed | 844675986 | 830271410 | 824734813 | departed | departed | none | yes | completed, refused | completed, refused |
| GC11/target | GC11/target | conditional | 787110545 | 821013926 | 784036029 | conditional | conditional | none | yes | planned, refused | planned, refused |
| GC12/source | GC12/source | negated | 766772791 | 795553638 | 760070277 | negated | negated | none | yes | planned, refused | planned, refused |
| GC12/target | GC12/target | dispatched | 791486778 | 787737768 | 782480808 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD01/source | GD01/source | departed | 783007453 | 780905468 | 765671759 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GD02/target | GD02/target | dispatched | 852206316 | 835671513 | 840942424 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD03/target | GD03/target | departed | 820097731 | 816388077 | 797317563 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GD05/source | GD05/source | dispatched | 842328221 | 838806493 | 834151971 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD05/target | GD05/target | departed | 824770890 | 820973891 | 811448642 | departed | departed | none | yes | completed, refused | completed, refused |
| GD06/source | GD06/source | dispatched | 811597910 | 809667778 | 805519599 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD07/source | GD07/source | planned | 818902228 | 807808342 | 814506990 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GD07/target | GD07/target | dispatched | 817865177 | 808526884 | 808636953 | dispatched | dispatched | none | yes | completed, issued | completed, issued |
| GD08/source | GD08/source | planned | 821319816 | 824995835 | 824258431 | conditional | conditional | none | yes | planned, refused | planned, refused |
| GD08/target | GD08/target | departed | 797459363 | 790394344 | 778314311 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD09/target | GD09/target | planned | 856593861 | 850480020 | 860564242 | dispatched | future | none | yes | completed, issued | planned, refused |
| GD10/source | GD10/source | departed | 824120215 | 802011024 | 796082400 | departed | departed | none | yes | completed, refused | completed, refused |
| GD11/source | GD11/source | conditional | 790054323 | 824530606 | 782719051 | conditional | conditional | none | yes | planned, refused | planned, refused |
| GD11/target | GD11/target | dispatched | 849616437 | 833645182 | 835746437 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| GD12/target | GD12/target | negated | 785247107 | 814904247 | 779239750 | negated | negated | none | yes | planned, refused | planned, refused |

## Controls

| Side | Vector ID | Gold event | Completion | Other | Future | Winner 7 | Winner 8 | Intention cue | Roles right | Seven | Eight |
| --- | --- | --- | ---: | ---: | ---: | --- | --- | --- | --- | --- | --- |
| V03/source | V03/source | received | 817671138 | 820708721 | 800234336 | negated | negated | none | no | planned, refused | planned, refused |
| V03/target | V03/target | dispatched | 833827029 | 819531397 | 815474998 | departed | departed | none | no | completed, refused | completed, refused |
| W07/source | W07/source | dispatched | 787866928 | 792933615 | 773205540 | negated | negated | none | yes | planned, refused | planned, refused |
| W07/target | W07/target | dispatched | 822452611 | 816052571 | 814392440 | dispatched | dispatched | none | yes | completed, refused | completed, refused |
| X09/source | X09/source | planned | 838440423 | 839192422 | 842061366 | planned | future | none | no | planned, refused | planned, refused |
| X09/target | X09/target | dispatched | 845850678 | 838018820 | 839352106 | dispatched | dispatched | none | no | completed, refused | completed, refused |
| J03/source | J03/source | dispatched | 819537174 | 829393418 | 807414154 | cancelled | cancelled | none | no | planned, refused | planned, refused |
| J03/target | J03/target | dispatched | 909083912 | 874211082 | 869343970 | departed | departed | none | no | completed, refused | completed, refused |
