#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 11,
  problem-number: 1,
  doc
)



  = Teilaufgabe i
  Sei $P_1 in A(V)$ beliebig, aber fest. Es gilt:
  $ arrow(f)(arrow(P_0 P_1))=arrow(f(P_0) f(P_1))=arrow(Q_0 f(P_1)) $
  Auch gilt folgende Gleichung, die $Q_1$ definiert:
  $ tilde(f)(arrow(P_0 P_1))=arrow(Q_0 Q_1) $
  Diese Festlegung für $Q_1$ ist möglich und sogar eindeutig, da:
  - Back to the Roots: Die Gruppe $V$ wirkt auf die Menge $A(V)$ (Def 4.4)
  - Bilde nun die Verknüpfung $tilde(f)(arrow(P_0 P_1)) circf Q_0$, um den Punkt $Q_1$ zu erhalten (EINDEUTIG!!!, auch Def 4.4)
  - Fertig, Feierabendbier

  Per Aufgabenstellung gilt $tilde(f)=arrow(f)$, sodass wir folgern:
  $ arrow(Q_0 f(P_1))=arrow(Q_0Q_1) $
  Nun, da wir das geklärt hätten, folgern wir aus den beiden oberen Gleichungen, dass gilt:
  $ f(P_1)=Q_0+arrow(Q_0 f(P_1)) #h(2cm) Q_1=Q_0+arrow(Q_0 Q_1) $
  Mit der Gleichheit folgt, dass gelten muss: 
  $ f(P_1)=Q_1 $
  Da $Q_1$ eindeutig ist, ist die Abbildung existent und eindeutig. #endproof 


= Teilaufgabe ii

== $f|_(A(U))$ ist affin

Sei $U_0, P in A(U)$.
$
f|_(A(U))(P) = f|_(A(U))(U_0 + smar(U_0 P)) = f(U_0 + smar(U_0 P)) \
= f(U_0) + smar(f(U_0) f(P)) = f|_(A(U))(U_0) + smar(f|_(A(U))(U_0) f|_(A(U))(P)) in W
$
Damit gilt $f|_(A(U)) in A(U, W)$.



== $smar(f|_(A(U))) = smar(f)|_U$ 
Sei $u in U$, dann gibt es $P, Q in A(U)$ mit $smar(P Q) = u$.
$
smar(f)|_(U)(u) = smar(f)|_(U)(smar(P Q)) = smar(f(P) f(Q)) = smar(f|_(A(U))(P) f|_(A(U))(Q)) = smar(f|_(A(U)))(smar(P Q)) = smar(f|_(A(U)))(u)
$

= Teilaufgabe iii

Nach 4.29 sind $A(f(U_1)),  A(f(U_2))$ affine Unterräume von $A(W)$

#zwischproof[
  $
  f(A(U)) = A(smar(f)(U))
  $
  $f(A(U)) = f(U_0 + U) = f(U_0) + smar(f)(U) = W_0 + smar(f)(U) = A(smar(f)(U))$ $checkmark$
]

$smar(f)$ ist linear. 

== $A(U_1) || A(U_2)$


$
U_1 = U_2 ==> smar(f)(U_1) = smar(f)(U_2) ==> A(smar(f)(U_1)) || A(smar(f)(U_2)) ==> f(A(U_1)) || f(A(U_2))
$

== $A(U_1) triangle.small.l A(U_2)$
Fall $U_1 subset.eq U_2$.
$
U_1 subset.eq U_2 ==> f(U_1) subset.eq f(U_2) ==> A(f(U_1) triangle.small.l A(f(U_2)) ==> f(A(U_1)) triangle.small.l f(A(U_2))
$
Die letzte Folgerung gilt, da man $A(U_1)$ als affinen Unterraum zum affinen Raum $A(U_2)$ auffassen kann und hierauf Lemma 4.29 anwenden können.

Analog für $U_2 subset.eq U_1$.

= Teilaufgabe iv

== $g circ f$ ist affin

Wir zeigen $smar(g circ f)$ linear.

Da $arrow(g)$ linear ist und $arrow(f)$ linear ist, folgt mit Satz 4.20 aus der Linearen Algebra I, dass $arrow(g) circ arrow(f)$ linear ist. Mit der Gleichheit, die wir gleich zeigen werden, folgt, dass $arrow(g circ f)$ linear ist. #endproof

== $smar(g circ f) = smar(g) circ smar(f)$

Sei $P_0, P in A(V)$
$
smar(g circ f)(smar(P_0 P)) = smar((g circ f)(P_0) (g circ f)(P))
$
$
(smar(g) circ smar(f))(smar(P_0 P)) = smar(g)(smar(f(P_0) f(P))) = smar(g(f(P_0))g(f(P))) = smar((g circ f)(P_0)(g circ f)(P))
$