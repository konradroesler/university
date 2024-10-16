#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 2,
  problem-number: 1,
  doc
)

= Teilaufgabe a

Stetigkeit von $f$:

Für $x != 0$, sei $(x_n)$ eine Folge mit $lim x_n = x$. Es gilt
$
lim_(n -> oo) f(x_n) = lim_(n->oo) 1/(2x_n) - 1/(2x_n) sqrt(1- 4x_n^2) =  1/(2x) - 1/(2x) sqrt(1-4x^2) = f(x)
$
Für $x = 0$. 
$
lim_(n -> oo) f(x_n) = lim_(n -> oo) 1/(2x_n) - 1/(2x_n) sqrt(1-4x_n^2) = lim_(n-> oo) (1-sqrt(1-4x^2))/(2x_n) \
$
$
"L'Hospital"
$
$
lim_(n->oo) (-1/2 (1-4x^2)^(-3/2) dot (-8x))/(2) = lim_(n-> oo) 2x dot (1-4x^2)^(-3/2) = lim_(n-> oo) 2x dot lim_(n-> oo) (1-4x^2)^(-3/2) = 0 dot 1 = 0
$

Differenzierbarkeit von $f$:

$
lim_(h->0) (f(x+h) - f(x))/h = lim_(h->0) ((1-sqrt(1-4(x+h)^2))/(2(x+h)) - (1-sqrt(1-4x^2))/(2x))/h \
= lim_(h->0) (1-sqrt(1-4(x+h)^2))/(2(x+h)h)-(1-sqrt(1-4x^2))/(2x h) = lim_(h->0) (1-sqrt(1-4(x+h)^2))/(2(x+h)h x)-(1-sqrt(1-4x^2))/(2x h (x+h)) \
= lim_(h->0) (sqrt(1-4x^2)-sqrt(1-4(x+h)^2))/(2(x+h)h x) \
"L'Hospital" \
= lim_(n->oo) (1/2 (1-4x^2)^(-3/2) dot (-8x) - 1/2 (1-4(x+h)^2)^(-3/2) dot 8(x+h))/(2h(2x+h)) \
= lim_(n->oo) (-2x(1-4x^2)^(-3/2)-2(x+h)(1-4(x+h)^2)^(-3/2))/(2x h+ h^2)
$


= Teilaufgabe b

= Teilaufgabe c

$
sum_(n=0)^oo C_n x^(2n+1) = sum_(n=0)^oo ((2n)!)/(n!  (n+1)!) x^(2n+1)
$

