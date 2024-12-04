#import "@preview/physica:0.9.3": *

#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 7],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [7],
  problem-number: [],
  doc
)

= Aufgabe 1.1)

Wir zeigen zuerst die im Hinweis gegebene Gleichung
$
gamma m c^2 = sqrt(m^2 c^4 + m^2 va(p)^2)
$
mit $va(p) = gamma m va(v)$ gilt 
$
&<==> gamma m c^2 = sqrt(m^2 c^4 + c^2 gamma^2 abs(va(v))^2 m^2) \
&<==> gamma m c^2 = m c^2 sqrt(1 + (gamma^2 abs(va(v))^2)/c^2) \
&<==> gamma = sqrt(1 + abs(va(v))^2/(c^2 - abs(va(v))^2)) \
&<==> gamma^2 = 1 + abs(va(v))^2/(c^2 - abs(va(v))^2)\
&<==> 1/(1-abs(va(v))^2/c^2) = 1 + abs(va(v))^2/(c^2 - abs(va(v))^2) \
&<==> 1 = (1 + abs(va(v))^2/(c^2 - abs(va(v))^2)) dot (1-abs(va(v))^2/c^2) \
&<==> 1 = 1 + underbrace(abs(va(v))^2/(c^2 - abs(va(v))^2) - abs(va(v))^2/c^2, abs(va(v))^4/(c^2 - abs(va(v))^2)c^2) - abs(va(v))^4/((c^2 -abs(va(v))^2)c^2) \
&<==> 1 = 1 quad checkmark
$
Dann nutzen wir Gl. 1. Mit $va(E) = 0, va(B)$ und
$
dv(,t) va(p) = e/c va(v) times va(B)
$
gilt
$
dv(cal(E), t) &= dv(,t) (sqrt(m^2 c^4 + c^2 va(p)^2)) \
&= 1/2 dot (m^2 c^4 + c^2 va(p)^2)^(-1/2) dot c^2 dot 2 va(p) dot dv(va(p), t)
$
Und 
$
va(p) dot dv(va(p), t) = 0
$
Also folgt
$
dv(cal(E), t) = 0
$
Was zu zeigen war.

= Aufgabe 1.2)

Mit der Bedingung $va(E) = 0$ und $va(B) = (B_1, B_2, B_3)$ erhalten wir die Bedingungen
$
&F_(3 2) = diff_3 A_2 - diff_2 A_3 = B_1 \ 
&F_(1 3) = diff_1 A_3 - diff_3 A_1 = B_2 \ 
&F_(2 1) = diff_2 A_1 - diff_1 A_2 = B_3 \ 
&F_(1 0) = diff_1 A_0 - diff_0 A_1 = 0 \ 
&F_(2 0) = diff_2 A_0 - diff_0 A_2 = 0 \ 
&F_(3 0) = diff_3 A_0 - diff_0 A_3 = 0 \ 
$
Diese Bedingungen sind für mit $x^mu = (c t, x, y, z), va(A) = (B_3 y, B_1 z, B_2 x)$ und $phi.alt = 0$
erfüllt. Damit ist
$
A_mu = (phi, - va(A)) = (0, - B_3 y, -B_1 z, - B_2, x)
$

= Aufgabe 1.3)



= Aufgabe 2.1)

Die transformierte Lagrange-Funktion ist
$
L' = L + e pdv(Lambda, t) + e/c grad Lambda dot va(v)
$
Es ist zu zeigen, dass die Wirkung invariant unter den gegebenen Transformationen ist, d.h. es muss gelten
$
S = integral dd(t) L = integral dd(t) L' = S'
$
Seien $t_0, t_1$ die vernünftigen Randbedingungen
$
S' &= integral_(t_0)^(t_1) dd(t) L' \ 
&= integral_(t_0)^(t_1) dd(t) L + e pdv(Lambda, t) + e/c grad Lambda dot va(v) \
&= integral_(t_0)^(t_1) dd(t) L + integral_(t_0)^(t_1) dd(x) e pdv(Lambda, t) + integral_(t_0)^(t_1) dd(x) e/c grad Lambda dot va(v) \
$
Wir betrachten den zweiten Summanden
$
integral_(t_0)^(t_1) dd(x) e pdv(Lambda, t) = e underbrace((Lambda(t_1) - Lambda(t_0)),0) = 0
$
Wir betrachten den dritten Summanden
$
integral_(t_0)^(t_1) dd(x) c/e grad Lambda dot va(v) &= integral_(t_0)^(t_1) dd(x) c/e pdv(Lambda, x^i) pdv(x^i, t) \
&= integral_(t_0)^(t_1) dd(x) c/e pdv(Lambda, t) \
&= c/e underbrace((Lambda(t_1) - Lambda(t_0)), 0) \
&= 0
$
Es folgt
$
==> S = S'
$
Die Wirkung invariant, also transformiert die Lagrange-Funktion in eine totale Zeitableitung.

= Aufgabe 2.2)

Wir berechnen zuerst die Impulse $p$ und transformierten Impulse $p'$
$
p &= pdv(L, v) \
&= - m c^2 (1/2) (1-abs(va(v))^2/c^2)^(-1/2) dot (-2 va(v))/c^2 + e/c va(A) \
&= (m c^2 va(v))/sqrt(1-abs(va(v))^2/c^2) + e/c va(A)
$
und
$
p' = pdv(L', v) = (m c^2 va(v))/sqrt(1-abs(va(v))^2/c^2) + e/c va(A)
$
Wir berechnen nun die Hamilton-Funktion $H$ und die transformierte Hamilton-Funktion $H'$
$
H &= p_i v_i - L \
&= (m c^2 abs(va(v))^2)/sqrt(1-abs(va(v))^2/c^2) + e/c va(A) dot va(v) + m c^2 sqrt(1-abs(va(v))^2/c^2) + e phi.alt - e/c va(A) dot va(v) \ 
&= (m c^2 abs(va(v))^2)/sqrt(1-abs(va(v))^2/c^2) + m c^2 sqrt(1-abs(va(v))^2/c^2) + e phi.alt \ 
$
und
$
H' &= p'_i v_i - L' \
&= (m c^2 abs(va(v))^2)/sqrt(1-abs(va(v))^2/c^2) + e/c (va(A) + grad Lambda) dot va(v) + m c^2 sqrt(1-abs(va(v))^2/c^2) + e phi.alt + e/c pdv(Lambda, t) - e/c (va(A) + grad Lambda) dot va(v) \
&= (m c^2 abs(va(v))^2)/sqrt(1-abs(va(v))^2/c^2) + m c^2 sqrt(1-abs(va(v))^2/c^2) + e phi.alt + e/c pdv(Lambda, t) \
$
Wir sehen, dass $H = H'$ gilt, wenn 
$
pdv(Lambda, t) = 0
$
gilt. Unter diesen $Lambda$ ist die Hamilton-Funktion invariant. $va(A)$ ist beliebig.
