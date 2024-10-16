#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 2,
  problem-number: 3,
  doc
)

= Fourier-Koeffizienten
$
c_k = integral_0^(2 pi) (d x)/(2 pi) abs(sin(x)) e^(-i k x)
$
Rechnung:
$
integral_0^(pi) (d x)/(2 pi) abs(sin(x)) e^(- i k x ) \
= 1/(2pi) integral_0^(pi) (d x) (e^(i x) - e^(-i x))/(2 i) dot e^(- i k x) = 1/(4pi i) integral_0^(2pi) e^(i x(1-k))- e^(i x (-1-k)) d x \
= 1/(4pi i)[ 1/(i(1-k) ) e^(i x(1-k)) - 1/(i(-1-k) ) e^(i x(-1-k))]_0^(pi) \
= 1/(4pi i) (1/(i (1-k)) (-1)^(1 -k)  - 1/(i(-k-1)) (-1)^(-k-1) - 1/(i(1-k) ) + 1/(i(-1-k) )) = star
$

== Fall 1: $k = 2n+1$ ungerade

$
star = 1/(4pi i) (1/(i (-2n) ) (-1)^(-2n) - 1/(i(-2n-2)) (-1)^(-2n-2) - 1/(i(-2n)) + 1/(i(-2n-2)) )  \
= 1/(4pi i) (1/(i (-2n) )  - 1/(i(-2n-2))  - 1/(i(-2n) ) + 1/(i(-2n-2))) = 0

$

== Fall 2: $k = 2n$ gerade
$
star = 1/(4pi i) (1/(i (1-2n) ) (-1)^(1 -2n)  - 1/(i(-2n-1)) (-1)^(-2n-1) - 1/(i(1-2n))  + 1/(i(-1-2n)) ) \
= 1/(4pi i) (- 2/(i(1-2n) )  + 2/(i(-1-2n)) ) \
= 1/(2pi(1-2n)) - 1/(2pi (-1-2n))\
=- 1/(2pi) dot 1/(n^2-1/4) 
$

Damit ist 
$
c_(2k) = -1/(2pi) dot 1/(k^2-1/4)
$
Und 
$
cal(F)[f](x) = sum_(k = -oo)^oo integral_0^(2pi) (d x)/(2 pi) abs(sin(x)) e^(-i k x) dot e^(i k x) \ 
=  sum_(k = -oo)^oo -1/(2pi) dot 1/(k^2-1/4) e^(i k x) = -1/(2pi) sum_(k = -oo)^oo 1/(k^2-1/4) e^(i k x)
$
#endproof