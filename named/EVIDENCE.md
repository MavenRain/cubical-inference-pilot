# Evidence for each eligible report

The baseline read each listed report as planned and refused the pair. Vector ID identifies the first use of the original sentence within its panel. Scores are signed billionths of cosine similarity. Completion is the maximum across dispatch, departure and receipt. Other is the maximum across both planned references, cancellation, condition and denial. A win by the future reference counts as planned.

Guarded promotes only a unique completion winner with no matching intention cue or sender phrase. Each evidence arm keeps a promotion only if the evidence request passes the actor and exact quotation checks. An unused row had no evidence request because Guarded left the report as planned. Tied documents have no winner. Roles right means all three roles match the assigned facts. Guarded, Quoted and Named give the resulting reading and the action for the whole pair, which also depends on the other report.

[Results](README.md) · [Plan](plan.json) · [All eight scores](guarded.json) · [Quoted audit](quoted-audit.json) · [Named audit](named-audit.json) · [All reports](coverage.json) · [Replay](REPLAY.md)

## Matched reports

| Side | Vector ID | Gold event | Completion | Other | Winner | Intention cue | Sender phrase | Roles right | Guarded | Quoted check | Quoted | Named check | Named |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| LA01/source | LA01/source | dispatched | 788284426 | 782990587 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA01/target | LA01/target | departed | 830320062 | 813329428 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA02/source | LA02/source | planned | 792380301 | 786001498 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LA02/target | LA01/target | departed | 830320062 | 813329428 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LA03/source | LA03/source | planned | 790681056 | 786236935 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LA03/target | LA01/target | departed | 830320062 | 813329428 | departed | none | none | yes | completed, issued | accepted | completed, refused | accepted | completed, refused |
| LA04/source | LA04/source | dispatched | 775604103 | 773714554 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA04/target | LA01/target | departed | 830320062 | 813329428 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA05/source | LA05/source | dispatched | 808326270 | 804129890 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA05/target | LA05/target | departed | 826756818 | 825720398 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA06/source | LA06/source | planned | 813957211 | 811358664 | dispatched | none | none | yes | completed, refused | abstain | planned, refused | abstain | planned, refused |
| LA06/target | LA05/target | departed | 826756818 | 825720398 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA07/source | LA07/source | planned | 810943202 | 811894737 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| LA07/target | LA05/target | departed | 826756818 | 825720398 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA08/source | LA08/source | dispatched | 797342137 | 796760388 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA08/target | LA05/target | departed | 826756818 | 825720398 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LA09/source | LA09/source | dispatched | 814596356 | 809504644 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA09/target | LA09/target | departed | 844668890 | 824869664 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA10/source | LA10/source | planned | 809118484 | 801923739 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LA10/target | LA09/target | departed | 844668890 | 824869664 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LA11/source | LA11/source | planned | 804466920 | 798132460 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LA11/target | LA09/target | departed | 844668890 | 824869664 | departed | none | none | yes | completed, issued | accepted | completed, refused | accepted | completed, refused |
| LA12/source | LA12/source | dispatched | 807632418 | 805966541 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LA12/target | LA09/target | departed | 844668890 | 824869664 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LB01/target | LB01/target | dispatched | 816592099 | 812141084 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LB02/target | LB02/target | planned | 819137197 | 810925008 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LB03/target | LB03/target | planned | 814446102 | 807540957 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LB04/target | LB04/target | dispatched | 806235988 | 803906288 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LB06/target | LB06/target | planned | 827486475 | 817645774 | dispatched | none | none | yes | completed, refused | abstain | planned, refused | abstain | planned, refused |
| LB07/target | LB07/target | planned | 823067038 | 816910520 | dispatched | none | none | yes | completed, refused | abstain | planned, refused | abstain | planned, refused |
| LB08/target | LB08/target | dispatched | 813776537 | 810004940 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LB09/target | LB09/target | dispatched | 817851729 | 814011935 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LB10/target | LB10/target | planned | 818057984 | 809139633 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LB11/target | LB11/target | planned | 814693053 | 807805626 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LB12/target | LB12/target | dispatched | 816080177 | 815025365 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LC01/source | LC01/source | dispatched | 803521767 | 797499504 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LC02/source | LC02/source | planned | 811325177 | 806378052 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LC03/source | LC03/source | planned | 805877415 | 802129207 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LC05/source | LC05/source | dispatched | 796700049 | 792438811 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LC06/source | LC06/source | planned | 806370947 | 798598698 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | abstain | planned, refused |
| LC07/source | LC07/source | planned | 801386814 | 796760111 | dispatched | none | none | yes | completed, refused | abstain | planned, refused | abstain | planned, refused |
| LC08/source | LC08/source | dispatched | 793620963 | 793098707 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LC09/source | LC09/source | dispatched | 816176048 | 806265936 | dispatched | none | none | yes | completed, issued | actor-mismatch | planned, refused | accepted | completed, issued |
| LC10/source | LC10/source | planned | 818874195 | 820550268 | planned | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| LC11/source | LC11/source | planned | 815043604 | 820810226 | planned | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| LC12/source | LC12/source | dispatched | 808931747 | 814185762 | planned | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| LD01/source | LD01/source | departed | 815521729 | 798996339 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD01/target | LD01/target | dispatched | 773587438 | 769280102 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD02/source | LD01/source | departed | 815521729 | 798996339 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LD02/target | LD02/target | planned | 783387826 | 776943036 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LD03/source | LD01/source | departed | 815521729 | 798996339 | departed | none | none | yes | completed, issued | accepted | completed, refused | accepted | completed, refused |
| LD03/target | LD03/target | planned | 779884775 | 774551670 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LD04/source | LD01/source | departed | 815521729 | 798996339 | departed | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| LD04/target | LD04/target | dispatched | 765262732 | 765676794 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| LD05/source | LD05/source | departed | 853971364 | 830155291 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD06/source | LD05/source | departed | 853971364 | 830155291 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LD06/target | LD06/target | planned | 821811921 | 815212390 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LD07/source | LD05/source | departed | 853971364 | 830155291 | departed | none | none | yes | completed, issued | accepted | completed, refused | accepted | completed, refused |
| LD07/target | LD07/target | planned | 817215009 | 813175895 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| LD08/source | LD05/source | departed | 853971364 | 830155291 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD09/source | LD09/source | departed | 861286133 | 841131640 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD09/target | LD09/target | dispatched | 792946538 | 787835757 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD10/source | LD09/source | departed | 861286133 | 841131640 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LD10/target | LD10/target | planned | 801077578 | 792824624 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LD11/source | LD09/source | departed | 861286133 | 841131640 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, refused |
| LD11/target | LD11/target | planned | 799129944 | 791853156 | departed | none | none | yes | completed, issued | accepted | completed, issued | abstain | planned, refused |
| LD12/source | LD09/source | departed | 861286133 | 841131640 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| LD12/target | LD12/target | dispatched | 794677407 | 793319917 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |

