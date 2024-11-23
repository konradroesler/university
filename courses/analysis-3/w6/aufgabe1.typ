#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [6],
  problem-number: [1],
  doc
)

Da $f$ Lebesgue-integrierbar ist, ist auch $f$ messbar und damit ist auch das Produkt der messbaren Funktionen $f$ und $g$ wieder messbar. Dann können wir die Integrierbarkeit von $f dot g$ zeigen, indem wir die Eigenschaften aus 45.18 prüfen. Demnach muss für die Integrierbarkeit von $f dot g$ gelten:
$
integral_Omega dd(mu) (f dot g)_+ < oo quad "und" quad integral_Omega dd(mu) (f dot g)_- < oo
$
Weiterhin ist $g$ beschränkt, das heißt es gibt ein $M in RR$ mit $abs(g) < M$. Da $M$ immer positiv ist, bleibt die Einteilung $f_+$ und $f_-$ erhalten mit
$
f = f_+ - f_- quad "und" quad M dot f = M dot f_+ - M dot f_-
$
Dann folgt die Integrierbarkeit von $f dot g$ direkt aus der Linearität des Lebesgue-Integrals:
$
integral_Omega dd(mu) f dot g = integral_Omega dd(mu) (f dot g)_+ - integral_Omega dd(mu) (f dot g)_-
$
und
$
integral_Omega dd(mu) (f dot g)_+ < integral_Omega dd(mu) (M dot f)_+ = M integral_Omega dd(mu) f_+ < oo
$
sowie
$
integral_Omega dd(mu) (f dot g)_- < integral_Omega dd(mu) (M dot f)_- = M integral_Omega dd(mu) f_- < oo
$
Damit ist $f dot g$ Lebesgue-integrierbar.
