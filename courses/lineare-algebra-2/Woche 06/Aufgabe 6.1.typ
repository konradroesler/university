#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 6,
  problem-number: 1,
  doc
)

= Teilaufgabe i

#subhead[a)]

Sei $u = u_1 + u_2$. Für ein $h in V^*$ gilt
$
h(u) = 0 <==> h(u_1 + u_2) = h(u_1) + h(u_2) = 0 <==> h(u_1) = 0 and h(u_2) = 0
$
also 
$
h in (U_1 + U_2)^0 <==> h in U_1^0 sect U_2^circ
$

#subhead[b)]

$
h in U_1^0 + U_2^0 <==> h_1 in U_1^0, h_2 in U_2^0  "für" h = h_1 + h_2 \ <==> forall u in U_1: h_1(u) = 0 "und" forall u in U_2: h_2(u) = 0 \
<==> forall u in (U_1 sect U_2)^0: (h_1 + h_2)(u) = 0 <==> h in (U_1 sect U_2)^0
$

#subhead[c)]

$
h in U_2^0 <==> forall u in U_2: h(u) = 0 ==>^subset.eq forall u in U_1: h(u) = 0 ==> h in U_1^0
$

= Aufgabenteil ii

Sei $B_V$ eine Basis von $V$ mit $v_i in V$. Betrachte die duale Basis $B^*$, dann existiert eine Teilmenge $B_M subset.eq B^*$, die Basis von $M$ ist. Sei $I$ eine Indexmenge, so dass $v_i^* in B_M$ für alle $i in I$ gilt. Die lineare Unabhängigkeit ist offensichtlich. Sei $h in M$, $lambda_i, alpha_i in K$, dann ist $h$ definiert durch $h(v_i) = alpha_i v_i^*(v_i) = alpha_i$, dann sei 
$
h(v) = h(sum_(i = 1)^n lambda_i v_i) = sum_(i = 1)^n lambda_i h(v_i) = sum_(i = 1)^n lambda_i alpha_i v_i^*(v_i) = sum_(i = 1)^n lambda_i alpha_i, quad v_i^* in B_M
$
Damit ist $B_M$ auch Erzeugendensystem von $M$, also ist $B_M$ Basis von $M$.

Wir konstruieren nun eine Basis von $M_0$. Sei $B_M_0$ die Menge der Basisvektoren $v_i$, für die die Abbildung $v_i^*$ nicht in $B_M$ enthalten ist. Sei $J$ eine Indexmenge, so dass $v_j in B_M_0$ für alle $j in J$ gilt. Die lineare Unabhängigkeit ist offensichtlich, da diese Menge eine Teilmenge der Basis von $V$ ist. Sei $v in M^0$. Dann gilt für $h = sum_(i in I) mu_i v_i^*$ 
$
h(v) = h(sum_(j in J) lambda_j v_j) = sum_(j in J) lambda_j h(v_j) = sum_(j in J) lambda_j sum_(i in I) mu_i v_i^*(v_j) \
= sum_(j in J) lambda_j sum_(i in I) mu_i delta_(j i) =^(i != j) 0
$
Also ist $B_M_0$ eine Basis von $M^0 subset.eq V$. Wir konstruieren nun eine Basis zu $M^0 subset.eq V^(**)$. $V$ ist isomorph zu $V^(**)$. D.h. es existiert eine Bijektion von $V$ nach $V^(**)$. Sei $f$ eine Bijektion zwischen $V$ und $V^(**)$. Dann ist $B_M_0 '$ eine Basis mit den Vektoren $f(v_j)$ für alle $j in J$ und $v_j in B_M_0$. Da $f$ bijektiv ist bildet $B_M_0 '$ eine Basis von $M^0 subset.eq V^(**)$.


= Aufgabenteil iii

Betrachte die in Teilaufgabe ii konstruierte Basis für $M$ und $M^0$. Betrachte die duale Basis $B^*$. Diese hat $n := dim(V)$ Elemente. Für $v_i^*$ und $v_i$ gilt entweder $v_i^* in B_M$ oder $v_i in B_M_0$. Also sind in den Basen insgesamt $n$ Elemente. Es folgt
$
dim(V) = dim(M) + dim(M^0)
$

#emoji.face.happy #emoji.face.goofy #emoji.hippo