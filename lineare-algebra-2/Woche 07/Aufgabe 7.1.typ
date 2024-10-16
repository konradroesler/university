#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra  II\*],
  sheet-number: 7,
  problem-number: 1,
  doc
)
#text(fill: red,[Verrechnet, weil -16 zu +16 in der Matrix wurde...])

Wir unterteilen unsere Lösung in sechs Schritte:

= Berechnung des Eigenwerts (hier: singular)
Wir definieren die Matrix $A':=A-lambda I_5$, mit deren Hilfe wir die Eigenwerte bestimmen:
$ A'=mat(
  4-lambda,1,0,0,0;
  -4,-lambda,0,0,0;
  -16,-8,4-lambda,0,1;
  8,4,0,2-lambda,0;
  32,16,-4,0,-lambda) $

Man bilde die Matrix $A''$ durch Vertauschen der ersten und zweiten Zeile sowie durch Vertauschen der dritten und fünften Zeile:
$ A''=mat(
  -4,-lambda,0,0,0;
  4-lambda,1,0,0,0;
 32,16,-4,0,-lambda;
  8,4,0,2-lambda,0;
  -16,-8,4-lambda,0,1) $
Es gilt $det(A')=--det(A'')=det(A'')$.

Nun bilde man die Matrix $A'''$ durch Addition des $lambda$-fachen der zweiten Zeile und durch Addition des $lambda$-fachen der fünften Zeile zur dritten Zeile:
$ A''=mat(
  -4+4lambda-lambda^2,,0,0,0;
  4-lambda,1,0,0,0;
 32-16 lambda,16-8lambda,-4+4lambda-lambda^2,0,0;
  8,4,0,2-lambda,0;
  -16,-8,4-lambda,0,1) $
Es gilt $det(A''')=det(A'')$.
Nun können wir die Determinante von $A'''$, die gleichzeitig das charakteristische Polynom von $A$ ist, an der Hauptdiagonale ablesen:
$ p_A(lambda)=(-lambda^2+4 lambda -4)^2 dot 1^2 dot (2-lambda)=((lambda-2)^2)^2 dot (-(lambda-2))=-(lambda-2)^5  $
Daraus folgt, dass $A$ nur den Eigenwert $lambda=2$ hat und es gilt $a(A,2)=5$.
  
= Angabe einer Hilfsmatrix B
Sei $B$ wie folgt definiert:
$ B=mat(
  2,1,0,0,0;
  -4,-2,0,0,0;
  -16,-8,2,0,1;
  8,4,0,0,0;
  32,16,-4,0,-2) $
  Es gilt: $B=A-2 I_5$.

= Berechnung des Nilpotenzindexes
Man kann berechnen, dass gilt: $B^4=0 in RR^(5,5)$.

Es gibt auch einen Vektor $v$ in $RR^5$, für den gilt $B^3 v eq.not 0$, sodass sich ein Nilpotenzindex von $4$ ergibt.

So ein Vektor ist beispielsweise der Vektor $v:=vec(1,0,0,0,0)$, für den gilt:
$ B v=vec(2,-4,16,8,32) #h(5mm),#h(5mm) B^2 v=vec(0,0,128,0,-128) #h(5mm),#h(5mm) B^3 v=vec(0,0,128,0,-256) $

= Angabe einer Basis des Krylovraums
Der sich hierdurch ergebende Krylovraum $cal(K)_4 (B, v)$ der Dimension $4$ hat die folgende Basis:
$ C_(cal(K)_4 (B,v))={vec(0,0,128,0,-256),vec(0,0,128,0,-128),vec(2,-4,16,8,32), vec(1,0,0,0,0)} $
Dies ist der Fall, da diese Vektoren per Berechnungsgrundlage im Krylov-Raum liegen der Dimension liegen. Ihre lineare Unabhängigkeit überlegt man sich leicht, indem man die linken beiden Vektoren betrachtet (linear unabhängig aufgrund der dritten und fünften Komponente), dann den rechten Vektor betrachtet (linear unabhängig von den beiden anderen Vektoren aufgrund der ersten Komponente) und schlussendlich den Vektor rechts der Mitte betrachtet (linear unabhängig von den anderen Vektoren aufgrund der zweiten Komponente). 

= Bestimmung des B-invarianten Unterraums
Für $mu eq.not 0$ ist der Vektor $(0,0,0,mu,0)^T$ ist Eigenvektor von $B$ zum Eigenwert $0$, da gilt:
$ mat(
  2,1,0,0,0;
  -4,-2,0,0,0;
  -16,-8,2,0,1;
  8,4,0,0,0;
  32,16,-4,0,-2) vec(0,0,0,mu,0)=vec(0,0,0,0,0)=0 dot vec(0,0,0,mu,0) $

  Folglich bildet $"Span"{(0,0,0,1,0)^T}$ einen B-invarianten Unterraum und ${(0,0,0,1,0)^T}$ eine Basis von diesem Unterraum. 

= Angabe der Transformationsmatrix und der JNF

Schreiben wir all unsere erhaltenen Basisvektoren schön sauber hintereinander zeilenweise in eine Matrix, so erhalten wir die Transformationsmatrix $S$:

$ S:=mat(0,0,2,1,0;0,0,-4,0,0;128,128,16,0,0;0,0,8,0,1;-256,-128,32,0,0) $

Die Jordannormalform-Matrix $J$ ist wenig überraschend genau die, die wir aufgrund der Eigenwerte und der Dimensionen der Krylov-Räume erwarten: Einmal ein Jordan-Block der Größe $4$ und einmal ein Jordan-Block der Größe $1$:

$ J:=mat(2,1,0,0,0;0,2,1,0,0;0,0,2,1,0;0,0,0,2,0;0,0,0,0,2) $

Nun kann man mit Matrixcalc oder anderen Programmen seiner Wahl nachrechnen, dass gilt:
$ J=S^(-1) A S $ #endproof