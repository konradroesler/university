#import "@preview/physica:0.9.3": *

#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 10],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [10],
  problem-number: [],
  doc
)

= Teilaufgabe 1.1)

In Komponenten berechnen wir
$
(grad'(1/(abs(va(x) -va(x'))))^i = diff'_i (1/abs(va(x) - va(x'))) = diff'_i (sum_(j=1)^3 (x_j - x'_j)^2^(-1/2) \
= -1/2 (sum_(j=1)^3 (x_j - x'_j)^2)^(-3/2) dot diff'_i (sum_(j=1)^3 (x_j - x'_j)^2 = -1/2 abs(va(x) - va(x'))^(-3) dot (-2x_i) \
= (x_i - x'_i)/abs(va(x) - va(x'))^3
$
Damit erhalten wir in Vektorschreibweise
$
==> grad'(1/abs(va(x) - va(x'))) = (va(x) - va(x'))/abs(va(x) - va(x'))^3
$
Damit erhalten wir für die Ausdrücke in (1)
$
phi.alt(va(x)) = 1/(4 pi epsilon_0) integral_V dd(x', [3,]) va(P)(va(x')) dot grad'(1/abs(va(x) - va(x'))) \ 
va(A)(va(x)) = (mu_0)/(4 pi) integral_V dd(x', [3,]) va(M)(va(x')) times grad'(1/abs(va(x) - va(x')))
$

= Teilaufgabe 1.2)

Wir leiten zuerst eine Identität der Vektoranalysis her. Für einen Skalar $f$ und ein Vektorfeld $va(V)$ gilt 
$
div(f dot va(V)) = diff_i (f dot V_i) = diff_i f dot V_i + f dot diff_i V_i = grad f dot va(V) + f dot div va(V) \ 
==> va(V) dot grad f = div(f dot va(V)) - f dot div va(V)
$
Dann gilt für $phi.alt$:
$
phi.alt(va(x)) &= 1/(4 pi epsilon_0) integral_V dd(x', [3,]) va(P)(va(x)) dot grad(1/abs(va(x) - va(x'))) \
$
und mit der eben bewiesenen Identität
$
&= 1/(4 pi epsilon_0) integral_V dd(x', [3,]) (div (va(P)(va(x')))/abs(va(x) - va(x')) - (div va(P)(va(x')))/abs(va(x) - va(x'))) \
&= 1/(4 pi epsilon_0) integral_V dd(x', [3,]) div (va(P)(va(x')))/abs(va(x) - va(x')) - 1/(4 pi epsilon_0) integral_V dd(x', [3,]) (div va(P)(va(x')))/abs(va(x) - va(x')) \
&=^"Gauß" 1/(4 pi epsilon_0) integral_(diff V) dd(va(Sigma)) (va(P)(va(x')))/abs(va(x) - va(x')) - 1/(4 pi epsilon_0) integral_V dd(x', [3,]) (div va(P)(va(x')))/abs(va(x) - va(x')) \
&= 1/(4 pi epsilon_0) integral_(diff V) dd(va(Sigma)) (va(P)(va(x')))/abs(va(x) - va(x')) + 1/(4 pi epsilon_0) integral_V dd(x', [3,]) (rho_"Dipol" (va(x')))/abs(va(x) - va(x')) \
$

= Teilaufgabe 1.3)

Wir leiten zuerst eine Identität der Vektoranalysis her. Für einen Skalar $f$ und ein Vektorfeld $va(V)$ gilt
$
va(V) times grad f = epsilon_(i j k) diff_j (f dot V)_k = epsilon_(i j k) ( diff_j f dot V_k + f dot diff_j V_k) \
= epsilon_(i j k) diff_j f dot V_k + epsilon_(i j k) f dot diff_j V_k = grad f times va(V) + f dot curl va(V) \
==> va(V) times grad f = f dot curl va(V) - curl(f dot va(V))
$
Damit ergibt sich für $va(A)$:
$
va(A)(va(x)) &= mu_0/(4 pi) integral_V dd(x', [3,]) (va(M)(va(x')) times (va(x) - va(x')))/abs(va(x) - va(x')) \
&= mu_0/(4 pi) integral_V dd(x', [3,]) va(M)(va(x)) times grad 1/abs(va(x) - va(x')) \
$
und mit der eben bewiesenen Identität gilt 
$
&= mu_0/(4 pi) integral_V dd(x', [3,]) ((curl va(M)(va(x')))/abs(va(x) - va(x')) - curl (va(M)(va(x')))/abs(va(x) - va(x'))) \
&= mu_0/(4pi) integral_V (curl va(M)(va(x)))/abs(va(x) - va(x')) - mu_0/(4pi) integral_(diff V) dd(va(Sigma)) times (va(M)(va(x)))/abs(va(x) - va(x')) \ 
&= mu_0/(4pi) integral_V (va(j)_M (va(x')))/abs(va(x) - va(x')) - mu_0/(4pi) integral_(diff V) dd(va(Sigma)) times (va(M)(va(x')))/abs(va(x) - va(x')) \
$
