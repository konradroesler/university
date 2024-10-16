#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 3,
  problem-number: 3,
  doc
)

= Teilaufgabe 
Sei $A:=mat(a,b;b,c)$ mit $a,b,c in RR$. 

Wenn $b=0$ gilt, ist $A$ in Diagonalgestalt und es gibt nichts weiter zu zeigen. Sei also $b eq.not 0$. 

Nun berechnen wir das charakteristische Polynom der Matrix $A$ unter Anwendung der Leibniz-Formel:
$ P_A (lambda)=det(A-lambda I_2)=det(mat(a-lambda,b;b,c-lambda))=(a-lambda)(c-lambda)-b^2 $

/*
$ ==> P_A (lambda)=lambda^2-(a+c)lambda+(a c-b^2) $
Setzen wir nun $P_A (lambda)$ gleich Null, können wir die p-q-Formel anwenden und erhalten:
$ lambda=(a+c)/2 plus.minus sqrt((a+c)^2/4-a c+b^2)=(a+c)/2 plus.minus sqrt((a^2-2a c+c^2)/4+b^2) $
$ ==> lambda=(a+c)/2 plus.minus sqrt((a-c)^2/4+b^2) $
Somit folgt $ P_A (lambda)=(lambda-(a+c)/2 + sqrt((a-c)^2/4+b^2))(lambda-(a+c)/2 - sqrt((a-c)^2/4+b^2)) $
Da die Terme unter der Wurzel aufgrund der Quadrate immer nichtnegativ sind, sind die Nullstellen des charakteristischen Polynoms und damit auch die Eigenwerte dessen reel. */

Wir berechnen nun die geometrische und algebraische Vielfalt von unseren beiden Nullstellen des charakteristischen Polynoms. 

