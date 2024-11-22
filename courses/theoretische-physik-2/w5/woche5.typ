#import "@preview/physica:0.9.3": *

#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Woche 5],
  author: [Konrad Rösler],
  module-name: [Elektrodynamik],
  sheet-number: [5],
  problem-number: [],
  doc
)

= Aufgabe 1.1)

Transformation:
$
Lambda dot F dot Lambda^T
$

$x_1, x_2$-Ebene:
$
Lambda = mat(1,0,0,0;0,cos phi, - sin phi, 0;0,sin phi, cos phi, 0;0,0,0,1) \
$
Unter Zuhilfenahme eines Matrix-Rechners erhalten wir 
$
Lambda dot F dot Lambda^T \
= mat(0, E_2 sin phi - E_1 cos phi, - E_1 sin phi - E_2 cos phi, -E_3; E_1 cos phi - E_2 sin phi, 0, -B_3 sin^2 phi - B_3 cos^2 phi, B_1 sin phi + B_2 cos phi; E_1 sin phi + E_2 cos phi, B_3 sin^2 phi + B_3 cos^2 phi, 0, B_2 sin phi - B_1 cos phi; E_3, -B_1 sin phi - B_2 cos phi, B_1 cos phi - B_2 sin phi, 0) \
= mat(0, E_2 sin phi - E_1 cos phi, - E_1 sin phi - E_2 cos phi, -E_3; E_1 cos phi - E_2 sin phi, 0, -B_3, B_1 sin phi + B_2 cos phi; E_1 sin phi + E_2 cos phi, B_3, 0, B_2 sin phi - B_1 cos phi; E_3, -B_1 sin phi - B_2 cos phi, B_1 cos phi - B_2 sin phi, 0) \
$
Analog für die $x_2, x_3$-Ebene:
$
Lambda = mat(1, 0, 0, 0; 0, 1,0,0;0,0,cos phi,-sin phi;0,0,sin phi, cos phi)
$
$
Lambda dot F dot Lambda^T \
= mat(0, -E_1, - E_2 sin phi + E_3 cos phi, -E_2 sin phi - E_3 cos phi; E_1, 0, - B_2 sin phi - B_3 cos phi, B_2 cos phi - B_3 sin phi; E_2 cos phi - E_3 sin phi, B_2 sin phi + B_3 cos phi, 0, - B_1 sin^2 phi - B_2 cos^2 phi; E_2 sin phi + E_3 cos phi, B_3 sin phi - B_2 cos phi, B_1 sin^2 phi + B_1 cos^2 phi, 0)
$
$
= mat(0, -E_1, - E_2 sin phi + E_3 cos phi, -E_2 sin phi - E_3 cos phi; E_1, 0, - B_2 sin phi - B_3 cos phi, B_2 cos phi - B_3 sin phi; E_2 cos phi - E_3 sin phi, B_2 sin phi + B_3 cos phi, 0, - B_1; E_2 sin phi + E_3 cos phi, B_3 sin phi - B_2 cos phi, B_1, 0)
$
Für eine Rotation in der $x_1, x_2$-Ebene bzw. $x_2, x_3$-Ebene und der dazugehörigen $3 times 3$ Transformationsmatrix $R$ Transformieren $va(E)$ und $va(B)$ wie folgt
$
va(E) --> R dot va(E) \
va(B) --> R dot va(B)
$

= Aufgabe 1.2)

$
Lambda = mat(gamma, - gamma beta, 0, 0;- gamma beta, gamma,0,0;0,0,1,0;0,0,0,1)
$
Wir berechnen wieder
$
Lambda dot F dot Lambda^T
$
Es ergibt sich
$
Lambda dot F dot Lambda^T
= mat(0, beta^2 gamma^2 E_1 - gamma^2 E_1, gamma beta B_3 - gamma E_2, - gamma E_3 - beta gamma B_2; gamma^2 E_1 - beta^2 gamma^2 E_1, 0, beta gamma E_2 - gamma B_3, beta gamma E_3 + gamma B_2; gamma E_2 - beta gamma B_3, gamma B_3 - beta gamma E_2, 0, - B_1; gamma E_3 + beta gamma B_2, - beta gamma E_3 - gamma B_2, B_1, 0)
$
Mit $beta = v/c$ und $gamma=1/sqrt(1-beta^2)$
$
= mat(0, -E_1, gamma beta B_3 - gamma E_2, - gamma E_3 - beta gamma B_2; E_1, 0, beta gamma E_2 - gamma B_3, beta gamma E_3 + gamma B_2; gamma E_2 - beta gamma B_3, gamma B_3 - beta gamma E_2, 0, - B_1; gamma E_3 + beta gamma B_2, - beta gamma E_3 - gamma B_2, B_1, 0)
$
$va(E)$ und $va(B)$ transformieren dann wie folgt
$
va(E) --> vec(E_1, gamma (E_2 - beta B_3), gamma (E_3 + gamma B_2)) \
va(B) --> vec(B_1, gamma (B_2 + beta E_3), gamma (B_3 - gamma E_2))
$
