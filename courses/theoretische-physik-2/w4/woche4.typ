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
dv(,t) pdv(L, v_a) - pdv(L, x_a) = 0
$
Wir berechnen zuerst $pdv(L, v_a)$
$
pdv(L, v_a) = -1/2 m c^2 (1 - abs(va(v))^2/c^2)^(-1/2) dot (-2 v_a/c^2) \ 
= (m v_a)/sqrt(1-abs(v)^2/c^2)
$
Dann ist 
$
dv(,t) pdv(L, v) &= dv(,t) (m va(v))/sqrt(1-abs(va(v))^2/c^2) \
&= m dot(va(v)) 1/sqrt(1-abs(va(v))^2/c^2) + m va(v) dot (-1/2) dot 1/sqrt(1-abs(va(v))^2/c^2)^3 dot (-2 va(v)/c^2 dot dot(va(v))) \
&= (m dot(v))/sqrt(1-abs(va(v))^2/c^2) + (m/c^2 va(v)^2 dot(va(v)))/sqrt(1-abs(va(v))^2/c^2)^3
$
Weiterhin ist
$
pdv(L, x) = 0
$
Also gilt 
$
(m dot(v))/sqrt(1-abs(va(v))^2/c^2) + (m va(v)^2 dot(va(v)))/sqrt(1-abs(va(v))^2/c^2)^3 = 0
$

== Teilaufgabe 1.2)
$
p_i = pdv(L, v_a) = (m v_a)/sqrt(1-abs(v)^2/c^2)
$
Die Hamilton-Funktion lautet 
$
H &= sum_(i = 1)^3 v_i p_i - L \
&= (abs(va(v))^2 m)/sqrt(1-abs(va(v))^2/c^2) + m c^2 sqrt(1 - abs(va(v))^2/c^2) \
&= (m c^2)/sqrt(1-abs(va(v))^2/c^2)
$
Wir entwickeln das Resultat in $abs(va(v))^2$ zur nullten und ersten Ordnung.

Enwicklung zur nullten Ordnung: $f(x) = f(0)$
$
f(abs(va(v))^2) = m c^2 + R_1 (abs(va(v))^2)
$

Enwicklung zur ersten Ordnung: $f(x) = f(0) + f'(0) x$
$
f(abs(va(v))^2) = m c^2 + 0 + R_2 (abs(va(v))^2) = m c^2 + R_2 (abs(va(v))^2)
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
&= (m abs(va(v))^2)(1-abs(va(v))^2/c^2)^(-1/2) + e/c va(A) + m c^2 (1 - abs(va(v))^2/c^2)^(1/2) - e/c va(A) dot va(v) + e phi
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

Es für $n := 1/epsilon$ gilt 
$
Delta_n (x) = 1/pi n/(x^2 n^2 + 1) = 1/pi (1/epsilon)/(x^2/epsilon^2 + 1) = epsilon/(x^2 + epsilon^2) = Delta_epsilon (x)
$

#bold[a)]
$
lim_(n -> oo) integral_(-oo)^oo dd(x) Delta_n (x) = 1/pi lim_(n -> oo) integral_(-oo)^oo dd(x) n/(x^2 n^2 + 1) = star
$
Substitution: $u = x n ==> dv(u,n) = n ==> dd(u) = dd(x) dot n$
$
star &= 1/pi lim_(n -> oo) integral_(-oo)^oo dd(u) 1/(u^2 + 1) \
&= 1/pi lim_(n -> oo) [arctan(u)]_(-oo)^oo \
&= 1/pi lim_(n -> oo) [arctan(x dot n)]_(-oo)^oo \
&= 1/pi (pi/2 - (-pi/2)) \
&= 1
$

#bold[b)]
$
integral_(-oo)^oo dd(x) Delta_n (x-a) f(x) &= integral_(-oo)^oo dd(x) 1/pi n/((x-a)^2 n^2 + 1) f(x) = star
$
Substitution: $u = (x - a) dot n ==> dv(u, x) = n ==> dd(u) = n dot dd(x)$
$
star &= 1/pi lim_(n -> oo) integral_(-oo)^oo dd(u) 1/(u^2 + 1) f(u/n + a) \
&= 1/pi f(a) lim_(n -> oo) integral_(-oo)^oo 1/(u^2+1) \
&= 1/pi f(a) lim_(n -> oo) [arctan(n dot (x-a))]_(-oo)^oo \
&= 1/pi f(a) (pi/2 - (-pi/2)) \
&= f(a)
$


== Teilaufgabe 2.2)

Die $delta$-Funktion ist symmetrisch.

