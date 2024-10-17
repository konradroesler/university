#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 11,
  problem-number: 3,
  doc
)

= Teilaufgabe i

Wir nutzen die Notation aus Definition 4.3 zur Beschreibung der Bahnen:
$ W_P=W + P={P + w|w in W} $
$ W_Q=W + Q={Q + w|w in W} $

Per Satz 3.38 aus der Linearen Algebra $I^*$ bei Prof. Walther ist $W$ ein Unterraum von $V$. Somit sind $W_P$ und $W_Q$ nach Definition 4.13 affine Unterräume. 

Diese Mengen sind nach Definition 4.17 parallel, da jeweils $W$ der zugrundelegende Untervektorraum ist.
#endproof 

= Teilaufgabe ii
Wir haben die Freude, Existenz und Eindeutigkeit zu beweisen.

== Existenz des Schnittes
Es gilt aufgrund der Komplementeigenschaft, dass $U+W=V$ gilt. Folglich gilt mit Lemma 4.21. für beliebige Punkte $P_U in A(U)$ und $P_W in W_P$, dass gilt:
$ arrow(P_U P_W) in V $
Hieraus folgt dann mit besagtem Lemma, dass der Schnitt von $A(U)$ und $W_P$ nicht leer ist. $checkmark$

== Eindeutigkeit des Schnittes
Sei $P_W in A(U) sect W_P$. Dann gilt:
$ A(U)=P_W+u, #h(5mm) u in U $
$ W_P=P_W+w , #h(5mm) w in W $
Hier haben wir für $W_P$ die Schreibweise als affiner Unterraum gewählt, da wir in Teilaufgabe i gezeigt haben, dass $W_P$ ein affiner Unterraum ist. Ferner wissen wir, dass wir als Aufpunkt des affinen Unterraums einen beliebigen Punkt aus diesem wählen können, weshalb wir $P$ mit $P_W$ ersetzt haben. 

