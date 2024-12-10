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



Mit dem verallgemeinerten Satz von Cavalieri gilt 
$
"Vol"_3 (T) = integral_C dd(s) "Vol"_2 (K')
$
wobei $C$ ein Kreis mit Radius $R$ und Mittelpunkt im Ursprung ist. $K'$ ist definiert durch
$
K' = {(x, z) in RR^2 | (x-R)^2+z^2<=r^2 }
$
Dann gilt 
$
integral_C dd(s) "Vol"_2 (K') &= "Vol"_2 (K') integral_C dd(s) \
&= pi r^2 dot integral_C dd(s) \ 
&= pi r^2 dot 2 pi R \
&= 2 pi^2 r^2 R
$
