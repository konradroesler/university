#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [6],
  problem-number: [3],
  doc
)

Betrachte die Funktionen
$
f_k := c_k chi_Q_k
$
Wobei $c_k$ die $k$-te durch das erste Cantorsche Diagonalargument abgezählte rationale Zahl ist und $Q_k$ der Quader mit rationalen Eckpunkten $c_k$ bzw. $-c_k$. $Q_k$ hat also Kantenlänge $2 c_k$. Dann definieren wir unseren Kandidaten mit 
$
frak(f) = {f_k | k in NN^*}
$

Per Konstruktion ist die Menge dieser Funktionen abzählbar.

Es bleibt zu zeigen, dass $frak(f)$ dicht in $RR^n$ liegt. 
