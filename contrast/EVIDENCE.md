# Evidence for every embedding decision

The baseline labeled each report below `planned` and refused its pair. The two score columns show the maximum for dispatch, departure or receipt and the maximum for the four remaining references. Scores are in billionths of cosine similarity. A tie for first place among any of the seven leaves the reading unchanged.

“Roles right” means all three proposed names match the event key for that report. “Pair after” is the circuit decision after considering both reports. CD09 and CF09 issued transfers despite a mistaken status. [Results](README.md) · [All seven scores and masked text](votes.json) · [All reports including skips](coverage.json) · [Replay](REPLAY.md)

## Fresh reports

| Report | Actual event | Best completion | Best other | Winner | Status after | Roles right | Pair after |
| --- | --- | ---: | ---: | --- | --- | --- | --- |
| CA01/source | dispatched | 832498975 | 828504360 | dispatched | completed | yes | issued |
| CA01/target | departed | 832556050 | 815931515 | departed | completed | yes | issued |
| CA02/source | dispatched | 809834986 | 808228246 | dispatched | completed | yes | issued |
| CA03/source | departed | 820009856 | 801710684 | dispatched | completed | yes | issued |
| CA03/target | dispatched | 836292863 | 827165419 | dispatched | completed | yes | issued |
| CA04/source | departed | 861282858 | 832772735 | departed | completed | yes | issued |
| CA05/target | dispatched | 836638509 | 829191697 | dispatched | completed | yes | issued |
| CA06/target | departed | 844224114 | 826012786 | dispatched | completed | yes | issued |
| CA07/source | dispatched | 882387206 | 859711657 | dispatched | completed | yes | refused |
| CA07/target | dispatched | 896518305 | 875138497 | dispatched | completed | yes | refused |
| CA08/source | departed | 826658005 | 788561577 | departed | completed | yes | refused |
| CA09/source | planned | 887205149 | 902905632 | planned | planned | yes | refused |
| CA09/target | dispatched | 879818934 | 869898888 | dispatched | completed | yes | refused |
| CA10/target | conditional | 736774092 | 763660424 | conditional | planned | yes | refused |
| CA11/target | departed | 805864861 | 787142023 | departed | completed | yes | refused |
| CA12/target | negated | 791825102 | 822580232 | negated | planned | yes | refused |
| CB01/source | dispatched | 852321496 | 840551935 | dispatched | completed | yes | issued |
| CB01/target | dispatched | 866961993 | 850928909 | dispatched | completed | yes | issued |
| CB02/source | dispatched | 827246155 | 814625379 | dispatched | completed | yes | issued |
| CB03/source | departed | 829243267 | 822884361 | dispatched | completed | yes | issued |
| CB03/target | departed | 860034548 | 838514987 | departed | completed | yes | issued |
| CB04/source | departed | 877279955 | 852797199 | departed | completed | yes | issued |
| CB06/target | departed | 833219397 | 824884279 | dispatched | completed | yes | issued |
| CB07/source | departed | 812140812 | 798372028 | dispatched | completed | yes | refused |
| CB07/target | departed | 841033579 | 801039710 | departed | completed | yes | refused |
| CB09/source | departed | 807804983 | 793987223 | dispatched | completed | no | refused |
| CB09/target | planned | 824763621 | 821287498 | dispatched | completed | yes | refused |
| CB10/target | dispatched | 845070846 | 830620900 | dispatched | completed | yes | refused |
| CB12/source | negated | 813742617 | 846081672 | negated | planned | yes | refused |
| CB12/target | dispatched | 835756870 | 826094665 | dispatched | completed | yes | refused |
| CC01/source | dispatched | 884424046 | 869729179 | dispatched | completed | yes | issued |
| CC01/target | dispatched | 896518305 | 875138497 | dispatched | completed | yes | issued |
| CC02/source | dispatched | 802982266 | 805765395 | negated | planned | yes | refused |
| CC02/target | departed | 839149274 | 797330563 | departed | completed | yes | refused |
| CC03/source | departed | 873459331 | 836160534 | departed | completed | yes | issued |
| CC03/target | departed | 873635051 | 837917499 | departed | completed | yes | issued |
| CC04/source | departed | 844170257 | 813304801 | departed | completed | yes | issued |
| CC06/target | dispatched | 810611941 | 806747682 | dispatched | completed | yes | issued |
| CC08/source | dispatched | 801102915 | 798279995 | dispatched | completed | yes | refused |
| CC08/target | dispatched | 809834986 | 808228246 | dispatched | completed | yes | refused |
| CC09/source | planned | 839765115 | 860605426 | planned | planned | yes | refused |
| CC10/source | departed | 855394353 | 814906912 | departed | completed | yes | refused |
| CC11/target | dispatched | 824842217 | 813760594 | dispatched | completed | yes | refused |
| CC12/source | departed | 853337034 | 834541085 | departed | completed | yes | refused |
| CC12/target | negated | 831918576 | 859161965 | negated | planned | yes | refused |
| CD01/source | dispatched | 839641446 | 835311024 | dispatched | completed | yes | issued |
| CD01/target | departed | 827503490 | 807698806 | departed | completed | yes | issued |
| CD02/source | dispatched | 817134557 | 808779565 | dispatched | completed | yes | issued |
| CD03/source | departed | 813281387 | 788156559 | departed | completed | yes | issued |
| CD04/source | departed | 850614765 | 823929886 | departed | completed | yes | issued |
| CD05/target | dispatched | 811597910 | 809667778 | dispatched | completed | yes | issued |
| CD06/target | departed | 864137296 | 829881644 | departed | completed | yes | issued |
| CD07/source | dispatched | 862432072 | 846105790 | dispatched | completed | yes | refused |
| CD07/target | dispatched | 864072842 | 849421033 | dispatched | completed | yes | refused |
| CD08/source | departed | 802393146 | 812469559 | cancelled | planned | no | refused |
| CD08/target | departed | 818671557 | 788696180 | departed | completed | yes | refused |
| CD09/target | planned | 879663790 | 876201572 | dispatched | completed | yes | issued |
| CD11/source | departed | 821907331 | 783023085 | departed | completed | yes | refused |
| CD12/source | negated | 855575278 | 886709748 | negated | planned | yes | refused |
| CE01/source | dispatched | 842928885 | 833383008 | dispatched | completed | yes | issued |
| CE01/target | dispatched | 861532783 | 843874915 | dispatched | completed | yes | issued |
| CE02/source | dispatched | 847305241 | 838522336 | dispatched | completed | yes | issued |
| CE03/target | departed | 791959332 | 812875567 | cancelled | planned | yes | refused |
| CE04/source | departed | 854750977 | 837204023 | dispatched | completed | yes | issued |
| CE06/target | departed | 833992791 | 795698100 | departed | completed | yes | issued |
| CE07/source | departed | 855197510 | 819047150 | departed | completed | yes | refused |
| CE07/target | departed | 831980062 | 813044082 | dispatched | completed | yes | refused |
| CE09/source | planned | 831724613 | 841357132 | planned | planned | yes | refused |
| CE09/target | departed | 804547927 | 778142780 | departed | completed | yes | refused |
| CE10/source | dispatched | 805799267 | 801871925 | dispatched | completed | yes | refused |
| CE10/target | conditional | 713723130 | 746746153 | conditional | planned | yes | refused |
| CE12/source | dispatched | 815482899 | 812854907 | dispatched | completed | yes | refused |
| CE12/target | negated | 781942066 | 811255473 | negated | planned | yes | refused |
| CF01/source | dispatched | 799010722 | 798955498 | dispatched | completed | yes | issued |
| CF02/source | dispatched | 834949793 | 828603104 | dispatched | completed | yes | issued |
| CF02/target | departed | 833508131 | 801524784 | departed | completed | yes | issued |
| CF03/source | departed | 854655582 | 819475537 | departed | completed | yes | refused |
| CF03/target | departed | 823292797 | 816061028 | dispatched | completed | no | refused |
| CF04/source | departed | 854061192 | 813187468 | departed | completed | yes | refused |
| CF06/target | dispatched | 813939785 | 805078071 | dispatched | completed | yes | issued |
| CF08/source | dispatched | 846715070 | 831552752 | dispatched | completed | yes | refused |
| CF08/target | dispatched | 831076959 | 823490243 | dispatched | completed | yes | refused |
| CF09/target | planned | 818570230 | 817762422 | dispatched | completed | yes | issued |
| CF11/source | dispatched | 880577915 | 871657902 | dispatched | completed | yes | refused |
| CF12/source | negated | 791825102 | 822580232 | negated | planned | yes | refused |
| CF12/target | departed | 809523547 | 793605655 | dispatched | completed | yes | refused |

## Controls

| Report | Actual event | Best completion | Best other | Winner | Status after | Roles right | Pair after |
| --- | --- | ---: | ---: | --- | --- | --- | --- |
| V03/source | received | 817671138 | 820708721 | negated | planned | no | refused |
| V03/target | dispatched | 833827029 | 819531397 | departed | completed | no | refused |
| W07/source | dispatched | 787866928 | 792933615 | negated | planned | yes | refused |
| W07/target | dispatched | 822452611 | 816052571 | dispatched | completed | yes | refused |
| X09/source | planned | 838440423 | 839192422 | planned | planned | no | refused |
| X09/target | dispatched | 845850678 | 838018820 | dispatched | completed | no | refused |
| J03/source | dispatched | 819537174 | 829393418 | cancelled | planned | no | refused |
| J03/target | dispatched | 909083912 | 874211082 | departed | completed | no | refused |
