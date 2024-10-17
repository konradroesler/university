#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 6,
  problem-number: 2,
  doc
)
#set par(justify: false)

Es gilt $K_m$ ist kompakt und $K_m subset RR^n$, also ist $K_m$ auch abgeschlossen. Weitherhin gilt für $m in NN$, dass $K_(m+1) subset K_m$.

Da $K_m$ kompakt ist, ist $K_m$ auch beschränkt. Sei $d$ die Standardmetrik auf $RR^n$. Dann ist $(RR^n, d)$ ein metrischer Raum. Da $K_m$ beschränkt ist, folgt $"diam"(K_m) < oo$. Für $K_m, K_(m+1)$ folgt mit $K_(m+1) subset K_m$ weitherhin $"diam"(K_(m+1)) <= "diam"(K_m)$. Betrachte $lim_(m -> oo) "diam"(K_m)$.  Da die Folge $lim_(m -> oo) "diam"(K_m)$ nach unten durch $"diam"(K_m) > 0$ beschränkt und monoton fallend ist, konvergiert die Folge. Es gilt $lim_(m -> oo) "diam"(K_m) >= 0$. 

#subhead[Fall 1:] $lim_(m-> oo) "diam"(K_m) = 0$

Mit der Vorraussetzung $K_m != emptyset$ gilt dann nach Satz 25.10 gilt dann
$
exists! p in RR^n: forall m in NN: p in K_m
$
Damit gilt 
$
sect.big_(m = 0)^oo K_m = {p} != emptyset
$

#subhead[Fall 2:] $lim_(m -> oo) "diam"(K_m) > 0$, $c in RR$.
$
"diam"(K_m) = sup{d(p,q) | p,q in K^n} > 0 <==> exists p,q in K_m: d(p, q) > 0
$
und $K_m$ beschränkt $==> "diam"(K_m) < oo$. D.h. 
$
lim_(m -> oo) "diam"(K_m) = c, quad c in RR, c > 0 \
==>^(K_(m+1) subset K_m)  exists p, q in K_m: d(p, q) = c ==>^"Metrik" p != q\
==> p, q in sect.big_(m = 0)^oo K_m ==> sect.big_(m = 0)^oo K_m != emptyset
$