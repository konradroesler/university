#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 6,
  problem-number: 1,
  doc
)

= Teilaufgabe a

Stetigkeit in $x$. Sei $y in RR without {0}$ beliebig aber fest. Dann gilt für eine Folge $x_n -> x$
$
lim_(x_n -> x) f(x_n, y) = lim_(x_n -> x) (x_n^2 y)/(x_n^4 + y^2) = (x^2 y)/(x^4 +y^2)
$
Stetigkeit in $y$. Sei $x in RR without {0}$ beliebig aber fest. Dann gilt für eine Folge $y_n -> y$
$
lim_(x_n -> x) f(x, y_n) = lim_(y_n -> y) (x^2 y_n)/(x^4 + y_n^2) = (x^2 y)/(x^4 +y^2)
$
Also ist $f$ in $RR without {0}$ stetig.

= Teilaufgabe b

Sei $c in RR$

Für eine Folge $x -> 0$ gilt
$
lim_(x -> 0) f(x, c x) = lim_(x -> 0) (x^2 c x)/(x^4 + c^2 x^2) = lim_(x -> 0) c/(x + c^2/x) = 0
$
Für eine Folge $y -> 0$ gilt 
$
lim_(y -> 0) f(c y, y) = lim_(x -> 0) (c^2 y^2 y)/(c^4 y^4 + y^2) = lim_(y -> 0) c^2/(c^4 y + 1/y) = 0
$
Also ist $f$ stetig entlang jeder Ursprungsgeraden. 

= Teilaufgabe c

$f$ ist nicht stetig in $0$.

Sei $x_n = 1/sqrt(n)$ und $y_n = 1/n$ dann gilt
$
lim_(x_n, y_n -> 0) f(x_n, y_n) = lim_(x_n, y_n -> 0) (1/sqrt(n)^2 1/n)/(1/sqrt(n)^4 + 1/n^2) = lim_(x_n, y_n -> 0) 1/n^2/(2/n^2) = 1/2 != f(0,0)
$
Also ist $f$ nicht stetig in $0$.