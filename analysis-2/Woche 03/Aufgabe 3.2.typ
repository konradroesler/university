#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 3,
  problem-number: 2,
  doc
)

= Teilaufgabe a)

$
d_"paris" (x,y) := cases(&0 &"falls" x = y, &d_2 (x,0) +d_2 (0,y)"," quad&"sonst.")
$
#subhead[M1]

Für $x = y$ ist die Aussage trivial, sei also $x != y$

$
d_"paris" (x,y) = 0 <==> d_2 (x,0) + d_2 (0, y) = 0 <==> sqrt(x_1^2 + x_2^2) + sqrt(y_1^2 + y_2^2) = 0 \
<==> x = y = 0
$

#subhead[M2]

Für $x = y$ ist die Aussage trivial, sei also $x != y$

$
d_"paris" (x, y) = d_2 (x, 0) + d_2 (0, y) = d_2 (0, y) + d_2 (x, 0) = d_"paris" (y, x)
$

#subhead[M3]

$
d_"paris" (x, z) <= d_"paris" (x, y) + d_"paris" (y, z)
$

Für $x = z$ ist die Aussage trivial, sei also $x != z$. Fall 1: $x = y$. Dann gilt
$
d_"paris" (x, z) = 0 + d_"paris" (y, z) = d_"paris" (x, z)
$
und analog für $y = z$. Sei also $x != y$ und $y != z$.
$
d_2 (x, 0) + d_2 (0, z) <= d_2 (x, 0) + d_2 (0, y) + d_2 (y, 0) + d_2 (0, z) \
==>  0 <= 2 d_2 (0, y) "w.A."
$
#endproof

#subhead[Skizze]

#figure(image("bilder/skizze1.jpg", width: 50%))

= Teilaufgabe b)

$
d_"Fluss" (x, y) = cases(&0 &"falls" x = y, &abs(x_1) + abs(y_1) + abs(x_2 - y_2) quad &"sonst.")
$

#subhead[M1]

Für $x = y$ ist die Aussage trivial. Sei also $x != y$.
$
d_"Fluss" (x, y) = 0 <==> abs(x_1) + abs(y_1) + abs(x_2- y_2) = 0 \ 
<==> abs(x_1) = 0 and abs(y_1) = 0 and abs(x_2- y_2) = 0 <==> x =y = 0
$

#subhead[M2]

Für $x = y$ ist die Aussage trivial. Sei also $x != y$.
$
d_"Fluss" (x, y) = abs(x_1) + abs(y_1) + abs(x_2 - y_2) = abs(y_1) + abs(x_1) + abs(y_2 - x_2) = d_"Fluss" (y, x)
$

#subhead[M3]

$
d_"Fluss" (x, z) <= d_"Fluss" (x, y) + d_"Fluss" (y, z)
$
Für $x = z$ ist die Aussage trivial, sei also $x != z$. Sei $x = y$
$
d_"Fluss" (x, z) <= 0 + d_"Fluss" (y, z) = d_"Fluss" (x, z)
$
und analog für $y = z$. Sei also $x != y$ und $y != z$. Dann gilt 
$
abs(x_1) + abs(z_1) + abs(x_2 - z_2) <= abs(x_1) + abs(y_1) + abs(x_2 - y_2)  +abs(y_1) + abs(z_1) + abs(y_2 - z_2) \
==> abs(x_2 - z_2) = abs(x_2  - y_2 + y_2 - z_2) <=  2 abs(y_1) + abs(x_2 - y_2) + abs(y_2 - z_2)
$
#endproof

#subhead[Skizze]

#figure(image("bilder/skizze2.jpg", width: 50%))

= Teilaufgabe c)

#bold[Def.] Ein Punkt $m$ in einer Menge $M$ heißt #bold[isoliert], wenn gilt
$
forall epsilon > 0: B_epsilon (m) sect M = {m}
$

In der euklidischen Metrik ist kein Punkt isoliert. In der Paris-Metrik ist jeder Punkt $x != 0$ isoliert.

Beweis:

Sei $x != 0$. Dann sei $epsilon < (d_"Paris" (x, 0))/2 = (d_2 (x, 0))/2$. Dann sei $y in B_epsilon (x)$. Es gilt $d_"Paris" (x, y) = d_2 (x,0) + d_2 (0, y) > epsilon$. Das ist ein Widerspruch $arrow.zigzag$. Also sind alle Punkte $x != 0$ isoliert und somit alle Mengen der Form ${x}$ offene Menge.

In der Fluss-Metrik sind alle Punkte mit $x$ mit $x_1 != 0$ isoliert. Sei $x$ ein Punkt mit $x_1 != 0$ und $epsilon < abs(x_1)$. Dann sei $y in B_epsilon (x)$. Es gilt $d_"Fluss" (x, y) = abs(x_1) + abs(y_1)  + abs(x_2 -y_2) > epsilon$. Das ist ein Widerspruch $arrow.zigzag$. Also sind alle Punkte $x$ mit $x_1 != 0$ isoliert und alle Mengen der Form ${x}$ eine offene Menge.

Sei nun $x in M$ mit $x_1 = 0$. Sei $y in M$ ein Punkt mit $y_1 = 0$ und $y_2 = x_2 + epsilon/2$ dann ist $d_"Fluss" (x, y) = abs(x_2 -y_2) = epsilon/2 < epsilon$. Also gilt für alle $epsilon$: $B_epsilon (x) sect M = {x, y}$. $==>$ $x$ ist nicht isoliert und somit die Menge der Form ${x}$ auch keine offene Menge.

$==>$ Keine zwei der drei Metriken haben somit den selben Begriff der offenen Menge.