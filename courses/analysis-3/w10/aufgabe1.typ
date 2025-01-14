#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [8],
  problem-number: [1],
  doc
)

= Teilaufgabe a)

#strong[Injektivität:] 
$
phi.alt(x_1, y_1) = phi.alt(x_2, y_2) <==> (x_1 (1-y_1), x_1 y_1) = (x_2 (1-y_2), x_2 y_2)
$
Daraus ergeben sich zwei Bedingungen
$
&"I " quad space x_1 (1-y_1) = x_2 (1-y_2) \
&"II" quad x_1 y_1 = x_2 y_2
$
$==>^"II" x_1 = (x_2 y_2)/y_1$, einsetzen in I 
$
(x_2 y_2)/y_1 (1-y_1) = x_2 (1-y_2) ==> y_2 (1-y_1) = y_1 (1-y_2) ==> y_1 = y_2
$
Einsetzten in I ergibt
$
x_1 (1-y_1) = x_2 (1-y_1) ==> x_1 = y_1
$
Also ist $phi.alt$ injektiv. 

#strong[Surjektivität:]

Seien $a, b in RR^+$. Wir bestimmen $x in RR^+, y in \]0, 1\[$, so dass 
$
phi.alt(x, y) = (a, b)
$
Es ergeben sich die Bedingungen
$
&"I " quad space x (1-y) &= a \
&"II" quad x y &= b
$
Aus II folgt $y = b/x$, eingesetzt in I ergibt dies für $x$
$
x (1-b/x) = a ==> x - b = a ==> x = a + b
$
Wir erhalten
$
(x, y) = (b+a, b/(b+a))
$
wobei $a, b in RR^+$ und somit $b/(b+a) in ]0, 1[$ gilt. 

Somit ist $phi.alt$ surjektiv und für die Umkehrfunktion erhalten wir 
$
phi.alt^(-1)(a, b) = (a+b, b/(a+b))
$

= Teilaufgabe b)

Dazu nutzen wir die Definition der Jacobi-Matrix und die Regel von Sarrus um die Determinante zu berechnen. Wir erhalten
$
D phi.alt(x, y) = mat(1-y, -x; y, x) wide det D phi.alt(x, y) = x - y x+ y x = x
$

= Teilaufgabe c)

Da $RR^+$ und $]0, 1[$ offen sind und $phi.alt$ $cal(C)^1$-invb ist können wir Satz 51.4 anwenden. Damit gilt
$
integral_(RR^+ times RR^+) dd(lambda^2)(x,y) underbrace(exp(-(x+y)) (x y)^(-1/2), f) &= integral_(RR^+ times \]0, 1\[) dd(x, y) abs(det D phi.alt(x, y)) f(phi.alt(x, y)) 
$
Setzen wir die in Teilaufgabe b berechnete Determinante sowie $phi.alt$ und $f$ ein und beachten wir, dass $abs(x) = x$ wegen $x in RR^+$ gilt, so erhalten wir
$
&= integral_(RR^+ times \]0, 1\[) dd(x, y) x dot exp(-(x(1-y) + x y)) (x(1-y) x y)^(-1/2)
$
Vereinfachung dessen liefert
$
&= integral_(RR^+ times \]0, 1\[) dd(x, y) exp(-x) (y(1-y))^(-1/2)
$
Da $RR^+$ und $]0, 1[$ offen sind können wir den Satz von Tonelli anwenden
$
&= underbrace(integral_0^oo dd(x) e^(-x), 1) integral_0^1 dd(y) (y(1-y))^(-1/2) = integral_0^1 dd(y) (y(1-y))^(-1/2)
$
Dieses Integral lösen wir mittels einer Substitution. Sei 
$
u = sqrt(y) ==> dv(u, y) = 1/(2 sqrt(y)) ==> dd(y) = 2 sqrt(y) dd(u)
$
Einsetzen ergibt
$
= integral_0^1 dd(u) 2 y^(1/2) y^(-1/2) (1-u^2)^(-1/2) = 2 integral_0^1 dd(u) 1/sqrt(1-u^2)
$
Und da wir unsere Standardintegrale aus Analysis I kennen, erhalten wir 
$
= 2 [arcsin(u)]_0^1 = 2 (1/2 pi) = pi
$
