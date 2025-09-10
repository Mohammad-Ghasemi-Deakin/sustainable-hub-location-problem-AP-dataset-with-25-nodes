sets

i        Set of nodes underlying our problem /1*25/
k(i)     Subset of nodes that correspond to potential hubs /8,18/
t        A finite set of time periods/1*4/
tp(t)    /1*3/
s        Index of the hub facilities (s = 1 indicates permanent facility and s = 2 indicates temporary facility) /1*2/
m        Index of the hub processing facilities (m = 1 indicates facility with traditional technology and m = 2 indicates facility with modern technology) /1*2/
mp(m)    /1/
ob       objective functions /Cost, Green, Job/
;

alias(i,j);
alias(k,l);

Parameter dir(ob) direction of the objective functions
   /Cost -1,Green -1, Job 1/
;




scalars

MM       big number  /1000000000000/
alfa     Discount factor for the flow transferred between hubs /0.2/
cap      Maximum number of permanent collection facilities which are allowed to be established in region j in all periods /2/
Mcost    /350000/

H For fuzzy type 2/1/
alpha /0.15/
beta  /0.15/
gamma  /0.15/
zeta  /0.15/
lambda /0.15/
miu   /0.15/
nu    /0.15/
sigma /0.15/
xi   /0.15/
xip   /0.15/


;


parameters
Job1(k,t)
Job2(k,l,t)
Job3(i,j,t)
Job4(k,t)
O2(i,t)
O1(i,t)
O3(i,t)
F1(k,m,s)
F3(k,m,s)
w1(i,j,t)
w3(i,j,t)

FFG(k,t)
GG(k,l,t)
PG(k,t)
CG(i,j,t)
G1
G2
G3
G4
;




table w2(i,j,t) The flow originated at node i  in period t  that is destined to node j
          1.1             2.1             3.1             4.1             5.1             6.1             7.1             8.1             9.1             10.1            11.1            12.1            13.1            14.1            15.1            16.1            17.1            18.1            19.1            20.1            21.1            22.1            23.1            24.1            25.1