== Geometrische Vielfachheit
Es gilt für alle zu $A$ gehörenden Eigenwerte $lambda'$: $ g(A,lambda')=dim(Eig(A,lambda'))=2-r g(A-lambda' I_2)=2-r g(mat(a-lambda',b;b,c-lambda')) $
Die geometrische Vielfachheit ist 2, wenn diese Matrix die Nullmatrix ist. Dies bedeutet, dass gilt: $b=0$ und $a=c=lambda'$. Dies steht jedoch im Widerspruch zu unserer Annahme, dass $b eq.not 0$ gilt. Folglich existiert kein $lambda'$, sodass die geometrische Vielfachheit im Sinne dieses Beweises gleich 2 wäre.

Die geometrische Vielfachheit ist 1, wenn eine Spalte von einer anderen Spalte linear abhängig ist. 
In diesem Fall müsste $det(A-lambda' I_2)=0$ gelten. Hieraus folgt direkt mit der Formel von Leibniz:
$ b^2=(a-lambda')(c-lambda') $

== Algebraische Vielfachheit
Sei $lambda'$ ein Eigenwert zu $A$. Dies implizert, dass gilt: $a(A,lambda')>=1$ und $g(A,lambda')>=1$. 

Wir beweisen, dass für $b eq.not 0$ $lambda'$ eine algebraische Vielfachheit von 1 hat.

Hierzu formen wir das charakteristische Polynom weiter um und erhalten:

$ P_A (lambda)=lambda^2-(a+c)lambda+(a c-b^2) $
Setzen wir nun $P_A (lambda)$ gleich Null, können wir die p-q-Formel anwenden und erhalten:
$ lambda=(a+c)/2 plus.minus sqrt((a+c)^2/4-a c+b^2)=(a+c)/2 plus.minus sqrt((a^2-2a c+c^2)/4+b^2) $
$ ==> lambda=(a+c)/2 plus.minus sqrt((a-c)^2/4+b^2) $
Somit folgt $ P_A (lambda)=(lambda-(a+c)/2 + sqrt((a-c)^2/4+b^2))(lambda-(a+c)/2 - sqrt((a-c)^2/4+b^2)) $
Da die Terme unter der Wurzel aufgrund der Quadrate immer nichtnegativ sind, sind die Nullstellen des charakteristischen Polynoms und damit auch die Eigenwerte dessen reell.

Wir sehen auch, dass eine doppelte Nullstelle und damit eine algebraische Vielfachheit von 2 nur dann auftreten kann, wenn gilt:
$ sqrt((a-c)^2/4+b^2)=0 $
Da sowohl $(a-c)^2/4 >=0$ wie auch $b^2>=0$ gilt, ist diese Formel nur erfüllt, wenn $(a-c)^2/4=b^2=0$ und somit insbesondere $b=0$ gelten würde. Dies steht im Widerspruch zur Festlegung, dass $b eq.not 0$ gelten muss! Daher haben alle Eigenwerte $lambda'$ eine Vielfachheit von 1, wenn $b eq.not 0 $ gilt. Hieraus folgt direkt:
$ a(A,lambda')=1 $



== Folgerungen
Da die geometrische Vielfachheit der einzelnen Eigenwerte immer gleich der algebraischen Vielfachheit der einzelnen Eigenwerte ist, die Eigenwerte Elemente von $RR$ sind und das charakteristische Polynom in zwei Linearfaktoren zerfällt, findet Satz 2.2 Anwendung: $A$ ist diagonalisierbar. #endproof

/*= Teilaufgabe
Gegeben sei die Matrix $A$ aus der Aufgabenstellung mit Matrizeinträgen $a_(i j)$
Man betrachte nun $tilde(A) in RR^(n.n)$ mit Matrizeiträgen $tilde(a)_(i j):=R e(a_(i j))$. Da für alle $i,j in {1,...,n}$ gilt: $I m(a_(i j)=0)$ folgt: $A=tilde(A)$. #text(fill: purple, [Insbesondere ist $tilde(A)$ auch diagonalisierbar ]) und $A$ und $tilde(A)$ haben die gleichen Eigenwerte.

Nach Satz 2.2 zerfällt das charakteristische Polynom von $tilde(A)$ somit in $n$ Linearfaktoren über $RR$ mit Eigenwerten $lambda_1$,...,$lambda_n$ $in RR$. Da $tilde(A)$ nur vom Grad $n$ ist, können im charakteristischen Polynom von $tilde(A)$ somit auch keine weiteren (u.U. sogar komplexe) Nullstellen existieren, die zu komplexen Eigenwerten führen könnten. Somit hat $tilde(A)$ nur reellwertige Eigenwerte.

Da $A=tilde(A)$ gilt, hat somit auch $A$ nur reelwertige Eigenwerte, d.h. für alle Eigenwerte $lambda$ von $A$ gilt $I m(lambda)=0$. #endproof*/

= Teilaufgabe
Wir beweisen per vollständiger Induktion, dass alle symmetrische reellwertige Matrizen $tilde(A)_n in RR^(n,n)$ triangulierbar sind.

Induktionsanfang: $n=1$: Die Matrix befindet sich in Diagonalgestalt. $checkmark$

Induktionsvoraussetzung: Sei $tilde(A)_(n-1) in R^(n-1,n-1)$ triangulierbar.

Induktionsbehauptung: Dann ist $tilde(A)_n in R^(n,n)$ triangulierbar. 

Induktionsschritt: Da $tilde(A)_n$ symmetrisch ist, existiert ein $b in RR^(n-1)$ und ein $c in RR$, sodass gilt:
$ A_n=mat(tilde(A)_(n-1),b;b^T,c) $
Durch Zeilenumformungen innerhalb der ersten $n-1$ Zeilen bringen wir $tilde(A)_(n-1)$ in obere Dreiecksgestalt und erhalten somit auch ein umgeformtes $b'$. Nun können wir durch $n-1$-maliges Addieren eines Vielfachen der ersten $n-1$ Zeilen zur letzten Zeile die Matrix so weit umformen, dass $b''^T=arrow(0)$ gilt. Hiermit erhalten wir auch ein verändertes $c'$. Jedoch ist die Matrix $tilde(A)_n$ durch Elementarumformungen in obere Dreiecksgestalt gebracht worden. Somit ist auch $tilde(A)_n$ triangulierbar. $checkmark$

Nach Satz 2.7 zerfällt das charakteristische Polynom in Linearfaktoren über $RR$. 

Gegeben sei nun die Matrix $A$ aus der Aufgabenstellung mit Matrizeinträgen $a_(i j)$
Man betrachte nun $tilde(A) in RR^(n.n)$ mit Matrizeiträgen $tilde(a)_(i j):=R e(a_(i j))$. Da für alle $i,j in {1,...,n}$ gilt: $I m(a_(i j)=0)$ folgt: $A=tilde(A)$. Insbesondere ist $tilde(A)$ auch triangulierbar und $A$ und $tilde(A)$ haben die gleichen Eigenwerte. Da $A=tilde(A)$ gilt, hat somit auch $A$ nur reelwertige Eigenwerte, d.h. für alle Eigenwerte $lambda$ von $A$ gilt $I m(lambda)=0$. #endproof



