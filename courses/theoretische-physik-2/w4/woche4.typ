#import "@preview/physica:0.9.3": *

#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 4],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [4],
  problem-number: [],
  doc
)

= Aufgabe 1)

== Teilaufgabe 1.1)
Die Euler-Lagrange-Gleichungen
$
dv(,lambda) (1/sqrt(dot(x)^2) dv(x^mu,lambda)) = 0
$

== Teilaufgabe 1.2)
$
p_i = (m c v_i)/sqrt(1-abs(va(v))^2/c^2)
$
Die Hamilton-Funktion lautet 
$
H &= sum_(i = 1)^3 v_i p_i - L \
&= (v_1^2 m c)/sqrt(1-abs(va(v))^2/c^2) + (v_2^2 m c)/sqrt(1-abs(va(v))^2/c^2) + (v_3^2 m c)/sqrt(1-abs(va(v))^2/c^2) - L \
&= (abs(va(v))^2 m c)/sqrt(1-abs(va(v))^2/c^2) + m c sqrt(1 - abs(va(v))^2/c^2) \
&= m c (abs(va(v))^2/sqrt(1 - abs(va(v))^2/c^2) + sqrt(1 - abs(va(v))^2/c^2))
$
Wir entwickeln das Resultat in $abs(va(v))^2$ zur nullten und ersten Ordnung.

Enwicklung zur nullten Ordnung: $f(x) = f(0)$

Enwicklung zur ersten Ordnung: $f(x) = f(0) + f'(0) x$

Entwicklung von $f(abs(va(v))^2) = m c sqrt(1 - abs(va(v))^2/c^2)$:
$
f(abs(va(v))^2) = f(0) + f'(0) abs(va(v))^2 = m c + f'(0) abs(va(v))^2 = m c - m/c dot abs(va(v))^2 quad ==> quad f(abs(va(v))^2) = m c - m/c abs(va(v))^2
$
da 
$
f'(abs(va(v))^2) = -m/c (1-abs(va(v))^2/c^2)^(-1/2)
$
gilt.

Entwicklung von $f(abs(va(v))^2) = (m c abs(va(v))^2)/sqrt(1-abs(va(v))^2/c^2)$
$
f(abs(va(v))^2) = f(0) + f'(0) abs(va(v))^2 = 0 + f'(0) abs(va(v))^2 = m c abs(va(v))^2 
$
da 
$
f'(abs(va(v))^2) = (m c (1-abs(va(v))^2/c^2)^(1/2) + abs(va(v))^2/(2 c^2) dot (1-abs(va(v))^2/c^2)^(-1/2))/(1-abs(va(v))^2/c^2)
$
gilt.

Entwicklung von $f(abs(va(v))^2) = m c (abs(va(v))^2 (1-abs(va(v))^2/c^2)^(-1/2) + (1-abs(va(v))^2/c^2)^(1/2))$

Entwicklung zur nullten Ordnung:
$
f(abs(va(v))^2) = m c
$
Entwicklung zur ersten Ordnung:
$
f(abs(va(v))^2) = m c - m/c abs(va(v))^2 + m c abs(va(v))^2 = m c ( 1+abs(va(v))^2) - m /c abs(va(v))^2
$

== Teilaufgabe 1.3)

Wir berechnen zuerst die kanonischen Impulse $p_i$
$
p_i &= pdv(L, v_i) \
&= - 1/2 m c^2 (1-abs(va(v))^2/c^2)^(-1/2) dot (-2 v_i/c^2) + e/c A_i \
&= (m v_i)(1-abs(va(v))^2/c^2)^(-1/2) + e/c A_i 
$
Die Hamilton-Funktion lautet
$
H &= sum_(i = 1)^3 v_i p_i - L \
&= (m abs(va(v))^2)(1- abs(va(v))^2/c^2)^(-1/2) + e/c va(A) - L \
&= (m abs(va(v))^2)(1-abs(va(v))^2/c^2) + e/c va(A) + m c^2 (1 - abs(va(v))^2/c^2)^(1/2) - e/c va(A) dot va(v) + e phi
$
Wir berechnen den nichtrelativistischen Limes $abs(v) -> 0$
$
lim_(abs(va(v)) -> 0) H = e/c va(A) + m c^2 + e phi
$

= Aufgabe 2)

== Teilaufgabe 2.1)

Die Eigenschaften der $delta$-Funktion sind 
$
a) quad integral_(-oo)^oo dd(x) delta(x) = 1 wide wide b) quad integral_(-oo)^oo dd(x) delta(x - a) f(x) = f(a)
$

#bold[a)]
$
integral_(-oo)^oo dd(x) Delta_epsilon (x) &= integral_(-oo)^oo dd(x) 1/pi 1/(x^2/epsilon + 1) \
&= 1/pi (lim_(x -> oo) arctan(x/sqrt(epsilon)) - lim_(x -> -oo) arctan(x/sqrt(epsilon))) \
&= 1/pi (pi/2 - (-pi/2)) \
&= 1
$

#bold[b)]
$
integral_(-oo)^oo dd(x) Delta_epsilon (x-a) f(x) &= integral_(-oo)^oo dd(x) 1/pi 1/((x-a)^2/epsilon + 1) f(x) \ 
$
Für $epsilon -> 0$ ist der Integrand für $x!=a$ gleich Null und für $x=a$ gleich $f(a)$. Also gilt
$
integral_(-oo)^oo dd(x) 1/pi 1/((x-a)^2/epsilon + 1) f(x) &= f(a) integral_(-oo)^oo dd(x) 1/pi 1/((x-a)^2/epsilon +1) \
&= f(a)/pi (lim_(x -> oo) arctan(x/sqrt(epsilon)) - lim_(x -> -oo) arctan(x/sqrt(epsilon))) \
&= f(a)
$

== Teilaufgabe 2.2)

== Teilaufgabe 2.3)

$
div va(E) &= vec(diff_1, diff_2, diff_3) dot e/(4 pi epsilon_0) (va(x) - va(x)_0)/abs(va(x) - va(x)_0)^3 \
&= e/(4 pi epsilon_0) (diff_1 (x_1 - x_(0 1))/abs(va(x) - va(x)_0)^3 + diff_2 (x_2 - x_(0 2))/abs(va(x) - va(x)_0)^3 + diff_3 (x_3 - x_(0 3))/abs(va(x) - va(x)_0)^3) \
&= star
$
Es gilt 
$
diff_1 (x_1 - x_(0 1))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_1 - x_(0 1)) dot 3 dot abs(va(x) - va(x)_0) dot x_1)/abs(va(x) - va(x)_0)^6 \
diff_2 (x_2 - x_(0 2))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_2 - x_(0 2)) dot 3 dot abs(va(x) - va(x)_0) dot x_2)/abs(va(x) - va(x)_0)^6 \
diff_3 (x_3 - x_(0 3))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_3 - x_(0 3)) dot 3 dot abs(va(x) - va(x)_0) dot x_3)/abs(va(x) - va(x)_0)^6 \
$
und damit
$
star &= 3/4 e/(pi epsilon_0) (abs(va(x) - va(x)_0)^3 - abs(va(x) - va(x)_0) abs(va(x))^2 + (va(x) dot va(x)_0))/abs(va(x) - va(x)_0)^6 \
$

Für die Ladungsdichte erhalten wir 
$
div va(E) = 1/epsilon_0 rho ==> rho = (3 e)/(4 pi) (abs(va(x) - va(x)_0)^3 - abs(va(x) - va(x)_0) abs(va(x))^2 + (va(x) dot va(x)_0))/abs(va(x) - va(x)_0)^6
$
