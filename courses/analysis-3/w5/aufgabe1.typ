#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [5],
  problem-number: [1],
  doc
)

= $C$ ist eine Nullmenge 

Aus der Konstruktion folgt 
$
A_1 supset A_2 supset ... supset A_k supset A_(k+1) supset ...
$
Der Inhalt der $A_k$ lässt sich mit dem Lebesguesches Maß berechnen, denn sie sind endliche Quadersummen. Die Länge der Intervalle für die Menge $A_k$ ist $(1/3)^k$. Daraus folgt
$
lambda (A_k) = lambda (union.big_(n = 1)^(2^k)  A_(k n)) = sum_(n = 1)^(2^k) lambda (A_(k n)) = sum_(n = 1)^(2^k) (1/3)^k = (2/3)^k
$
Für $k -> oo$ ist $lambda(A_k) = 0$. Da gilt 
$
lim_(k -> oo) A_k = sect_(k in NN^*) A_k
$
folgt, dass $C$ eine Nullmenge ist.

= $C$ ist überabzählbar

Dazu nutzen wir eine alternative Charakterisierung des Cantorschen Diskontinuums. Jede reelle Zahl $x in [0, 1]$ lässt sich zur Basis 3 darstellen. Dann sind die Elemente von $C$ genau die Zahlen, dessen Darstellung nur die Ziffern 0 und 2 enthält.

Wir führen nun einen Widerspruchsbeweis: 

Angenommen $C$ ist abzählbar, dann gibt es eine Folge $(c_k)$ bestehend aus allen Elementen in $C$. Bezeichne $c_(k i)$ als die $i$-te Ziffer nach dem Komma von $c_k$, $c_(k i) in {0,1,2}$.

Sei $c' in [0, 1]$ dann die reelle Zahl, die folgendermaßen konstruiert wird:

$c'_i$ ist 0, wenn $c'_(i i)$ gleich 2 ist und $c'_i$ ist 2, wenn $c'_(i i)$ gleich 0 ist.

Dann ist $c'$ per Konstruktion verschieden zu jedem Folgeglied, aber auch in $C$ enthalten. Somit enthält $(c_k)$ nicht alle Elemente von $C$. Dies ist ein Widerspruch zur Abzählbarkeit von $C$. 

Also ist $C$ überabzählbar.

