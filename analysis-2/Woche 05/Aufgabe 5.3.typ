#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 5,
  problem-number: 3,
  doc
)


= Teilaufgabe a

$
abs(d(x_1, x_2) - d(x_2, x_3)) <= d(x_1, x_3) \
$
Fall 1:  $d(x_1, x_2) >= d(x_2, x_3)$
$
abs(d(x_1, x_2) - d(x_2, x_3)) = d(x_1, x_2) - d(x_2, x_3) \
$
also
$
d(x_1, x_2) - d(x_2, x_3) <= d(x_1, x_3) \
<==> d(x_1, x_2) <= d(x_1, x_3) + d(x_2, x_3) = d(x_1,x_3) + d(x_3, x_2) \
"Dreiecksungleichung" checkmark
$

Fall 2: $d(x_1, x_2) < d(x_2, x_3)$
$
abs(d(x_1, x_2) - d(x_2, x_3) ) = d(x_2, x_3) - d(x_1, x_2)
$
also
$
d(x_2, x_3) - d(x_1, x_2) <= d(x_1, x_3) \
<==> d(x_2, x_3) <= d(x_1, x_2) + d(x_1, x_3) \
<==> d(x_2, x_3) <= d(x_2, x_1) + d(x_1, x_3) \
"Dreiecksungleichung" checkmark
$
$==>$  $abs(d(x_1, x_2) - d(x_2, x_3)) <= d(x_1, x_3)$

= Teilaufgabe b

$
abs(d(x_1, x_2) - d(x_3, x_4)) = abs(d(x_1, x_2) - d(x_2, x_3) + d(x_2, x_3) - d(x_3, x_4)) \ <=
abs(d(x_1, x_2) - d(x_2, x_3)) + abs(d(x_2, x_3) + d(x_3, x_4)) <=^("a)") d(x_1, x_3) + d(x_2, x_4)
$