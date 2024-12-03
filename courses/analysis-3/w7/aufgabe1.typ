#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [7],
  problem-number: [1],
  doc
)

= Teilaufgabe a)

$f_1$ ist stetig, also auch messbar. Mit 45.24 ist $f_1 dot lambda^1$ dann ein Maß mit Dichte $f_1$. Es bleibt zu zeigen, dass $f_1 dot lambda^1 (RR) = 1$ gilt.
$
f_1 dot lambda^1 (RR) &= integral_RR dd(lambda^1)(x) f_1 (x) \
&= integral_RR dd(lambda^1)(x) 1/sqrt(2 pi) e^(-x^2/2) \
&= 1/sqrt(2pi) integral_RR dd(lambda^1) e^(-x^2/2)\
&= 2/sqrt(2pi) integral_-oo^(oo) dd(x) e^(-x^2/2)
$
Substitution: $x= sqrt(2 t), dv(x, t) =  1/sqrt(2 t)$ ergibt
$
&= 2/sqrt(2 pi) integral_0^oo dd(t) 1/sqrt(2 t) e^(-t) \
&= 2/sqrt(2pi) 1/sqrt(2) integral_0^oo dd(t) t^(-1/2) e^(-t) \
&= 2/sqrt(2pi) 1/sqrt(2) Gamma(1/2)
$
Aus 48.7 entnehmen wir $Gamma(1/2) = sqrt(pi)$. Damit ergibt sich
$
&= 2/sqrt(2pi) dot 1/sqrt(2) dot sqrt(pi) \
&= 1
$
Damit ist $f_1 dot lambda^1$ ein Wahrscheinlichkeitsmaß.

= Teilaufgabe b)

Zuerst zeigen wir, dass $f_2 dot delta$ ein Maß ist. Dazu 
$
f_2 dot delta(emptyset) = sum_(n in emptyset) f_2 (n) = 0
$
Und noch die Subadditiviät 
$
f_2 dot delta(union.big_(k in NN A_k)) = &sum_(n in union.big_(k in NN) A_k) f_2 (n) \
&= sum_(k in NN) sum_(n in A_k) f_2 (n) \
&= sum_(k in NN) f_2 dot delta(A_k)
$
Damit ist $f_2 dot delta$ ein Maß. Es bleibt zu zeigen, dass $f_2 dot delta(NN) = 1$ gilt. Es gilt
$
f_2 dot delta(N) &= sum_(n in NN) f_2 (n) \
&= sum_(n in NN) lambda^n/n! \
&= e^(-lambda) sum_(n in NN) lambda^n/n! \
&= e^(-lambda) e^lambda \
&= e^(-lambda + lambda) \
&= 1
$
Damit ist $f_2 dot delta$ ein Wahrscheinlichkeitsmaß.

= Teilaufgabe d)

Wir berechnen zuerst $E$:
$
E &= integral_(n in NN) dd(f_2 dot delta)(x) x \
&= sum_(n in NN) f_2 (n) dot n \
&= sum_(n in NN) lambda^n/n! e^(-lambda) dot n \
$
Für $n= 0$ ist der Summand gleich Null, also können wir den Index bei Eins starten lassen und kürzen.
$
&= sum_(n in NN^*) lambda^n/(n-1)! e^(-lambda) \
&= e^(-lambda) sum_(n in NN^*) lambda^n/(n-1)! \
&= e^(-lambda) dot lambda dot sum_(n in NN^*) lambda^(n-1)/(n-1)! \
$
Eine weitere Indexverschiebung ergibt
$
&= e^(-lambda) dot lambda dot sum_(n in NN) lambda^n/n! \
&= e^(-lambda) dot lambda dot e^lambda \
&= lambda
$
Wir berechnen nun $V$:
$
V &= integral_NN dd(f_2 dot delta)(x) (x - lambda)^2 \
&= sum_(n in NN) f_2 (n) (n - lambda)^2 \
&= sum_(n in NN) lambda^n/n! (n - lambda)^2 \
&= sum_(n in NN) lambda^n/n! dot n^2 - sum_(n in NN) lambda^n/n! dot 2 n lambda + sum_(n in NN) lambda^n/n! dot lambda^2
$
Für den ersten Term verwenden wir die gleiche Umformung wie für die Berechnung von $E$ und erhalten
$
sum_(n in NN) lambda^n/n! dot n^2 &= lambda dot sum_(n in NN) lambda^n/n! dot n \
&= lambda^2 dot sum_(n in NN) lambda^n/n! \
&= lambda^2 e^lambda
$
Für den zweiten Term gilt 
$
sum_(n in NN) lambda^n/n! &= 2 lambda dot sum_(n in NN) lambda^n/n! dot n \
&= 2 lambda^2 dot sum_(n in NN) lambda^n/n! \
&= 2 lambda^2 e^lambda
$
Für den dritten Term gilt 
$
sum_(n in NN) lambda^n/n! dot lambda^ = lambda^2 e^lambda
$
In Summe erhalten wir 
$
V = lambda^2 e^lambda - 2 lambda^2 e^lambda + lambda^2 e^lambda = 0
$