Spezialfall:
$
delta(a dot x) = 1/abs(a) delta(x)
$
Es gilt 
$
integral dd(x) f(x) delta(a dot x) = integral dd(x) f(x) delta(-a dot x ) = integral dd(x) f(x) delta(abs(a) dot x)
$
Substitution: $y = a dot x ==> dv(y,x) = a ==> dd(x) = dd(y)/a$. Sei o.B.d.A. $a > 0$
$
integral dd(y)/a f(y/a) delta(y) =^(y -> x) integral dd(x)/a f(x/a) delta(x) = 1/a f(0) \
==> delta(a dot x) = 1/abs(a) delta(x)
$

Betrachte nun den allgemeineren Fall
$
delta(f(x)) = sum_n 1/abs(f'(x_n)) delta(x - x_n)
$
Die Taylorentwicklung von $f$ in $x_n$ zur ersten Ordnung ist 
$
f(x) approx f(x_n) + f'(x_n) (x- x_n)
$
Damit gilt 
$
delta(f(x)) = delta(f(x_n) + f'(x_n) (x - x_n)) = delta(f'(x_n) (x - x_n))
$
und mit dem eben gezeigten Resultat gilt 
$
delta(f(x)) = 1/abs(f'(x_n)) delta(x - x_n)
$
Analog entwickelt man $f$ an jeder Nullstelle und erhält 
$
delta(f(x)) = sum_n 1/abs(f'(x_n)) delta(x- x_n)
$

== Teilaufgabe 2.3)

$
div va(E) &= vec(diff_1, diff_2, diff_3) dot e/(4 pi epsilon_0) (va(x) - va(x)_0)/abs(va(x) - va(x)_0)^3 \
&= e/(4 pi epsilon_0) (diff_1 (x_1 - x_(0 1))/abs(va(x) - va(x)_0)^3 + diff_2 (x_2 - x_(0 2))/abs(va(x) - va(x)_0)^3 + diff_3 (x_3 - x_(0 3))/abs(va(x) - va(x)_0)^3) \
&= star
$
Es gilt 
$
diff_1 (x_1 - x_(0 1))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_1 - x_(0 1)) dot 3 dot abs(va(x) - va(x)_0) dot (x_1-x_(01)))/abs(va(x) - va(x)_0)^6 \
diff_2 (x_2 - x_(0 2))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_2 - x_(0 2)) dot 3 dot abs(va(x) - va(x)_0) dot (x_2-x_(02)))/abs(va(x) - va(x)_0)^6 \
diff_3 (x_3 - x_(0 3))/abs(va(x) - va(x)_0)^3 = (abs(va(x) - va(x)_0)^3 - (x_3 - x_(0 3)) dot 3 dot abs(va(x) - va(x)_0) dot (x_3 - x_(03)))/abs(va(x) - va(x)_0)^6 \
$
und damit
$
star &=  e/(4 pi epsilon_0) (3 abs(va(x) - va(x)_0)^(-3) - 3 (va(x) - va(x)_0) abs(va(x) - va(x)_0)^(-5) (va(x) - va(x)_0) ) \
&= e/(4 pi epsilon_0)( 3 abs(va(x) -va(x)_0)^(-3) - 3 abs(va(x) - va(x)_0)^(-3)) \
&= 0
$

Für die Ladungsdichte erhalten wir 
$
div va(E) = 1/epsilon_0 rho ==> 0 = 1/epsilon_0 rho ==> rho = 0
$ 
Wir können nur für $va(x) != va(x)_0$ differenzieren. Wir integrieren über die Kugel mit Mittelpunkt $va(x)_0$ und Radius $abs(va(x) - va(x)_0)$
$
integral_V div va(E) =^"Gauss" integral_(diff V) hat(n) dot va(E)
$
Wobei der Normalenvektor $hat(n)$ bestimmt ist durch
$
hat(n) = (va(x) - va(x)_0)/abs(va(x) - va(x)_0)
$
Damit erhalten wir 
$
integral_(diff V) hat(n) dot va(E) &= integral_(diff V) (va(x) - va(x)_0)/abs(va(x) - va(x)_0) dot e/(4 pi epsilon_0) (va(x) - va(x)_0)/abs(va(x) - va(x)_0)^3 \
&= e/(4 pi epsilon_0) integral_(diff V) 1/abs(va(x) - va(x)_0)^2 \
&= e/(4 pi epsilon_0) dot 4 pi \
&= e/epsilon_0
$
Dann erhalten wir
$
rho = e
$
Das heißt die Ladungsdichte ist 0 für $va(x) != va(x)_0$ und $e$ für $va(x) = va(x)_0$. Dies lässt sich mit der Dirac-$delta$-Funktion schreiben als
$
rho = e delta(va(x) - va(x)_0)
$