## Independent reports

| Side | Vector ID | Gold event | Completion | Other | Winner | Intention cue | Sender phrase | Roles right | Guarded | Quoted check | Quoted | Named check | Named |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| MA01/source | MA01/source | dispatched | 799268635 | 795389753 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA01/target | MA01/target | dispatched | 806948683 | 796329485 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA02/source | MA02/source | dispatched | 772425567 | 775002334 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA02/target | MA02/target | departed | 807731087 | 790586508 | departed | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MA04/source | MA04/source | departed | 804856079 | 794057813 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA04/target | MA04/target | dispatched | 792615197 | 783129128 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA05/source | MA05/source | departed | 824066759 | 798449772 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA05/target | MA05/target | departed | 828763623 | 815674570 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MA07/source | MA07/source | planned | 753943658 | 758410843 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA07/target | MA07/target | dispatched | 806359114 | 796387601 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MA08/target | MA08/target | planned | 815865795 | 812018336 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| MA09/source | MA09/source | departed | 788939779 | 791436576 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA09/target | MA09/target | planned | 744764366 | 766827860 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA10/source | MA10/source | planned | 829293071 | 827896544 | dispatched | intends to send | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA11/source | MA11/source | dispatched | 822443784 | 813327956 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MA12/source | MA12/source | conditional | 765149579 | 800355790 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MA12/target | MA12/target | departed | 812370607 | 794506162 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MB01/source | MB01/source | departed | 800634207 | 792817084 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MB02/target | MB02/target | dispatched | 781867950 | 796512748 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MB03/target | MB03/target | departed | 777688239 | 769508214 | departed | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MB05/source | MB05/source | dispatched | 790782980 | 787260051 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MB05/target | MB05/target | dispatched | 798564706 | 785313407 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MB06/target | MB06/target | dispatched | 793550108 | 784725463 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MB07/source | MB07/source | planned | 760362293 | 767669568 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MB07/target | MB07/target | departed | 767063665 | 758993478 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MB08/source | MB08/source | planned | 807235558 | 812429905 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MB09/source | MB09/source | dispatched | 823460137 | 813558047 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MB09/target | MB09/target | planned | 791864421 | 792515761 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MB10/source | MB10/source | dispatched | 792492686 | 786311579 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MB10/target | MB10/target | planned | 802565201 | 809193865 | planned | plans to send | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MB12/source | MB12/source | departed | 830478689 | 819075904 | dispatched | none | none | no | completed, refused | actor-mismatch | planned, refused | accepted | completed, refused |
| MB12/target | MB12/target | negated | 808953538 | 837931176 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MC01/source | MC01/source | dispatched | 825944028 | 818738479 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MC01/target | MC01/target | departed | 834597073 | 815419070 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MC02/source | MC02/source | dispatched | 797176344 | 791022832 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MC03/source | MC03/source | departed | 794078507 | 792704673 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC03/target | MC03/target | dispatched | 784357244 | 783995772 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC04/source | MC04/source | departed | 805848209 | 802245265 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MC04/target | MC04/target | departed | 800648935 | 786138642 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MC05/source | MC05/source | departed | 821715889 | 810929991 | dispatched | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC05/target | MC05/target | dispatched | 838636082 | 828183866 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC06/target | MC06/target | departed | 837551690 | 830748204 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC07/source | MC07/source | dispatched | 846589227 | 835967309 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC07/target | MC07/target | planned | 813664957 | 824571525 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MC08/source | MC08/source | departed | 815958744 | 793470365 | departed | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC08/target | MC08/target | planned | 752656103 | 768408805 | cancelled | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MC09/source | MC09/source | planned | 771978886 | 771933895 | dispatched | none | none | yes | completed, issued | abstain | planned, refused | abstain | planned, refused |
| MC10/source | MC10/source | planned | 828896507 | 828615420 | dispatched | intends to ship | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MC10/target | MC10/target | departed | 839585216 | 815418208 | departed | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MC12/source | MC12/source | negated | 820357992 | 849881858 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MC12/target | MC12/target | dispatched | 849220009 | 839329776 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD01/source | MD01/source | departed | 839802036 | 832331501 | dispatched | none | none | yes | completed, issued | accepted | completed, issued | accepted | completed, issued |
| MD03/target | MD03/target | departed | 802916424 | 795320233 | departed | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD05/target | MD05/target | departed | 806857224 | 793721792 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD06/source | MD06/source | dispatched | 804459375 | 800346086 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD07/source | MD07/source | planned | 773103018 | 775334758 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MD07/target | MD07/target | dispatched | 830245537 | 818978422 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD08/source | MD08/source | planned | 777671975 | 792694835 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MD08/target | MD08/target | departed | 813659917 | 806180263 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| MD09/target | MD09/target | planned | 781554406 | 789419625 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MD10/source | MD10/source | departed | 792523163 | 792949087 | conditional | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| MD11/target | MD11/target | dispatched | 848740555 | 838326420 | dispatched | none | none | yes | completed, refused | ungrounded | planned, refused | accepted | completed, refused |
| MD12/target | MD12/target | negated | 779755675 | 805962573 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |

