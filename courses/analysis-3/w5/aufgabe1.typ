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

2
