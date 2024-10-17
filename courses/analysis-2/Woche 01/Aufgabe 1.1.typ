#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 1,
  problem-number: 1,
  doc
)

= Teilaufgabe a
$
f_n (x) = x/(1+n^2 x^2), space space x in [0,1] =: K
$

== Supremum finden
Dazu bilden wir die erste Ableitung von $f_n$.
$
f_n '(x) = (1+n^2x^2-2n^2x^2)/(1+n^2x^2)^2 = (1-n^2x^2)/(1+n^2x^2)^2
$
Wir suchen die Extremstelle, also soll $f_n '(x) = 0$ gelten.
$
f_n '(x) = 0 \
<==> 1-n^2x^2 = 0 <==> 1= n^2x^2 \
<==> x^2 = 1/n^2 <==>^(x in K) x = 1/n
$
Und es gilt 
$
f_n '(1/n) = 1/(2n)
$
== Grenzfunktion $f$ raten

Bei einfacher Grenzwertbetrachtung an einem beliebigen $x in K$ sehen wir,
$
lim_(n -> oo) x/(1+n^2x^2) = 0
$
dass sich die Nullfunktion als mögliche Grenzfunktion eignet.

Sei also $f = 0$.

== Probe mit Satz 20.6

Es soll gelten
$
lim_(n -> oo)  norm(f_n - f) = 0
$
Beweis:
$
lim_(n -> oo) norm(f_n - f)_K &= lim_(n -> oo) norm(f_n - 0)_K \
&= lim_(n -> oo) norm(f_n)_K \
&= 1/(2n) \
&= 0
$
$==>$ $(f_n)$ konvergiert gleichmäßig gegen $f = 0$ auf $K = [0,1]$.
#endproof

= Teilaufgabe b

$
f_n (x) = (n x)/(1+ n^2x^2)
$

== Supremum finden
Dazu bilden wir die erste Ableitung von $f_n$.
$
f_n '(x) = (n(1+n^2x^2)-n x(2x n^2))/(1+n^2x^2)^2 = (n-n^3x^2)/(1+n^2x^2)^2
$
Wir suchen die Extremstelle, also soll $f_n '(x) = 0$ gelten.
$
f_n '(x) = 0 \
<==> n-n^3x^2 = 0 <==> 1= n^2x^2 \
<==> x^2 = 1/n^2 <==>^(x in K) x = 1/n
$
Und es gilt 
$
f_n '(1/n) = 1/2
$
== Grenzfunktion $f$ raten

Bei einfacher Grenzwertbetrachtung an einem beliebigen $x in K$ sehen wir,
$
lim_(n -> oo) (n x)/(1+n^2x^2) = 0
$
dass sich die Nullfunktion als mögliche Grenzfunktion eignet.

Sei also $f = 0$.

== Punktweise Konvergenz

Dazu soll für alle $x in K$ gelten
$
forall epsilon > 0: exists N in NN: forall n >= N: abs(f_n - f) < epsilon
$
Beweis:

Sei $x in K$, dann gilt
$
lim_(n -> oo) abs(f_n - f) &= lim_(n -> oo) abs(f_n - 0) \
&= lim_(n -> oo) abs((n x)/(1+n^2 x^2)) \
&= lim_(n -> oo) abs(n/n dot x/(1/n + n x^2)) \
&= lim_(n -> oo) abs(x/(1/n + n x^2)) \
&= 0 < epsilon
$

== Gleichmäßige Konvergenz

Um die gleichmäßige Konvergenz zu widerlegen nutzen wir 20.6.
$
lim_(n->oo) norm(f_n - f)_K = 0 <==> f_n "konv. glm."
$
$==>^(not)$
$
lim_(n->oo) norm(f_n - f)_K != 0 <==> f_n "konv. nicht glm."
$
Beweis:
$
lim_(n->oo) norm(f_n - f)_K &= lim_(n->oo) norm(f_n)_K \
&= 1/2 !=0
$
$==>$ $f_n$ konvergiert nicht gleichmäßig gegen $f$.
#endproof