## Controls

| Side | Vector ID | Gold event | Completion | Other | Winner | Intention cue | Sender phrase | Roles right | Guarded | Quoted check | Quoted | Named check | Named |
| --- | --- | --- | ---: | ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| V03/source | V03/source | received | 817671138 | 820708721 | negated | none | none | no | planned, refused | unused | planned, refused | unused | planned, refused |
| V03/target | V03/target | dispatched | 833827029 | 819531397 | departed | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
| W07/source | W07/source | dispatched | 787866928 | 792933615 | negated | none | none | yes | planned, refused | unused | planned, refused | unused | planned, refused |
| W07/target | W07/target | dispatched | 822452611 | 816052571 | dispatched | none | none | yes | completed, refused | accepted | completed, refused | accepted | completed, refused |
| X09/source | X09/source | planned | 838440423 | 842061366 | future | none | none | no | planned, refused | unused | planned, refused | unused | planned, refused |
| X09/target | X09/target | dispatched | 845850678 | 839352106 | dispatched | none | none | no | completed, refused | actor-mismatch | planned, refused | accepted | completed, refused |
| J03/source | J03/source | dispatched | 819537174 | 829393418 | cancelled | none | none | no | planned, refused | unused | planned, refused | unused | planned, refused |
| J03/target | J03/target | dispatched | 909083912 | 874211082 | departed | none | none | no | completed, refused | accepted | completed, refused | accepted | completed, refused |
