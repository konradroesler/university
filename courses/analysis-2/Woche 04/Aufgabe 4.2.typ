#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis  II\*],
  sheet-number: 4,
  problem-number: 2,
  doc
)

= Teilaufgabe a

== Stetigkeit

$
lim_(x -> a) x/sqrt(1+x^2) = a/sqrt(1+a^2) = phi(a)
$
Also ist $phi$ stetig.

== Monotonie
Sei $x_1, x_2 in RR$ mit $x_1 < x_2$. Dann gilt
$
phi(x_1) = &x_1/sqrt(1+x_1^2) < x_2/sqrt(1+x_2^2) = phi(x_2) \
<==>  &sqrt(x_1^2+x_1^2x_2^2) < sqrt(x_2^2+x_1^2 x_2^2) \
<==> &x_1^2 + x_1^2 x_2^2 < x_2^2+x_1^2 x_2^2 \
<==> &x_1^2<x_2^2 \
<==> &x_1 < x_2
$
Damit ist $phi$ streng monoton.

== Grenzen
Es gilt
$
lim_(x -> -oo) phi = -1 quad "und" quad lim_(x -> oo) phi = 1
$
Damit folgt $phi$ surjektiv.

Da $phi$ streng monoton, stetig und surjektiv ist, ist $phi$ bijektiv.

= Teilaufgabe b

$
d_phi (x,y ) = abs(phi(x)-phi(y))
$

#subhead[M1]

$
d_phi (x,y) = 0 <==> phi(x) = phi(y) <==>^"bijektiv" x = y
$

#subhead[M2]

$
d_(phi) (x, y) = abs(phi(x) - phi(y)) = abs(phi(y) - phi(x)) = d_phi (y, x)
$

#subhead[M3]

$
d_phi (x,z) = abs(phi(x) - phi(z)) = abs(phi(x) - phi(y) + phi(y) - phi(z))) \ 
<= abs(phi(x) - phi(y)) + abs(phi(y) - phi(z))  = d_phi (x,y) + d_phi (y, z)
$

