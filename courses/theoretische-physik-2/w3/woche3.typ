#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 3],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [3],
  problem-number: [],
  doc
)

#bold[1.1)]

Wir legen unser Koordinatensystem so, dass $A$ darin ruht. Dann bildet die Seite $a-b$ mit den Kurven des Lichts ein gleichschenkliges Dreieck. Es gilt 
$
2 e^2 = (a-b)^2 ==> e = (a - b)/sqrt(2)
$
Weiterhin ist die Höhe des Dreiecks 
$
d = (a-b)/2
$
und wir erhalten
$
(Delta s)^2 &= c^2 t^2 = c^2 Delta t^2 - Delta x^2 \
&= c^2 ((a+b)/2)^2 - c^2 ((a-b)/2)^2 \
&= c^2 (a^2 + b^2 + 2 a b - a^2 - b^2 + 2 a b)/4 \
&= c^2 (4 a b)/4 \
&= c^2 a b
$

#bold[1.2)]

$
(Delta s_(q, p)^2 = c^2 t^2 < c^2 b^2 = (Delta s_(s, p))^2
$
Der Abstand $(Delta s_(q, s))^2$ ist lichtartig und somit gilt $(Delta s_(q, s))^2 = 0$

#bold[1.3)]

$
(Delta s_(q, p))^2 = (Delta s_(q', p))^2 - (Delta s_(q, q'))^2 < (Delta s_(q', q))^2
$

#bold[2.1)]

Wir suchen 
$
Lambda = mat(Lambda_(0,0), Lambda_(0,1); Lambda_(1,0), Lambda_(1,1))
$
so dass die obige Gleichung invariant ist. Dies ist der Fall, wenn
$
Lambda^T eta Lambda = eta \
mat(Lambda_(0,0), Lambda_(0,1); Lambda_(1,0), Lambda_(1,1)) mat(1,0;0,-1) mat(Lambda_(0,0), Lambda_(0,1); Lambda_(1,0), Lambda_(1,1)) = mat(1,0;0,-1)
$
Daraus ergeben sich einige Bedingungen:
$
Lambda_(0,0)^2 - Lambda_(0,1)^2 = 1, Lambda_(1,0)^2 - Lambda_(1,1)^2 = -1, Lambda_(0,0) Lambda_(1,0) - Lambda_(0, 1) Lambda_(1,1) = 0
$
Wir setzen $Lambda_(0,1) = -sinh(phi)$ und $Lambda_(0,1) = -sinh(theta)$, dann folgen aus der ersten und zweiten Bedingung $Lambda_(0,0) = cosh(phi)$ und $Lambda_(1,1) = cosh(theta)$. Aus der dritten Bedingung folgt weitherhin $phi = theta$. Wir erhalten 
$
mat(Lambda_(0,0), Lambda_(0,1); Lambda_(1,0), Lambda_(1,1)) = mat(cosh(phi), -sinh(phi); -sinh(phi), cosh(phi))
$

#bold[2.2)]

Ist die Koordinaten-Differenz zwischen $p$ und $q$ zeitartig, so können wir das Inertialsystem wählen, dessen Ursprung sich gleichförmig von $p$ nach $q$ bewegt. Dann finden beide Ereignisse am gleichen Ort statt. Dies ist möglich, da der Abstand beider Ereignisse zeitartig ist. 

Beide Ereignisse können jedoch nicht gleichzeitig stattfinden, da sich der Koordinatenursprung sonst eine raumartige Weltlinie beschreiben würde, was real nicht möglich ist.

#bold[2.3)]

Ist die Koordinaten-Differenzt dagegen raumartig, so gibt es ein Koordinatensystem in dem beide Ereignisse zeitgleich stattfinden. 

Das beide Ereginisse am gleichen Ort stattfinden ist jedoch aus dem gleichen Grund wie in 2.2 nicht möglich.