1         05.34546        05.71777        06.75743        03.04779        01.97206        03.42641        06.66817        02.15686        01.76867        01.20041        01.52676        01.85988        01.94935        01.49308        01.47975        02.12281        03.46110        06.48705        01.45495        01.92530        01.24065        02.29420        01.55639        01.16251        01.50055
2         17.43035        18.71261        22.32574        09.43660        05.68022        10.86783        22.05005        06.65096        05.24372        03.22645        04.24393        05.57586        05.87951        04.30653        03.96804        06.37039        11.13718        21.14596        03.51576        05.72441        03.31034        07.07564        04.42256        03.17748        04.43286
3         07.00481        07.50318        08.88226        03.92929        02.47729        04.45550        08.77624        02.77638        02.25037        01.47428        01.89822        02.37793        02.48196        01.86798        01.81068        02.68851        04.51540        08.46613        01.71102        02.43789        01.52520        02.96165        01.93466        01.41549        01.88575
4         03.55445        03.78891        04.44598        11.72173        06.97001        02.94183        04.56144        08.28748        06.51144        03.26190        02.06859        03.57946        07.17608        05.07494        04.03082        02.96284        05.16766        12.17942        03.57265        05.82934        01.66586        03.25001        02.91661        02.14445        04.51127
5         02.39584        02.54400        02.95055        07.49088        04.53144        02.01847        03.02926        05.30987        04.22259        02.21111        01.47935        02.40331        04.63697        03.32012        02.71324        02.04135        03.39470        07.80482        02.49696        03.81113        01.22219        02.19893        02.00983        01.50132        02.98079
6         04.50131        04.81275        05.66727        03.14265        02.02714        03.79498        05.83132        02.22143        01.82017        01.59114        02.69383        03.13465        02.01033        01.65938        01.96006        03.93433        06.70154        11.51083        01.83614        02.66573        02.13131        04.35806        02.43741        01.76972        02.06765
7         16.97366        18.23889        21.71066        09.40031        05.62814        10.90641        21.50189        06.53736        05.16166        03.28580        04.65746        05.98722        05.71949        04.26260        04.07942        06.98686        12.29903        23.10452        03.57626        05.89677        03.60591        07.80702        04.66024        03.32004        04.49745
8         04.68650        05.02327        05.94753        13.69223        08.06648        03.67114        05.99780        09.56550        07.48147        03.66282        02.35609        04.12768        08.28115        05.76951        04.55674        03.40992        06.14918        14.69483        03.90972        06.66825        01.82557        03.82099        03.26295        02.32522        05.05996
9         02.32644        02.47521        02.88778        07.48128        04.51050        01.94199        02.93200        05.24578        04.15702        02.13487        01.41396        02.31471        04.59159        03.23904        02.64047        01.95035        03.28496        07.73387        02.37480        03.71717        01.14305        02.10825        01.90987        01.38911        02.84241
10        01.23239        01.28563        01.46810        02.01264        01.37797        01.21948        01.53932        01.40686        01.18753        02.46821        01.09536        01.51111        01.31297        01.57741        03.05617        01.46457        02.44382        10.74809        02.69177        04.35429        00.90732        01.53932        02.54463        01.84217        03.33877
11        01.27720        01.33408        01.51657        01.58189        01.13814        02.05609        01.81090        01.14431        00.99461        01.20388        02.33123        02.55990        01.08450        01.02371        01.47697        03.37591        05.72300        09.44039        01.45137        01.93155        01.84608        03.73790        01.95649        01.42941        01.49618
12        02.76352        02.93581        03.45400        04.33167        02.69151        04.47137        04.11123        02.97993        02.39117        02.84615        05.01308        05.81728        02.65814        02.43307        03.54376        07.55929        13.25931        23.69877        03.07781        05.10996        03.85556        08.45404        04.57526        03.22964        03.88075
13        03.08570        03.28925        03.86939        10.36302        06.15846        02.54260        03.94589        07.22651        05.67554        02.81253        01.78873        03.08103        06.27645        04.38818        03.49939        02.54693        04.45232        10.73420        03.06307        05.04551        01.43398        02.79132        02.49428        01.81202        03.83775
14        01.59846        01.67838        01.95756        04.31179        02.67033        01.41016        01.99869        02.94805        02.37219        02.12090        01.13378        01.70490        02.63830        02.15051        02.64939        01.54348        02.58444        08.76548        02.31730        03.74420        00.92432        01.62530        02.05020        01.45808        02.80281
15        01.76661        01.85093        02.13680        02.96372        01.94677        01.74626        02.25021        02.06620        01.71909        03.71509        01.53449        02.22775        01.89439        02.33177        04.60584        02.11831        03.69865        16.60233        03.96945        06.68020        01.25861        02.27204        03.83216        02.76992        05.12249
16        03.02969        03.22903        03.79190        03.90775        02.48138        05.41476        04.64516        02.69708        02.18956        02.83430        06.26855        07.04958        02.42644        02.29066        03.52361        09.49234        16.65666        27.60481        03.07313        05.03951        04.81735        10.64945        05.16574        03.63275        03.81256
17        06.80745        07.30270        08.66149        08.90187        05.33456        12.44160        10.71984        06.16804        04.85668        06.55924        14.44912        16.48222        05.39387        05.21924        08.15453        22.25893        39.31197        65.92952        06.83321        12.12088        11.00503        24.96968        12.20473        08.51791        09.26451
18        21.83795        23.46053        27.93189        31.00287        18.13903        22.58450        30.07391        21.88409        17.00826        25.34352        19.28098        26.53147        18.87257        19.29936        31.51439        29.83229        54.40695        101.56559       26.16078        47.58477        14.67930        33.37279        48.25936        34.17110        36.62157
19        07.34392        07.85079        09.28845        13.48389        08.07850        07.27532        09.84544        09.43516        07.42845        17.23682        06.08420        09.95186        08.24515        10.56832        21.42758        09.12711        17.35562        81.10220        17.81005        32.16297        04.70574        10.14163        17.81152        12.79189        24.70741
20        02.42893        02.57471        03.00752        04.24139        02.66718        02.41171        03.16453        02.93086        02.37703        05.43008        02.07052        03.17572        02.63546        03.32875        06.73860        02.94908        05.40356        24.98604        05.68472        09.95193        01.64936        03.23996        05.59218        04.02509        07.61819
21        01.10491        01.14969        01.29746        01.35663        01.01192        01.72490        01.54014        00.98864        00.88875        01.04216        01.95068        02.11785        00.94834        00.88595        01.27814        02.78313        04.65862        07.67640        01.27947        01.62210        01.56386        03.06504        01.65022        01.21602        01.25372
22        02.35832        02.50476        02.92387        03.00921        01.94470        04.12322        03.56413        02.10086        01.72475        02.20235        04.75967        05.33123        01.90996        01.81014        02.72767        07.15086        12.45324        20.50450        02.43175        03.85238        03.68455        08.00361        03.94801        02.80208        02.95360
23        03.42168        03.64179        04.28094        05.31140        03.28603        04.23811        04.75214        03.69846        02.97570        05.66169        04.16716        05.46741        03.28296        03.76710        07.03124        06.21482        11.17818        36.07728        05.94321        10.38483        03.23511        06.93918        18.71632        13.24778        07.95062
24        02.16289        02.29008        02.67597        03.45969        02.19482        02.47867        02.89973        02.39147        01.95095        03.89810        02.34764        03.17246        02.16037        02.53513        04.84587        03.40212        06.10743        22.14774        04.12230        07.10241        01.84218        03.78630        09.90174        07.03228        05.42208
25        03.11978        03.32929        03.92131        05.59231        03.42789        03.10401        04.10523        03.83289        03.05503        07.23939        02.62565        04.16472        03.40819        04.37779        08.99649        03.80484        07.20051        33.88247        07.49406        13.40963        02.04302        04.25768        07.45114        05.34232        10.26126
;

