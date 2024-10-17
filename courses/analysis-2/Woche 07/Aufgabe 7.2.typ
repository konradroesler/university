#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 7,
  problem-number: 2,
  doc
)

= Teilaufgabe a

Nach Definition gilt 
$
"dist"_A (x) := d(p, A) := inf{d(x,q) | q in A}
$
Die zweite Gleichheit folgt also direkt aus der Definittion. Sei $y in A$ mit $d(x, y) = inf{d(x, q) | q in A}$. Dann gilt im $RR^n$
$
norm(x - y) = d(x, y) = inf{d(x,q) | q in A} = "dist"_A (x)
$
Also gilt auch die erste Gleichheit. Da $A$ nichtleer ist, ist auch ${d(x, q) | q in A}$ nicht leer. Also existiert auch das Infimum. Nach Definition existiert dann $y$ mit 
$
norm(x-y) = "dist"_A (x) = d(x,A)
$

= Teilaufgabe b

Sei $n = 1$, $A = [-2, -1] union [1, 2]$ und $x = 0$, dann ist $A$ abgeschlossen und es gilt 
$
y_1 = norm(-1) = "dist"_A (0) = norm(1) = y_2
$
also ist $y$ nicht eindeutig.

= Teilaufgabe c

Sei $y$ kein Randpunkt von $A$, dann gilt $y in A^circ$. $A^circ$ ist offen $==>$ für ein $epsilon > 0$ existiert eine Umgebung $B_epsilon (y) subset A^circ$. Sei $(x_n)_(n in NN^*)$ eine Folge mit $x_n = y + norm(x-y)/n x$. Dann gilt $lim_(n->oo) x_n = y$. Nach Definition von Konvergenz existiert $N in NN$, so dass $forall n >= N: x_n in B_epsilon (y)$. Für so ein $x_n$ gilt dann $d(x_n, x) < d(x_n, y)$. Dies ist ein Widerspruch zu
$
norm(x-y) = "dist"_A (x)
$
Also muss $y$ ein Randpunkt gewesen sein.