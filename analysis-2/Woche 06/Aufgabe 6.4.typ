#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 6,
  problem-number: 4,
  doc
)

$
E = {p in QQ | 2 < p^2 < 3}, quad d(p, q) = abs(p - q)
$
$
2 < p^2 < 3 <==> p in ]sqrt(2), sqrt(3)[ space union space ]-sqrt(3), - sqrt(2)[
$

= Teilaufgabe a

#subhead[abgeschlossen]

Sei $(x_n)_(n in NN)$ eine Folge mit $x_n in E$. Sei $lim_(n -> oo) x_n = x$. Dann ist $x in QQ$. Mit $x_n in E$ gilt 
$
2 = lim_(n -> oo) 2 < lim_(n -> oo) x_n^2 < lim_(n->oo) 3= 3 \
2 < lim_(n-> oo) x_n^2 < 3
$
$
==> 2 < x^2 < 3 \
==> x in E
$

#subhead[beschränkt]

$
"diam"(E) = sup{d(p, q) | p, q in E} = abs(sqrt(3) - (- sqrt(3))) = sqrt(6) < oo
$

#subhead[nicht kompakt]

Sei $(cal(O)_i)_(i in NN)$ eine offene Überdeckung von $$



= Teilaufgabe b