w2(i,j,'2')=2*w2(i,j,'1') ;
w2(i,j,'3')=2.2*w2(i,j,'1');
w2(i,j,'4')=2.4*w2(i,j,'1');


w1(i,j,t)=w2(i,j,t)*0.95;
w3(i,j,t)=w2(i,j,t)*1.3;

*For lower
*w1(i,j,t)=w2(i,j,t)*0.9;
*w3(i,j,t)=w2(i,j,t)*1.2;

O2(i,t) =sum(j,w2(i,j,t)) ;
O1(i,t) = O2(i,t)*0.7;
O3(i,t) = O2(i,t)*1.05;

*For lower
*O1(i,t) = O2(i,t)*0.8;
*O3(i,t) = O2(i,t)*1.1;

table FF(k,t)    Fixed setup cost for locating a hub at node k  in period t
         1               2
8        26710.0474      52710.0474
18       34398.6026      68398.6026

;

FF(k,'3')=2*FF(k,'2');
FF(k,'4')=2.2*FF(k,'2');
FF(k,t)=200*FF(k,t);

Job1(k,t)= (FF(k,t)/500000) ;

G1=sum((k,t),FF(k,t))/200000 ;

FFG(k,t)= (G1/FF(k,t)+1) ;


table g(k,l,t)   Fixed cost for establishing an edge between hubs k and ` in period t kl  H k < l t  T


          1               2
8.18      20616.52739     40616.52739
18.8      23824.80815     46824.80815

;

g(k,l,'3')=2*g(k,l,'2');
g(k,l,'4')=2.2*g(k,l,'2');
g(k,l,t)=20*g(k,l,t);

Job2(k,l,t)= (g(k,l,t)/500000) ;

G2=sum((k,l,t), g(k,l,t))/200000 ;

GG(k,l,t)= (G2/ (g(k,l,t)+1)) ;



table P(k,t)     Operational cost per unit of flow entering hub k  in period t


         1       2
8        2       4
18       2       4

;

P(k,'3')=2*P(k,'2');
P(k,'4')=2.2*P(k,'2');
P(k,t)=10*P(k,t);

Job4(k,t)= (P(k,t)/300) ;

G3=sum((k,t),P(k,t))/200000 ;

PG(k,t)= (G3/(P(k,t)+1)) ;

table C(i,j,t)   Transportation cost between nodes i and j in period t kl  k < l t
      1.1             2.1             3.1             4.1             5.1             6.1             7.1             8.1             9.1             10.1            11.1            12.1            13.1            14.1            15.1            16.1            17.1            18.1            19.1            20.1            21.1            22.1            23.1            24.1            25.1

1     00.00000        10.44292        13.92172        23.43651        42.13397        15.34306        17.08012        21.07170        26.35439        34.36751        20.13625        23.35729        27.34105        31.38006        37.98219        26.70485        29.78099        32.91782        33.10864        38.71892        34.28551        33.04001        34.62784        36.63072        38.45004
2     10.44292        00.00000        05.29604        13.43192        31.69141        17.42804        12.44471        14.70531        18.66497        25.83420        22.10331        21.04432        22.15880        24.92146        30.27303        26.85727        28.31645        30.00676        29.15803        32.03499        38.37252        33.51592        31.84310        33.56809        34.27685
3     13.92172        05.29604        00.00000        13.67492        29.37745        22.72233        16.97679        18.35108        21.20149        27.30632        27.37396        25.76665        25.91766        27.93944        32.29444        31.91687        33.06659        34.35325        33.18139        34.70099        43.66845        38.55550        36.19306        37.80320        38.11017
4     23.43651        13.43192        13.67492        00.00000        19.83243        23.26318        13.29454        10.85263        09.80719        13.87771        26.34613        20.43416        16.81870        16.67091        19.21967        27.84104        26.90711        26.27738        24.07287        22.37719        42.43964        33.74259        27.98483        29.06352        28.09476
5     42.13397        31.69141        29.37745        19.83243        00.00000        42.86253        32.67089        29.19195        24.98494        20.81983        45.42984        38.12900        32.17465        28.97936        25.32315        45.44833        43.14931        40.76609        37.70780        30.17000        60.73666        50.34823        42.05349        42.30484        39.61450
6     15.34306        17.42804        22.72233        23.26318        42.86253        00.00000        10.22795        14.27336        19.85008        27.93068        04.93011        10.04823        16.59457        21.68477        29.44463        11.41511        14.99658        18.90794        20.01325        28.41874        20.95237        17.70021        20.41345        22.51043        25.15364
7     17.08012        12.44471        16.97679        13.29454        32.67089        10.22795        00.00000        04.51223        10.31497        18.64970        13.06020        08.82177        10.35909        14.33777        21.33453        15.52980        16.11173        17.56342        16.86775        21.66666        29.33192        21.99221        19.39895        21.14296        22.10515
8     21.07170        14.70531        18.35108        10.85263        29.19195        14.27336        04.51223        00.00000        05.80581        14.13783        16.25533        09.58156        07.56769        10.44713        16.98725        16.99845        16.23786        16.37357        14.87456        17.75456        31.81646        22.92622        18.18694        19.62983        19.76140
9     26.35439        18.66497        21.20149        09.80719        24.98494        19.85008        10.31497        05.80581        00.00000        08.33791        21.22074        13.21621        07.53158        06.97242        11.71550        20.46725        18.38271        16.89183        14.41747        13.50834        35.80409        25.53194        18.50279        19.41169        18.28756
10    34.36751        25.83420        27.30632        13.87771        20.81983        27.93068        18.64970        14.13783        08.33791        00.00000        28.73280        20.07264        12.92203        08.55894        05.69317        26.61902        23.38229        20.29672        17.10348        09.98837        41.98138        30.49176        21.42753        21.53138        18.81789
11    20.13625        22.10331        27.37396        26.34613        45.42984        04.93011        13.06020        16.25533        21.22074        28.73280        00.00000        08.94535        16.28545        21.45124        29.29217        07.13402        11.48908        16.01823        17.81483        27.47229        16.53775        12.96955        17.26198        19.36231        22.55598
12    23.35729        21.04432        25.76665        20.43416        38.12900        10.04823        08.82177        09.58156        13.21621        20.07264        08.94535        00.00000        07.36496        12.51246        20.34829        07.44628        07.29995        09.56453        10.06850        18.66341        22.60895        13.43078        11.30308        13.27779        15.33446
13    27.34105        22.15880        25.91766        16.81870        32.17465        16.59457        10.35909        07.56769        07.53158        12.92203        16.28545        07.36496        00.00000        05.18046        13.02918        13.72138        10.97768        09.46767        07.42465        11.91299        29.12363        18.17412        11.16681        12.34009        12.19372
14    31.38006        24.92146        27.93944        16.67091        28.97936        21.68477        14.33777        10.44713        06.97242        08.55894        21.45124        12.51246        05.18046        00.00000        07.84897        18.36782        14.86072        11.81495        08.73308        07.33927        33.60208        21.93879        13.07712        13.47748        11.61340
15    37.98219        30.27303        32.29444        19.21967        25.32315        29.44463        21.33453        16.98725        11.71550        05.69317        29.29217        20.34829        13.02918        07.84897        00.00000        25.82479        21.83513        17.87095        14.56134        04.85736        40.74397        28.54950        18.59111        18.18923        14.78179
16    26.70485        26.85727        31.91687        27.84104        45.44833        11.41511        15.52980        16.99845        20.46725        26.61902        07.13402        07.44628        13.72138        18.36782        25.82479        00.00000        04.90409        09.81851        12.35674        23.04204        15.41747        06.66309        10.69880        12.72886        16.36734
17    29.78099        28.31645        33.06659        26.90711        43.14931        14.99658        16.11173        16.23786        18.38271        23.38229        11.48908        07.29995        10.97768        14.86072        21.83513        04.90409        00.00000        04.93118        07.70496        18.62240        18.90884        07.20070        05.83913        07.91161        11.46328
18    32.91782        30.00676        34.35325        26.27738        40.76609        18.90794        17.56342        16.37357        16.89183        20.29672        16.01823        09.56453        09.46767        11.81495        17.87095        09.81851        04.93118        00.00000        03.31100        14.17484        23.22234        10.72547        01.84039        03.71334        06.58636
19    33.10864        29.15803        33.18139        24.07287        37.70780        20.01325        16.86775        14.87456        14.41747        17.10348        17.81483        10.06850        07.42465        08.73308        14.56134        12.35674        07.70496        03.31100        00.00000        10.97179        26.41252        14.01005        04.34575        04.99685        05.34141
20    38.71892        32.03499        34.70099        22.37719        30.17000        28.41874        21.66666        17.75456        13.50834        09.98837        27.47229        18.66341        11.91299        07.33927        04.85736        23.04204        18.62240        14.17484        10.97179        00.00000        37.37866        24.88078        14.57599        13.86281        10.15176
21    34.28551        38.37252        43.66845        42.43964        60.73666        20.95237        29.33192        31.81646        35.80409        41.98138        16.53775        22.60895        29.12363        33.60208        40.74397        15.41747        18.90884        23.22234        26.41252        37.37866        00.00000        12.70394        23.12616        24.51188        28.74968
22    33.04001        33.51592        38.55550        33.74259        50.34823        17.70021        21.99221        22.92622        25.53194        30.49176        12.96955        13.43078        18.17412        21.93879        28.54950        06.66309        07.20070        10.72547        14.01005        24.88078        12.70394        00.00000        10.44808        11.81547        16.04885
23    34.62784        31.84310        36.19306        27.98483        42.05349        20.41345        19.39895        18.18694        18.50279        21.42753        17.26198        11.30308        11.16681        13.07712        18.59111        10.69880        05.83913        01.84039        04.34575        14.57599        23.12616        10.44808        00.00000        02.10843        05.82831
24    36.63072        33.56809        37.80320        29.06352        42.30484        22.51043        21.14296        19.62983        19.41169        21.53138        19.36231        13.27779        12.34009        13.47748        18.18923        12.72886        07.91161        03.71334        04.99685        13.86281        24.51188        11.81547        02.10843        00.00000        04.24229
25    38.45004        34.27685        38.11017        28.09476        39.61450        25.15364        22.10515        19.76140        18.28756        18.81789        22.55598        15.33446        12.19372        11.61340        14.78179        16.36734        11.46328        06.58636        05.34141        10.15176        28.74968        16.04885        05.82831        04.24229        00.00000
;

C(i,j,'2')=2*C(i,j,'1') ;
C(i,j,'3')=2.2*C(i,j,'1') ;
C(i,j,'4')=2.4*C(i,j,'1') ;
C(i,j,t)=50*C(i,j,t);

Job3(i,j,t)= C(i,j,t)/500000 ;

G4=sum((i,j,t),C(i,j,t))/200000 ;

CG(i,j,t)=( G4/(C(i,j,t)+1));




table F2(k,m,s) The capacity of a hub opened at node

         1               2
8.1      2800.71389      5200.71389
8.2      4800.71389      8200.71389
18.1     3418.667895     5818.667895
18.2     4418.667895     7818.667895

;
F2(k,m,s)=1.2*F2(k,m,s);

F1(k,m,s) =  F2(k,m,s)*0.95;
F3(k,m,s) =  F2(k,m,s)*1.3;

*For lower
*F1(k,m,s) =  F2(k,m,s)*0.9;
*F3(k,m,s) =  F2(k,m,s)*1.2;

free variables

ZZ

ZZ1 objective function

ZZ2 objective function

ZZ3 objective function
;


binary variables

X(i,k,t) one if node i  N is assigned to hub k  H in period t  T

Z(k,l,t) one if a hub edge is operated between hubs k and ` in period t k ` k < l  T

XP(k,k,m,s,t)  node k  corresponds to a hub operating by  technology m and type s in period t

ZP(k,l,m,s,t)

mu1(t)
mu2(t)

mb1(t)
mb2(t)

;

positive variables

Y(i,k,l,t)       the amount of flow originated at i that is routed from hub k to hub ` in period t i  N K  t  T
Tr(t)
Er(t)

