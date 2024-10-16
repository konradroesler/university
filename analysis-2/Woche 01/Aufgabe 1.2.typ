#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 1,
  problem-number: 2,
  doc
)

= Teilaufgabe a

$
a_n = 1/(3+n) wide f(x) := sum_(n = 0)^oo 1/(3+n) x^n
$

== Quotientenkriterium

Es soll gelten
$
lim_(n-> oo) abs((a_(n+1) x^(n+1) )/(a_n x^n)) < 1
$
Beweis:
$
lim_(n-> oo) abs((a_(n+1) x^(n+1) )/(a_n x^n)) &= lim_(n-> oo) abs((a_(n+1) x )/(a_n)) \
&= x dot lim_(n -> oo) abs(a_(n+1)/a_n) \
&= x dot lim_(n->oo) abs((3+n)/(4+n)) \
&= x < 1
$
$==>$ für alle $x < 1$ konvergiert die Reihe $==>$ der Konvergenzradius ist $r = 1$.
#endproof

= Teilaufgabe b

$
c in RR wide a_n = c^n^2 wide f(x) := sum_(n=0)^oo c^n^2 x^n
$

== Wurzelkriterium

Sei
$
alpha := lim_(n->oo) sup root(n, c^n^2 x^n) = lim_(n->oo) sup c^n x = x lim_(n->oo) sup c^n
$
=== Fall 1
$
c = 1 ==> alpha = x lim_(n->oo) sup 1^n = x < 1
$
$
==> r = 1
$
=== Fall 2
$
c < 1 ==> alpha = x lim_(n->oo) sup c^n = 0
$
$
==> r = oo
$
=== Fall 3
$
c > 1 ==> alpha = x lim_(n->oo) sup c^n = oo
$
Die Folge divergiert.
$
==> r = 0
$
#endproof

= Teilaufgabe c
$
a_n = (1+1/n)^n^n wide f(x) := sum_(n=0)^oo (1+1/n)^n^n x^n
$

== Minorante finden

Betrachte
$
b_n := 2^n^2
$
Aus Teilaufgabe b wissen wir, dass $sum b_n x^n$ für alle $x in K$ divergiert und $r = 0$.

Für große $n in NN$ gilt:

Betrachte die Folge 
$
(a_n ') := lim_(n->oo) root(n^2, 2^n^2) = lim_(n->oo) 2^((n^2)/(n^2)) = 2
$
Betrachte auch die Folge 
$
(b_n ') := lim_(n->oo) root(n^2, (1+1/n)^n^n) = lim_(n->oo) (1+1/n)^n^(n-2) > lim_(n->oo) (1+1/n)^n = e > 2
$
$==>$ $(b_n ')$ ist Majorant von $(a_n ')$ $==>$ $f(x)$ divergiert für alle $x in K$ $==>$ $r = 0$
#endproof