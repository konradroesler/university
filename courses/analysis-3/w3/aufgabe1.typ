#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [3],
  problem-number: [1],
  doc
)

= Teilaufgabe a)

$
mu_1 (A) = 2 dot delta_2 (A) + 2 dot delta_3 (A) \
mu_2 (A) = abs(A)
$

= Teilaufgabe b)

$
mu_1 (A) = 2 dot delta_((2,1)) (A) +  2 dot delta_((1,2)) (A) \
mu_2 (A) = abs(A)
$

Eine Linearkombination von Dirac-Maßen ist wieder ein Maß. Man sieht auch, dass das Mas $abs(A)$ als Linearkombination von Dirac-Maßen darstellbar ist. Für eine eine Menge $A subset Omega$ gilt
$
abs(A) = sum_(x in Omega) delta_x (A)
$
