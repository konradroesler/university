#import "@preview/physica:0.9.3": *

#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 6],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [6],
  problem-number: [],
  doc
)

= Aufgabe 1.1)

Wir berechnen zuerst einen Ausdruck für $u^mu$
$
u^mu &= 1/sqrt(dot(x)^2) dv(x^mu, t) \
&= c/sqrt(c^2 - abs(va(v))^2) dv(x^mu, t) \
&= 1/sqrt(1 - abs(va(v))^2/c^2) dv(x^mu, t) \
&= gamma dv(x^mu, t) \
&= (gamma c, gamma va(v)) 
$
Und können dann einen Ausdruck für $a^mu$ finden
$
a^mu &= c/sqrt(dot(x)^2) dv(u^mu, t) \
&= gamma dv(u^mu, t) \ 
&= gamma ( dv(gamma, t) c, dv(gamma, t) va(v) + gamma va(a)) 
&= star
$
Zwischenrechnung: $dv(gamma, t)$
$
dv(gamma,  t) &= dv(, t) (1-abs(va(v))^2/c^2)^(-1/2) \
&= -1/2 (1-abs(va(v))^2/c^2)^(-3/2) dot (-2 va(v)/c^2) dot va(a) \
&= gamma^3/c^2 va(v) dot va(a)
$
Einsetzen ergibt
$
star &= (gamma^4/c^2 (va(v) dot va(a)), gamma^4/c^2 (va(v) dot va(a)) dot va(v) + gamma^2 va(a))
$ 
Anschließend setzen wir in Gl. 1 ein und setzten wie verlangt $mu = 0$
$
&m a^0 = e/c F^(0 nu) u^nu \
==> &m gamma^4 (va(v) dot va(a)) = e gamma va(E) dot va(v) \
==> &e va(E) dot va(v) + m gamma^3 va(a) dot va(v) = 0 \
==> &va(E) = - (m gamma^3)/e va(a) quad "oder" quad va(a) = - e/(m gamma^3) va(E)
$

= Aufgabe 2.1)

Allgemein gilt $u^mu u_mu = c^2$. Dann folgt mit der Kettenregel
$
dv(u^mu u_mu, tau) = dv(u^mu, tau) u_mu + u^mu dv(u_mu, tau) = 0
$
und nach Manipulation der Indezes des einen Terms
$
<==> dv(u^mu, tau) u_mu + u^mu dv(u_mu, tau) = 2 u^mu dv(u_mu, tau) = 2 u^mu a_mu = 0
$
erhalten wir 
$
<==> u^mu a_mu = 0
$

= Aufgabe 2.2)

Wir bestimmen $T(tau)$ und $X(tau)$, so dass
$
x^mu (0) = (0, c^2/alpha, 0, 0) quad "und" a^mu a_mu = - alpha^2
$
Betrachte die Kandidaten
$
c T(tau) = c dot a dot sinh(b tau) wide X(tau) = d dot cosh(e tau)
$
also
$
&x^mu (tau) = (a c sinh(b tau), d cosh(e tau), 0, 0) \
&u^mu (tau) = (a b c cosh(b tau), d e sinh(e tau), 0, 0) \
&a^mu (tau) = (a b^2 c sinh(b tau), d e^2 sinh(e tau)
$
wobei $c$ die Lichtgeschwindigkeit ist und $a, b, d, e$ zu bestimmende Parameter sind. Aus 
$
X(0) = c^2/alpha 
$
folgt $d = c^2/alpha$. Weitherhin soll gelten:
$
a^mu a_mu = - alpha^2 <==> d^2 e^4 cosh^2 (e tau) - a^2 b^4 c^2 sinh^2 (b tau) = alpha^2
$
Setze $e = b$ und fordere die zusätzliche Bedingung 
$
d^2 e^4 = a^2 b^4 c^2 = alpha^2
$
Dann folgt $e = b = alpha/c$ und $a = c/alpha$. Dann nutzen wir die Identität $cosh^2 x - sinh^2 x = 1$
$
&d^2 e^4 cosh^2 (e tau) - a^2 b^4 c^2 sinh^2 (b tau) \ 
= &c^4/alpha^2 alpha^4/c^4 cosh^2 (alpha/c tau) - c^2/alpha^2 alpha^4/c^4 c^2 sinh^2 (b tau) \ 
= &alpha^2 (cosh^2 (alpha/c tau) - sinh^2 (alpha/c tau) = alpha^2
$
Für $T(tau)$ und $X(tau)$ erhalten wir 
$
x^mu (tau) = (c T(tau), X(tau), 0, 0) = (c^2/alpha sinh(alpha/c tau), c^2/alpha cosh(alpha/c tau), 0, 0)
$
Per Konstruktion sind die Anfangsbedingungen und Gl. 4 erfüllt.

= Aufgabe 2.3)

Dazu schreiben wir Gl. 1 in Matrix/Vektor Schreibweise
$
vec(m c^2/alpha sinh(alpha/c tau), m c^2/alpha cosh(alpha/c tau), 0, 0) = c/e mat(0, -E_1, -E_2, -E_3; E_1, 0, -B_3, B_2; E_2, B_3, 0, -B_1; E_3, -B_2, B_1, 0) vec(c cosh(alpha/c tau), c sinh(alpha/c tau))
$
Wir erhalten 4 Gleichungen

1.
$
m c^2/alpha sinh(alpha/c tau) = c/e (-E_1 c sinh(alpha/c tau)) ==> E_1 = -(m alpha)/e
$
2.
$
m c^2/alpha cosh(alpha/c tau) = c/e E_1 c cosh(alpha/c tau) ==> E_1 = - (m alpha)/e
$
3.
$
0 = c/e E_2 c cosh(alpha/c tau) + c/e B_3 c sinh(alpha/c tau)
$
Setze $tau = 0 ==> E_2 = 0$, wir setzen ein und erhalten
$
==> 0 = c/e B_3 c sinh(alpha/c tau) ==> B_3 = 0
$
4.
$
0 = c/e E_3 c cosh(alpha/c tau) + c/e -B_2 c sinh(alpha/c tau)
$
Setze wieder $tau = 0 ==> E_3 = 0$ und setzen wieder ein
$
==> 0 = c/e -B_2 c sinh(alpha/c tau) ==> B_2 = 0
$
Da $B_1$ in keiner Gleichung auftritt wird auch keine Bedingung an $B_1$ gestellt, $B_1$ ist daher beliebig. Wir erhalten
$
va(E) = (- (m alpha)/e, 0, 0) wide va(B) = (beta, 0, 0) quad "mit" beta in RR
$
Mit diesem elektrischen und magnetischen Feld ist die konstante Beschleunigung eine Lösung der Bewegungsgleichung Gl. 1.
