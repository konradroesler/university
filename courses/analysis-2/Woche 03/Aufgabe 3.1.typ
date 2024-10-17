#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 3,
  problem-number: 1,
  doc
)

= Teilaufgabe a)

$abs(sin x)$ ist $pi$-periodisch und stetig. Daraus folgt Integrierbarkeit. Nach Satz 22.16 konvergiert die Fourier-Reihe im quadratischen Mittel gegen $f$.

Beweis:

$x in [0, pi[$: $abs(sin x) = sin x$ (stetig)

$x in ]pi, 2pi$: $abs(sin x) = - sin x$ (stetig)

Betrachtung an $x = pi$

$
lim_(x -> pi) abs(sin x) = lim_(x -> pi) sin x = sin pi = 0
$

$
lim_(x arrow pi) abs(sin x) = lim_(x -> pi) = - sin x = - sin pi = -0 = 0
$
$==>$ auf ganz $[0, 2pi]$

= Teilaufgabe b)

$abs(sin x)$ ist stückweise stetig differenzierbar. Nach Satz 22.18 konvergiert die Fourier-Reihe gegen $f$.

Beweis:

Wähle als Unterteilung $0 = a_0 < a_1 = pi < a_2 = 2 pi$. Dann folgt Differenzierbarkeit von $f(x)_(|[a_0, a_1])$ und $f(x)_(|[a_1, a_2])$ $==>$ $f$ ist stückweise stetig differenzierbar.

= Teilaufgabe c)

Vollständigkeit folgt direkt aus a) und b).

$
cal(F)[f](x) = 2/pi - 1/pi sum_(k = 1)^oo (cos 2k)/(k^2 -1/4)
$
Man kann ablesen:
$
a_(2k) =  -1/pi dot 1/(k^2-1/4)
$

Es gilt auch 
$
c_0 = 2/pi wide "und" wide c_(2k) = a_(2k)/2 = -1/2 dot 1/pi dot 1/(k^2 -1/4)
$
Weitherhin ist
$
sum_(k = -oo)^oo abs(c_k)^2 = norm(f)^2 = ip(f, f) = integral_0^(2pi) (d x)/(2pi) abs(f(x))^2 = 1/(pi) dot integral_0^(2pi) d x sin^2 (x) =^(22.2) 1/2 
$
Daraus folgt

$
sum_(k = - oo)^oo abs(c_k)^2 = sum_(k in 2 ZZ) -1/2 dot 1/pi dot 1/(k^2-1/4) = 1/2
$

