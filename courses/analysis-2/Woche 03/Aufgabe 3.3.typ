#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 3,
  problem-number: 3,
  doc
)

= Teilaufgabe a)

$
hat(d) (x, y) = min{1, d(x,y)}
$

#subhead[M1]

$
hat(d)(x,y) = 0 <==> min{1,d(x,y)} = 0 <==> d(x,y) = 0 <==> x = y
$

#subhead[M2]

$
hat(d)(x,y) = min{1,d(x,y)} = min{1,d(y,x)} = hat(d)(y,x)
$

#subhead[M3]

$
hat(d)(x,z) <= hat(d)(x,y) + hat(d)(y,z) \
<==> min{1,d(x,z)} <= min{1,d(x,y)} + min{1,d(y,z)} \
<==> min{1,d(x,z)} <= min{2,1+d(x,y),1+d(y,z),d(x,y)+d(y,z)}
$

Fall 1: $min{1, d(x,z)} = 1$, für die ersten drei Fälle trivial und für den vierten
$
1<= d(x,z) <= d(x,y) + d(y,z)
$

Fall 2: $min{1, d(x,z)} = d(x,z)$, für die ersten drei Fälle trivial und für den vierten gilt
$
d(x,z) <= d(x,y) + d(y,z)
$

== offene Kugeln

$
hat(B)_epsilon (a) := {x in X | hat(d)(a,x) < epsilon} = {x in X | min{1, d(a,x)} < epsilon}
$

Fall 1: $min{1, d(a, x)} = d(a,x)$
$
hat(B)_epsilon (a) = {x in X | d(a, x) < epsilon } = B_epsilon (a)
$
Fall 2: $min{1, d(a, x)} = 1$

Jede $B_epsilon (a)$ mit $epsilon < 1$ ist eine offene Kugel, da $a$ isoliert ist.

= Teilaufgabe b)

Seien $(X_i, d_i)_(i =1,2)$ metrische Räume und $X := X_1 times X_2$.
$
d: quad X times X -> RR, quad ((x_1, x_2), (y_1, y_2)) arrow.bar max{d_1 (x_1, y_1), d_2 (x_2, y_2)}
$

#subhead[M1]

$
d(x, y) = 0 <==> max{d_1 (x_1, y_1), d_2(x_2, y_2)} = 0 <==> d_1 (x_1, y_1) = 0 and d_2(x_2,y_2) = 0 \
<==> x_1 = y_1 and x_2 = y_2 <==> x = y
$

#subhead[M2]

$
d(x, y) = max{d_1 (x_1, y_1) , d_2(x_2, y_2)} = max{d_1(y_1, x_1), d_2(y_2, x_2)} = d(y, x)
$

#subhead[M3]

$
d(x,z) <= d(x,y) + d(y,z) <==> \ max{d_1(x_1, z_1), d_2(x_2, z_2)} <= max{d_1(x_1, y_1), d_2(x_2, y_2)} + max{d_1(y_1, z_1), d_2(y_2, z_2)} \
= max{d_1(x_1,y_1) + d_1(y_1, z_1), d_1(x_1, y_1) \
+ d_2(y_2, z_2), d_2(x_1,y_2)+d_1(y_1,z_1), d_2(x_2, y_2) + d_2(y_2, z_2)}
$

= Teilaufgabe c)

#subhead[M1]

$
d(x, y) = 0 <==> min{d_1 (x_1, y_1), d_2(x_2, y_2)} = 0 <==> d_1 (x_1, y_1) = 0 or d_2(x_2,y_2) = 0 \
<==> x_1 = y_1 or x_2 = y_2
$

Wähle $x,y$ so, dass $x_1 = y_1$ aber $x_2 != y_2$. Dann ist $d(x,y) = 0$ aber $x != y$.