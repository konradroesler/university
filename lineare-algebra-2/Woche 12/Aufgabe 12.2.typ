#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Analytische Geometrie  II\*],
  sheet-number: 12,
  problem-number: 2,
  doc
)

= Teilaufgabe i

== Existenz
Es gilt per Aufgabenstellung $arrow(f)=lambda "Id"_V$, d.h. für zwei beliebige Punkte $P,Q in A(V)$ gilt:
#math.equation(block: true, numbering: "(1)", $ arrow(f)(arrow(P Q))=arrow(f(P) f(Q))=lambda arrow(P Q) <==> f(Q)=f(P)+lambda arrow(P Q) $)


Nun müssen wir nur noch zeigen, dass unter den gegebenen Voraussetzungen ein Fixpunkt $P$ mit $P=f(P)$ existieren muss. 

=== Existenz des Fixpunktes
Wir betrachten zuerst den Fall $lambda<1$.

Wir wählen einen komplett beliebigen Punkt $P in A(V)$ und bilden eine affine Gerade $A(U_P)$, die die affinen Punkte $P$ und $f(P)$ enthält. Wir nennen den dieser affinen Gerade zugrundeliegenden eindimensionalen Unterraum $U_P$ und definieren $u_1:=arrow(P f(P)) in A(U_P)$.

Nun wollen wir zeigen, dass $f(f(P))$ auch in $A(U_P)$ liegt. Es gilt per Definition der Dilation:
$ f(f(P))=f(P)+lambda arrow(P f(P))=f(P)+lambda u_1 ==> f(f(P)) in A(U_P) $
Definiert man nun $u_2:=lambda u_1$, so kann man induktiv für alle $n in NN$ zeigen, dass gilt:
$ f^n (P)=f(P)+lambda^(n-1) u_1 in A(U_P) $

Wählen wir nun einen Punkt $Q$, für den $Q in.not A(U_P)$ gilt. Es gilt analog:
$ f^n (Q)=f(Q)+lambda^(n-1) arrow(Q f(Q)) $

Nun berechnen wir für $n -> infinity$ den Abstand $arrow(f^n (P) f^n (Q))$:
$ f^n (Q)=f^n (P)+arrow(f^n (P) f^n (Q)) $
Das n-fache Anwenden von Gleichung (1) ergibt (mit $lambda<1$ und $n -> infinity$:
$ f^n (Q)=f^n (P)+lambda^(n) arrow(P Q) ==> f^n (Q)=f^n (P) $
Da $P$ und $Q$ als einzige Bedingung hatten, nicht auf der gleichen affinen Gerade zu liegen, folgt, dass sich alle affinen Geraden in der Dilationsmenge mit $lambda<1$ in einem Punkt schneiden.

Für diesen Schnittpunkt gilt: $f^n (Z)=Z ==> f(Z)=Z$. Somit haben wir die Existenz des Fixpunktes für $lambda<1$ gezeigt. $checkmark$

Für den Fall $lambda>1$ wenden wir die Bijektivität von $f$ an: Bilde die Umkehrfunktion $f^(-1)$ und konstruiere komplett analog zwei Geraden von je einem Punkt und ihren Funktionswerten. Es folgt, dass dann gilt:
$ f^(-1)^n (Q)=f^(-1)^n (P)=lambda^(-n) arrow(P Q) $
Mit $lambda>1$ folgt wieder unser Schnittpunkt, für den auch wieder $f(Z)=Z$ folgt. Somit haben wir auch einen Fixpunkt vorliegen, wenn $lambda>1$ gilt. $checkmark$

Es folgt die Aussage, dass ein $Z in A(V)$ und ein $lambda in K$ existiert, sodass gilt:
$ f(P)=Z+lambda arrow(Z P) $

== Eindeutigkeit
Wir müssen die Eindeutigkeit des Zentrums und die Eindeutigkeit des Skalierungsfaktors in diesem Abschnitt diskutieren.
=== Eindeutigkeit des Zentrums
Angenommen, es gäbe zwei Zentren $Y$ und $Z$ mit $f(Y)=Y$ und $f(Z)=Z$. Dann gilt:
$ f(Y)=Z+lambda arrow(Z Y) ==> Y=Z+lambda arrow(Z Y) ==> lambda=1 #h(2mm) #emoji.lightning $
Dies ist ein Widerspruch zu $f in D(V) without T(V)$, da $lambda$ explizit ungleich 1 sein soll. $checkmark$

=== Eindeutigkeit der Skalierung
Angenommen, es gäbe zwei Skalierungen $lambda_1$, $lambda_2$ zu einem gegebenen $f$. Dann folgt für ein Zentrum $Z$ und einem beliebigen $P in A(V)$:
$ Z+lambda_1 arrow(Z P)=f(P)=Z+lambda_2 arrow(Z P) ==> lambda_1 arrow(Z P)=lambda_2 arrow(Z P) ==> lambda_1=lambda_2 $
Somit ist auch die Eindeutigkeit des Skalierungfaktors bewiesen. $checkmark$ #endproof


= Teilaufgabe ii

Wir nehmen an, dass die Funktionen $f$ und $g$ das gleiche Zentrum $Z$ haben.

Nun gilt:
$ g circ f(P)=g(Z+lambda_f arrow(Z P))=Z+lambda_g arrow(Z (Z+lambda_f arrow(Z P )))=Z+lambda_g lambda_f arrow(Z P)=Z+arrow(Z P) $

#zwischproof[Wir betrachten den eventuell kontroversen vorletzten Umformungsschritt etwas genauer:

Es gilt nach Lemma 4.10,4):
$ Z+lambda_f arrow(Z P)=Z+arrow(Z (Z+lambda_f arrow(Z P))) $
Mit Lemma 4.10,1) folgt, dass gilt:
$ lambda_f arrow(Z P)=arrow(Z (Z+lambda_f arrow(Z P))) $
Erweiterung durch Multiplikation beider Seiten mit $lambda_g$ ergibt:
$ lambda_g dot lambda_f arrow(Z P)=lambda_g arrow(Z (Z+lambda_f arrow(Z P))) $
Dies rechtfertigt die eventuell kontroverse Umformung. 
]
Hieraus folgt mit der Definition der Translation, dass $g circ f in T(V)$ gilt. #endproof

