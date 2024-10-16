  #import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra II\*],
  sheet-number: 4,
  problem-number: 1,
  doc
)

= Aufgabenteil i

Für diagonalisierbare Matrizen $A$ mit
$
A = S D S^(-1)
$
gilt
$
e^A = sum_(n = 0)^oo  1/n! A^n = sum_(n = 0)^oo 1/n! (S D S^(-1))^n = S sum_(n = 0)^oo 1/n! D^n S^(-1) = S e^D S^(-1) 
$
Also gilt auch, da der Binomialsatz (die erforderliche Kommutativität der Matrizen ist durch die Diagonalgestalt von D gegeben) und das Cauchy-Produkt auch für Reihen mit Matrizen gelten:
$
s^((r+s) A) &= S e^((r+s) D) S^(-1) \
&= S sum_(n = 0)^oo 1/n! ((r + s) D)^n S^(-1) \
&= S sum_(n = 0)^oo 1/n! (r D + s D)^n S^(-1) \
&=S sum_(n=0)^oo sum_(k=0)^oo (r D)^k/(k!)  (s D)^(n-k)/(n-k)! S^(-1) \
&= S sum_(n = 0)^oo 1/n! (r D)^n sum_(n= 0)^oo 1/n! (s D)^n S^(-1) \
&= S e^(r D) e^(s D) S^(-1) \
&= S e^(r D) S^(-1) S e^(s D) S^(-1) \
&= e^(r A) e^(s A)
$

#let dt = $d t$

= Aufgabenteil ii

== $y$ als Lösungsvorschlag
$
y(0) = e^(A dot 0 ) y_0 = y_0 quad checkmark
$

Für die Ableitung des Matrixexponentials $e^(A t)$ gilt
$
d/dt e^(A t) =  d/dt S e^(D t) S^(-1) = S d/dt e^(D t) S^(-1) = S d/dt mat(e^(lambda_1 t), , 0;,dots.down,;0,,e^(lambda_n t)) \
= S mat(d/dt e^(lambda_1 t),,0;,dots.down,;0,,d/dt e^(lambda_n) t) S^(-1)  = S mat(lambda_1 e^(lambda_1 t),,0;,dots.down,;0,,lambda_n e^(lambda_n t)) S^(-1) = S D e^(D t) S^(-1) \
= S D S^(-1) S e^(D t) S^(-1) = A e^(A t)
$
Damit folgt
$
d/dt y(t) = d/dt e^(A t) y_0 = A e^(A t) y_0 = A y(t) 
$

== Eindeutigkeit

Nehme die Hilfsfunktion $z(t) = e^(-A t) w(t)$. Dann gilt 
$
d/dt z(t) &= -A e^(-A t) w(t) + e^(-A t) d/dt w(t) \
&= -A e^(-A t) w(t) + e^(-A t) A w(t) \
&= (e^(-A t) A - A e^(- A t)) w(t) \
&= (S e^(-D t) S^(-1) S D S^(-1) - S D S^(-1) S e^(-D t) S^(-1)) w(t) \
&= (S e^(-D t) D S^(-1) - S D e^(-D t) S^(-1) ) w(t)  \
D "und" &e^(-D t) "sind Diagonalmatrizen und kommutieren" \
&= (S D e^(-D t) S^(-1) - S D e^(-D t) S^(-1)) w(t) \
&= 0 \
&==> z(t) = "const."
$
Da $w$ eine Lösung der DGL ist folgt
$
==> w(t) = e^(A t) y_0
$
Da dann die Bedingung für $z$ erfüllt ist
$
z(t) = e^(-A t) w(t) = e^(-A t) e^(A t) y_0 = e^((-A + A) t) y_0 = y_0 = "const."
$
#endproof

= Teilaufgabe iii

Sei $lambda$ ein Eigenwert zu $A$ und $v$ ein Eigenvektor von $A$ zum Eigenwert $lambda$. Dann gilt
$
A B v = B A v = B lambda v = lambda B v
$
Damit ist $B v$ ein Eigenvektor zum Eigenwert $lambda$. Mit $a(A, lambda) = 1 >= g(A, lambda)$ folgt $B v = mu v$. Damit ist $v$ ein Eigenvektor von $B$ und $mu$ ein Eigenwert von $B$. Für alle Eigenvektoren von $B$ folgt analog, dass diese auch Eigenvektoren von $A$ sind.
#endproof

/*
Aus der Bedingung, dass $A B=B A$ gilt, folgt, dass für alle $i,j in {1,...,n}$ gelten muss:
$ sum_(k=1)^n a_(i k) b_(k j)=a_(i 1)b_(1 j)+dots +a_(i n) b_(n j)=a_(1 j) b_(i 1)+...+a_(n j) b_(i n)=sum_(k=1)^n b_(i k) a_(k j) $

Aus dieser Gleichung kann man ablesen, dass $A$ und $B$ Diagonalgestalt haben müssen. 
*/

= Aufgabenteil iv

Sei $y (t) = e^((A + B)t)$. Eine Mögliche Lösung der Gleichung aus Aufgabenteil ii. Probe:
$
y (0) = e^((A + B) dot 0) y_0 = y_0 quad checkmark
$
$
d/dt e^((A + B) t) y_0 = (A + B) e^((A + B)t) y_0 = (A + B) y(t) quad checkmark
$


Sei $w (t) = e^(A t) e^(B t) y_0$ eine weitere mögliche Lösung der Gleichung aus Aufgabenteil ii. Probe:
$
w (0) = e^(A dot 0) e^(B dot 0) y_0 = y_0 quad checkmark
$
$
d/dt e^(A t) e^(B t) y_0 = A e^(A t) e^(B t) y_0 + e^(A t) B e^(B t) y_0 = (A + B) e^(A t) e^(B t) y_0 = (A + B) w(t) quad checkmark
$
Aus der Eindeutigkeit der Lösung von Teilaufgabe ii folgt 
$
y(t) = w(t) <==> e^(A+B) = e^A e^B
$
#endproof