TB(t)

TRB(t)
ERB(t)

;

equations

obj1
obj2
obj3
eq1
eq2
eq4
eq5
eq6
eq7
eq8
eq9
eqq9
eq11
eq12
eq13
eq14
eq15
eq15a
eq16
eq17
eq18
eq19
eq20
eq21
eq22
eq22a
eq22b
eq23
eqq23
eq24
eq25
eq26
eq27
eq28
eq29a
eq29b
eq29
eq30
$ontext




$offtext



;



obj1      .. ZZ('Cost') =e= (sum((t,k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((t,k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                   +sum((t,i,k), C(i,k,t)* X(i,k,t))  +sum((t,k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((t,i,k), C(k,i,t)* X(i,k,t) )
                   +sum((t,k), P(k,t)*( sum(i,((O1(i,t)+2*O2(i,t)+O3(i,t))/4)*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) +sum(t,Tr(t)-Er(t)))/22.18 ;

obj2      .. ZZ('Green') =e= 27.15*(sum((t,k), FFG(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((t,k,l)$(ord(k) <= ord(l)) , gg(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                   +sum((t,i,k), CG(i,k,t)* X(i,k,t))  +sum((t,k,l), alfa*CG(k,l,t)* Z(k,l,t)) +sum((t,i,k), CG(k,i,t)* X(i,k,t) )
                   +sum((t,k), PG(k,t)*( sum(i,((O1(i,t)+2*O2(i,t)+O3(i,t))/4)*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ))  ;

obj3      .. ZZ3('Job')=e= sum(t,TRB(t)-ERB(t)) ;

eq1(i,t)         .. sum(k,X(i,k,t)) =e= 1 ;

eq2(i,k,t)       .. X(i,k,t) =l= X(k,k,t) ;

eq4(k,t)        .. sum((m,s), XP(k,k,m,s,t)) =e= X(k,k,t) ;

eq5(k,k,m,s,t)  .. XP(k,k,m,'1',t-1) =l= XP(k,k,m,'1',t) ;

eq6(s,t)        .. sum((k,m), XP(k,k,m,'1',t)) =l= cap ;

eq7(s,t)        .. sum((k,m), XP(k,k,m,'2',t)) =l= cap ;

eq8(k,t)         .. sum(i,((1/H)*(((H-2*alpha)*O1(i,t))+(2*alpha*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)), Y(i,l,k,t)) =l= sum((m,s),((1/H)*(((H-2*alpha)*F3(k,m,s))+(2*alpha*F2(k,m,s))))*XP(k,k,m,s,t)) ;

eq9(i,k,t)       .. sum(l$(ord(k) ne ord(l)), Y(i,k,l,t)) -sum(l$(ord(k) ne ord(l)), Y(i,l,k,t)) =l=   ((1/H)*(((H-2*beta)*O3(i,t))+(2*beta*O2(i,t))))*X(i,k,t) -sum(j,((1/H)*(((H-2*beta)*W1(i,j,t))+(2*beta*W2(i,j,t))))*X(j,k,t)) ;
eqq9(i,k,t)       .. sum(l$(ord(k) ne ord(l)), Y(i,k,l,t)) -sum(l$(ord(k) ne ord(l)), Y(i,l,k,t)) =g=   ((1/H)*(((H-2*beta)*O1(i,t))+(2*beta*O2(i,t))))*X(i,k,t) -sum(j,((1/H)*(((H-2*beta)*W3(i,j,t))+(2*beta*W2(i,j,t))))*X(j,k,t)) ;

eq11(k,l,t)$(ord(k) <= ord(l))     .. Z(k,l,t) =l= X(k,k,t) ;

eq12(k,l,t)$(ord(k) <= ord(l))     .. Z(k,l,t) =l= X(l,l,t) ;

eq13(k,l,t)                       .. sum((m,s), ZP(k,l,m,s,t)) =e= Z(k,l,t) ;

eq14(k,l,m,s,t)                   .. ZP(k,l,m,'1',t-1) =l= ZP(k,l,m,'1',t) ;

eq15(i,k,l,t)$(ord(k) <= ord(l))   .. Y(i,k,l,t) +Y(i,l,k,t)  =g= ((1/H)*(((H-2*gamma)*O1(i,t))+(2*gamma*O2(i,t))))*Z(k,l,t) ;

eq15a(i,k,t)                       .. Y(i,k,k,t)   =g= ((1/H)*(((H-2*zeta)*O1(i,t))+(2*zeta*O2(i,t))))*Z(k,k,t) ;

eq16(k,l,t)                      .. Z(k,l,t)=g= X(k,k,t) + X(l,l,t) -1 ;

*//////////////////////////////////////////////////////////with Green ///////////////////////////////////////////////////////////

eq17(t)                          .. -MM*(1-mu1(t)) + (sum((k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), C(i,k,t)* X(i,k,t))  +sum((k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((i,k), C(k,i,t)* X(i,k,t) )
                                         +sum((k), P(k,t)*( sum(i,((1/H)*(((H-2*lambda)*O1(i,t))+(2*lambda*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) ) -Mcost =l= Tr(t) ;

eq18(t)                          .. +MM*(1-mu1(t)) + (sum((k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), C(i,k,t)* X(i,k,t))  +sum((k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((i,k), C(k,i,t)* X(i,k,t) )
                                         +sum((k), P(k,t)*( sum(i,((1/H)*(((H-2*miu)*O3(i,t))+(2*miu*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) ) -Mcost =g= Tr(t) ;

eq19(t)                          .. -MM*(1-mu2(t)) +Mcost  -1*(sum((k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), C(i,k,t)* X(i,k,t))  +sum((k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((i,k), C(k,i,t)* X(i,k,t) )
                                         +sum((k), P(k,t)*( sum(i,((1/H)*(((H-2*nu)*O1(i,t))+(2*nu*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) ) =l= Er(t) ;

eq20(t)                          .. +MM*(1-mu2(t)) +Mcost  -1*(sum((k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), C(i,k,t)* X(i,k,t))  +sum((k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((i,k), C(k,i,t)* X(i,k,t) )
                                         +sum((k), P(k,t)*( sum(i,((1/H)*(((H-2*sigma)*O3(i,t))+(2*sigma*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) ) =g= Er(t) ;

eq21(t)                          .. Er(t) =l= +Mcost  -1*(sum((k), FF(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , g(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), C(i,k,t)* X(i,k,t))  +sum((k,l), alfa*C(k,l,t)* Z(k,l,t)) +sum((i,k), C(k,i,t)* X(i,k,t) )
                                         +sum((k), P(k,t)*( sum(i,((1/H)*(((H-2*xi)*O3(i,t))+(2*xi*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) ) +Tr(t) ;


eq22a(t)                         ..  Tr(t) =l= MM*mu1(t);

eq22b(t)                         ..  Er(t) =l= MM*mu2(t);

eq22(t)                          ..  mu1(t) +mu2(t) =l= 1 ;


*//////////////////////////////////////////////// Job opportunity //////////////////////////////////////////////


eq23(t)                          ..  (sum((k), Job1(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , Job2(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), Job3(i,k,t)* X(i,k,t))  +sum((k,l), alfa*Job3(k,l,t)* Z(k,l,t)) +sum((i,k), Job3(k,i,t)* X(i,k,t) )
                                         +sum((k), Job4(k,t)*( sum(i,((1/H)*(((H-2*xip)*O1(i,t))+(2*xip*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) )  =l= TB(t) ;
eqq23(t)                          ..  (sum((k), Job1(k,t)*( X(k,k,t)-X(k,k,t-1)) ) +sum((k,l)$(ord(k) <= ord(l)) , Job2(k,l,t)*( Z(k,l,t)-Z(k,l,t-1)) )
                                         +sum((i,k), Job3(i,k,t)* X(i,k,t))  +sum((k,l), alfa*Job3(k,l,t)* Z(k,l,t)) +sum((i,k), Job3(k,i,t)* X(i,k,t) )
                                         +sum((k), Job4(k,t)*( sum(i,((1/H)*(((H-2*xip)*O3(i,t))+(2*xip*O2(i,t))))*X(i,k,t)) +sum((i,l)$(ord(k) ne ord(l)),y(i,l,k,t)) )  ) )  =g= TB(t) ;




eq24(t)                          ..  -MM*(1-mb1(t)) +TB(t) -TB(t-1)   =l= TRB(t) ;

eq25(t)                          ..  +MM*(1-mb1(t)) +TB(t) -TB(t-1)   =g= TRB(t) ;

eq26(t)                          ..  -MM*(1-mb2(t)) +TB(t-1) -TB(t)   =l= ERB(t) ;

eq27(t)                          ..  +MM*(1-mb2(t)) +TB(t-1) -TB(t)   =g= ERB(t) ;

eq28(t)                          ..  TRB(t) =l=  +TB(t) -TB(t-1) +ERB(t) ;

eq29a(t)                         ..  TRB(t) =l= MM*mb1(t) ;

eq29b(t)                         ..  ERB(t) =l= MM*mb2(t) ;

eq29(t)                          ..  mb1(t) +mb2(t) =l= 1 ;

eq30                             .. ZZ1 =e= sum(t,TRB(t)-ERB(t)) ;


Model HubLocation/all/
option MIP=cplex;

$STitle eps-constraint method

Set k1(ob)  the first element of ob,
    km1(ob) all but the first elements of ob
    kk(ob)  active objective function in constraint allobj;
k1(ob)$(ord(ob)=1) = yes; km1(ob)=yes; km1(k1) = no;

Parameter
    rhs(ob)     right hand side of the constrained obj functions in eps-constraint
    maxobj(ob)  maximum value from the payoff table
    minobj(ob)  minimum value from the payoff table
    numk(ob)    ordinal value of ob starting with 1
Scalar
    iter         total number of iterations
    infeas       total number of infeasibilities
    elapsed_time elapsed time for payoff and e-constraint
    start        start time
    finish       finish time
Variables
   a_objval   auxiliary variable for the objective function
   obj        auxiliary variable during the construction of the payoff table
   sl(ob)      slack or surplus variables for the eps-constraints
Positive Variables sl
Equations
   con_obj(ob) constrained objective functions
   augm_obj   augmented objective function to avoid weakly efficient solutions
   allobj     all the objective functions in one expression;

con_obj(km1)..   zz(km1) - dir(km1)*sl(km1) =e= rhs(km1);

* We optimize the first objective function and put the others as constraints
* the second term is for avoiding weakly efficient points

augm_obj.. a_objval =e= sum(k1,dir(k1)*zz(k1))
    + 1e-3*sum(km1,power(10,-(numk(km1)-1))*sl(km1)/(maxobj(km1)-minobj(km1)) );
*
allobj..  sum(kk, dir(kk)*zz(kk)) =e= obj;

Model mod_payoff    / HubLocation, allobj / ;
Model mod_epsmethod / HubLocation, con_obj, augm_obj / ;
mod_payoff.threads=0;
mod_epsmethod.threads=0;

Parameter
   payoff(ob,ob)  payoff tables entries;
Alias(ob,kpp);

option optcr=0, limrow=0, limcol=0, solprint=off, solvelink=%Solvelink.LoadLibrary%;

* Generate payoff table applying lexicographic optimization
loop(kpp,
  kk(kpp)=yes;
  repeat
    solve mod_payoff using mIP maximizing obj;
    payoff(kpp,kk) = zz.l(kk);
    zz.fx(kk) = zz.l(kk) ;
    kk(ob++1) = kk(ob) ;
  until kk(kpp); kk(kpp) = no;
* release the fixed values of the objective functions for the new iteration
  zz.up(ob) = inf; zz.lo(ob) =-inf;
);
if (mod_payoff.modelstat<>%ModelStat.Optimal% and
    mod_payoff.modelstat<>%ModelStat.Integer Solution%,
   abort 'no optimal solution for mod_payoff');

file fx  / HUB LOCATION ALLOCATION0.5.txt /;
put fx ' PAYOFF TABLE'/   ;
loop (kpp,
   loop(ob, put payoff(kpp,ob):12:2);
   put /);

minobj(ob)=smin(kpp,payoff(kpp,ob));
maxobj(ob)=smax(kpp,payoff(kpp,ob));



* gridpoints are calculated as the range (difference between max and min) of
* the 2nd objective function from the payoff table
$if not set gridpoints $set gridpoints 10
Set ggr            grid points /ggr0*ggr%gridpoints%/
    grid(ob,ggr)    grid
Parameter
    gridrhs(ob,ggr) rhs of eps-constraint at grid point
    maxg(ob)      maximum point in grid for objective
    posg(ob)      grid position of objective
    firstOffMax, lastZero some counters
*    numk(ob) ordinal value of ob starting with 1
    numg(ggr)      ordinal value of g starting with 0
    step(ob)      step of grid points in objective functions
    jump(ob)      jumps in the grid points traversing;

lastZero=1; loop(km1, numk(km1)=lastZero; lastZero=lastZero+1); numg(ggr) = ord(ggr)-1;

grid(km1,ggr) = yes;
maxg(km1)   = smax(grid(km1,ggr), numg(ggr));
step(km1)   = (maxobj(km1)- minobj(km1))/maxg(km1);
gridrhs(grid(km1,ggr))$(dir(km1)=-1) = maxobj(km1) - numg(ggr)/maxg(km1)*(maxobj(km1)- minobj(km1));
gridrhs(grid(km1,ggr))$(dir(km1)= 1) = minobj(km1) + numg(ggr)/maxg(km1)*(maxobj(km1)- minobj(km1));

put / ' Grid points' /;
loop (ggr,
   loop(km1, put gridrhs(km1,ggr):12:2);
   put /);
put / 'Efficient solutions' /;

* Walk the grid points and take shortcuts if the model becomes infeasible or
* if the calculated slack variables are greater than the step size
posg(km1) = 0; iter=0; infeas=0; start=jnow;

repeat
  rhs(km1) = sum(grid(km1,ggr)$(numg(ggr)=posg(km1)), gridrhs(km1,ggr));
  solve mod_epsmethod maximizing a_objval using MIP;
  display ZZ.l,ZZ1.l,X.l,XP.l,Z.l,ZP.l,Y.l,Mu1.l,Mu2.l,Tr.l,Er.l,Mb1.l,Mb2.l,TRB.l,ERB.l,TB.l;
  iter=iter+1;
  if (mod_epsmethod.modelstat<>%ModelStat.Optimal% and
      mod_epsmethod.modelstat<>%ModelStat.Integer Solution%,
    infeas=infeas+1;
    put iter:5:0, '  infeasible' /;
    lastZero = 0; loop(km1$(posg(km1)>0 and lastZero=0), lastZero=numk(km1));
    posg(km1)$(numk(km1)<=lastZero) = maxg(km1);
  else
    put iter:5:0;
    loop(ob, put zz.l(ob):12:2);
    jump(km1)=1;
*   find the first off max (obj function that hasn't reach the final grid point).
*   If this obj.fun is k then assign jump for the 1..k-th objective functions
*   The jump is calculated for the innermost objective function (km=1)
    jump(km1)$(numk(km1)=1)=1+floor(sl.L(km1)/step(km1));
    loop(km1$(jump(km1)>1), put '   jump');
    put /;
    );
* Proceed forward in the grid
  firstOffMax = 0;
  loop(km1$(posg(km1)<maxg(km1) and firstOffMax=0),
     posg(km1)=min((posg(km1)+jump(km1)),maxg(km1)); firstOffMax=numk(km1));
  posg(km1)$(numk(km1)<firstOffMax) = 0;
  abort$(iter>1000) 'more than 1000 iterations, something seems to go wrong'
until sum(km1$(posg(km1)=maxg(km1)),1)= card(km1) and firstOffMax=0;

finish=jnow; elapsed_time=(finish-start)*60*60*24;

put /;
put 'Infeasibilities = ', infeas:5:0 /;
put 'Elapsed time: ',elapsed_time:10:2, ' seconds' / ;













































