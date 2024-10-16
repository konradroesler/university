#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 2,
  problem-number: 4,
  doc
)

Es gilt für $xi, p$ wie in der Aufgabenstellung
$
R_(n+1)(x) = 1/n! integral_a^x d t f^(n+1) (t) (x-t)^n \
= 1/n! integral_a^x d t f^(n+1) (t) (x-t)^(n+1-p) (x-t)^(p-1) \
$
Wie in Bew. 21.4
$
= 1/n! f^(n+1) (xi) (x-xi)^(n+1-p) dot integral_a^x (x-t)^(p-1) d t \
= 1/n! f^(n+1) (x-xi)^(n+1-p) dot (x-a)^p/p \
= f^(n+1)/(p dot n!) (x-xi)^(n+1-p) (x-a)^p
$
#endproof