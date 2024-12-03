#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler], module-name: [Analysis III],
  sheet-number: [7],
  problem-number: [2],
  doc
)

= Teilaufgabe a)

Sei $A_1 union N_1 = E = A_2 union N_2$, dann gilt

Es gilt
$
macron(mu)^* (A_1 union N_1) = macron(mu)^* (A_1) + macron(mu)^* (N_1) = macron(mu)^* (A_1) + macron(mu) (A_1) = mu(A_1)
$
und
$
macron(mu)^* (A_2 union N_2) = macron(mu)^* (A_2) + macron(mu)^* (N_2) = macron(mu)^* (A_2) = macron(mu) (A_2) = mu(A_2)
$
Daraus folgt
$
mu(A_2) = mu(A_1)
$
Also ist $macron(mu)$ wohldefiniert.

= Teilaufgabe b)

"$==>$": $E$ ist in $macron(cal(A))^mu$ enthalten. Dann gibt es $E_"in", E_"ex"$ mit 
$
E = E_"in" union (E without E_"in")
$
Dann ist $N = E without E_"in"$ und $N_0 = E_"ex" without E_"in" in cal(A)$. Dann gilt per obigen Definition
$
mu(N_0) = mu(E_"ex" without E_"in") = 0
$

"$<==$": Für $E_"in" subset E subset E_"ex"$ gilt $mu(E_"ex" without E_"in")$, dann ist 
$
E = E_"in" union (E without E_"in")
$
Dann ist $N = E without E_"in"$ und $N_0 = E_"ex" without E_"in" in cal(A)$. Per obigen Definition ist $E$ in $macron(cal(A))^mu$ enthalten.