Für alle Punkte $P_W ' in A(U) sect W_P$ gilt nun:
$ exists u in U, w in W: P_W '=P_W+u=P_W+w ==> arrow(P_W P_W ')=u=w $
Da $W$ das Komplement zu $U$ ist, gilt:
$ u=w ==> u=w=0 ==> arrow(P_W P_W ')=0 ==> P_W=P_W ' $
Somit ist $P_W$ in der Tat eindeutig. $checkmark$

= Teilaufgabe iii

Wir interpretieren die Funktion so, dass jeder Punkt $P in A(V)$ auf den eindeutig zugehörigen Punkt $P_W$ abgebildet wird, der eindeutige Schnittpunkt der Bahn von $P$ über ein festes $W$ sowie des gegebenen $A(U)$. 

Wir prüfen, ob $f$ affin ist, ehe wir uns um die Surjektivität kümmern.

== Affin
Seien $P_1$,$P_2$,$P_3$$in A(V)$ beliebig.

Per Definition 4.25 müssen wir prüfen, ob die folgende Abbildung linear ist:
$ arrow(pi): V -> U, arrow(pi) (arrow(P_1 P_2))=arrow(pi(P_1) pi(P_2))  $

=== Addition
Es gilt:
$ arrow(pi) (arrow(P_1 P_2)+arrow(P_2 P_3))=arrow(pi) (arrow(P_1 P_3))=arrow(pi(P_1)pi(P_3))=arrow(pi(P_1)pi(P_2))+arrow(pi(P_2)pi(P_3))=arrow(pi)(arrow(P_1P_2))+arrow(pi)(arrow(P_2 P_3)) $

=== Skalare Multiplikation

$ pi(P_2)=pi(P_1)+u ==> pi(tilde(P_2))=pi(P_1)+lambda u $
Aufgrund der Surjektivität (siehe nächsten Abschnitt) ist $pi(tilde(P_2))$ wohldefiniert und es existiert ein $tilde(P_2)$, welches diese Bedingung erfüllt. Es gilt:
$ lambda arrow(pi)(arrow(P_1 P_2))=lambda (arrow(pi(P_1) pi(P_2)))=arrow(pi(P_1)pi(tilde(P_2)))=arrow(pi)(arrow(P_1 tilde(P_2)))=arrow(pi)(lambda arrow(P_1 P_2)) $

/*
=== Alt
Wir fangen mit einer Zwischenüberlegung an:
#zwischproof[Wir erinnern uns an Aufgabenblatt 10, Aufgabe 2 (gekürzt):

"Sei K Körper [...], $A(V)$ ein affiner Raum über einem K-Vektorraum V und $A(U) subset.eq A(V)$. [...] Dann sind folgende Aussagen äquivalent: 
- Die Menge $A(U)$ ist ein affiner Unterraum von $A(V)$. 
- Der Schwerpunkt beliebiger Punkte aus $A(U)$ mit beliebigen relativen Massen liegt wieder in $A(U)$ [...]  "]

Per Definition der Abbildung $pi_W$ gilt für beliebige $P_1,P_2 in A(V)$, dass $pi(P_1),pi(P_2) in A(U)$ gilt. 

Auch gilt mit $lambda in K$:
$ lambda arrow(pi)(arrow(P_1 P_2))=lambda arrow(pi(P_1) pi(P_2))=lambda arrow(pi(P_1)pi(P_2))+mu arrow(pi(P_1)pi(P_1)) $

Dies wenden wir nun an! Die obere Gleichung ist für ein beliebiges $mu in K$ wahr, sodass wir $mu:=1-lambda$ wählen können. Es folgt, dass auch $arrow(pi)(lambda arrow(P_1 P_2)) in A(U)$ gilt.

Da $P_1,P_2,P_3$ und $lambda$ beliebig gewählt waren, folgt die Linearität der Abbildung $arrow(pi)$ und somit die Affinität von $pi$.*/

== Surjektivität
Für jedes $P in A(U)$ existiert ein $W_P$ (nämlich die Bahn von genau diesem $P$ unter $W$), sodass gilt:
$ P in A(U) sect W_P $
Somit folgt, dass gilt: ${P_W|P in A(U)} subset.eq A(U)$.

Es gilt für jedes $P_W in A(U)$:
$ pi_W (P_W)=P_W $
Dies ist der Fall, da wir bewiesen haben, dass für ein beliebiges $P_W in A(V)$ der Schnitt von der Bahn von $P$ unter $W$ und $A(U)$ eindeutig ist, d.h. $P_W$ ist ein Fixpunkt von $pi_W$. Es folgt die Surjektivität der Funktion. $checkmark$

= Teilaufgabe iv

== Bijektivität der Abbildung
Wir spendieren uns folgende Hilfsabbildung: $ tilde(pi)_W: A(V) -> A(U_2), Q |-> Q_W $
Hierbei bezeichne $Q_W$ den nach Teilaufgabe ii eindeutig definierten Schnittpunkt von $A(U_2)$ und $W_Q$. Nach Teilaufgabe iii ist diese Abbildung affin und surjektiv. 

Aus dieser Hilfsabbildung lernen wir vor allem, dass zu jedem Punkt $Q_W in A(U_2)$ ein $W_Q$ existiert, sodass $Q_W in W_Q sect A(U_2) $ gilt.

Nun kann man die Abbildung $ pi|_A(U_2): A(U_2) -> A(U), Q_W |-> P_W $ betrachten. Aus Teilaufgabe i wissen wir, dass $W_P$ und $W_Q$ parallele affine Unterräume von $A(V)$ sind, sodass wir mit dem Dimensionssatz $pi|_A(U_2)$ als Bijektion auffassen können.$checkmark$

== Affinheit der Abbildung

Mit der Affinheit (nicht zu verwechseln mit der Affinität) von $pi_W$, welche in Teilaufgabe iii gezeigt wurde, folgt mit Aufgabe 1, Teilaufgabe ii von diesem Übungsblatt, dass $pi_W|_(A(U_2))$ affin ist. #endproof

/*


$ pi_W|_A(U_2): A(U_2) -> A(U), P |-> P_W  $
Per Definition 4.25 müssen wir prüfen, ob die folgende Abbildung für alle $P in A(U_2)$ linear ist:
$ arrow(pi)|_U_2: U_2 -> U, arrow(pi) (arrow(P_1 P_2))=arrow(pi(P_1) pi(P_2))  $

=== Addition
Sei $P_1 in A(U_2)$ und $v,w in U_2$ beliebig. Nun definieren wir:
$ P_2:=P_1+v ==> v=arrow(P_1 P_2) $
$ P_3:=P_2+w ==> w=arrow(P_2 P_3) $
Nun gilt:
$ arrow(pi) (v)+arrow(pi) (w)=arrow(pi (P_1) pi(P_2))+arrow(pi(P_2) pi(P_3))=arrow(pi(P_1)pi(P_3))=arrow(pi)(arrow(P_1 P_3))=arrow(pi)(arrow(P_1 P_2)+arrow(P_2 P_3))=arrow(pi)(v+w) $
Dies beweist die Additionseigenschaft der linearen Abbildung.

=== Skalare Multiplikation

$ pi(P_2)=pi(P_1)+u ==> pi(tilde(P_2))=pi(P_1)+lambda u $
Aufgrund der bereits bewiesenen Bijektivität ist $pi(tilde(P_2))$ wohldefiniert und es existiert ein eindeutiges $tilde(P_2)$, welches diese Bedingung erfüllt. Es gilt:
$ lambda arrow(pi)(arrow(P_1 P_2))=lambda (arrow(pi(P_1) pi(P_2)))=arrow(pi(P_1)pi(tilde(P_2)))=arrow(pi)(arrow(P_1 tilde(P_2)))=arrow(pi)(lambda arrow(P_1 P_2)) $

#text(fill: red,[Auch nicht toll, naja, fertig ist fertig ist fertig])


#endproof
