#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 2,
  problem-number: 2,
  doc
)

#let calF = $cal(F)$

= Teilaufgabe a

Die Vektorraumaxiome sind

#enum([$(calF, +)$ bildet eine Kommutative Gruppe],[Für die skalare Multiplikation gilt für alle $(x_n), (y_n) in calF$, $lambda, mu in RR$#enum([$lambda dot (mu dot (x_n)) = (lambda dot mu) dot (x_n)$],[$1_RR dot (x_n) = (x_n)$],[$lambda dot ((x_n) + (y_n)) = lambda dot (x_n) + lambda dot (y_n)$],[$(lambda + mu) dot (x_n) = lambda dot (x_n) + mu dot (x_n)$])])

== Kommutative Gruppe

Die Addition für reelle Folgen ist gliedweise definiert. Für zwei Folgen $(x_n)$ und $(y_n)$ gilt 
$
(x_n + y_n) = (x_1 + y_1, x_2 + y_2, ...)
$
O.B.d.A betrachte ein Glied der Folge $(x_n + y_n)$, für jedes Glied gelten die Körperaxiome für reelle Zahlen. Nach dieser Definition folgt 

- Assoziativität
- Kommutativität

aus den Eigenschaften der Addition auf den reellen Zahlen.

Sei $(0)$ die Folge mit allen Folgegliedern $x_n = 0$. Für eine Folge $(y_n) in calF$ gilt dann
$
(y_n) + (0) = (y_n + 0) = (y_n)
$
Mit der Kommutativität folgt, dass $(0)$ das neutrale Element bezüglich der Addition ist.

Sei für eine Folge $(x_n) in calF$ das inverse Element definiert durch $-(x_n) := (-x_0, -x_1, ...)$. Dann gilt 
$
(x_n) + (-(x_n)) = (x_n + (-x_n)) = (0) = e
$
Damit ist $(calF, +)$ eine kommutative Gruppe.

== Skalarmultiplikation

Die Skalarmultiplikation ist gliedweise definiert. Für einen Skalar $lambda in RR$ und eine Folge $(x_n) in calF$ gilt
$
lambda dot (x_n) = (lambda dot x_n) = (lambda dot x_0, lambda dot x_1,  ...)
$

#enum([
  Sei $lambda, mu in RR$ und $(x_n) in calF$. Dann gilt $#sspace$
  $
  lambda dot (mu dot (x_n)) = lambda dot (mu dot x_n) = (lambda dot (mu dot x_n)) = ((lambda dot mu) dot x_n) = (lambda dot mu) dot (x_n) 
  $
],[
  Sei $1_RR in RR$ das neutrale Element bezüglich der Multiplikation und $(x_n) in calF$. Dann gilt
  $
  1_RR dot (x_n) = (1_RR dot x_n) = (x_n)
  $
],[
  Sei $lambda in RR$ und $(x_n), (y_n) in calF$. Dann gilt
  $
  lambda dot (x_n + y_n) = (lambda dot (x_n + y_n)) = (lambda dot x_n + lambda dot y_n) \ = (lambda dot x_n) + (lambda dot y_n) = lambda dot (x_n) + lambda dot (y_n)
  $
],[
  Sei $lambda, mu in RR$ und $(x_n) in calF$. Dann gilt
  $
  (lambda + mu) dot (x_n) = ((lambda + mu) dot x_n) = (lambda dot x_n + mu dot x_n) \ = (lambda dot x_n) + (mu dot x_n) = lambda (x_n) + mu (x_n)
  $
])
$==>$ $(calF, +, dot)$ bildet einen Vektorraum
#endproof

= Teilaufgabe b

Sei $V$ ein Vektorraum und $U subset.eq V$.

Die  Untervektorraumaxiom sind 

Für alle $lambda, mu in K$ ($= RR$) und $u, w in U$ gilt 
#enum([
  $u+w in U$
],[
  $lambda dot w in U$
])

Der Vektorraum ist nicht leer, denn $(0) in cal(l)^2$ gilt.

Seien $(x_n), (y_n) in cal(l)^2$ Folgen und $lambda in RR$ ein Skalar.
#enum([
    $(x_n) + (y_n) = (x_n + y_n)$ mit $#sspace$
    $
    sum_(n = 0)^oo abs(x_n)^2 < oo  quad "und" quad sum_(n= 0)^oo abs(y_n)^2 < oo 
    $
    Dann soll gelten
    $
    sum_(n = 0)^oo abs(x_n + y_n)^2 < oo
    $
    #italic[Beweis:]

    Sei o.B.d.A
    $
    sum_(n = 0)^oo abs(x_n)^2 <= sum_(n = 0)^oo abs(y_n)^2
    $
    $
    sum_(n = 0)^oo abs(x_n + y_n)^2 <= sum_(n = 0)^oo (abs(x_n) + abs(y_n))^2 = sum_(n = 0)^oo abs(x_n)^2 +2 abs(x_n) abs(y_n) + abs(y_n)^2 \
    = sum_(n = 0)^oo abs(x_n)^2 + sum_(n = 0)^oo abs(y_n)^2 + sum_(n = 0)^oo 2 abs(x_n) abs(y_n) <= sum_(n = 0)^oo abs(x_n)^2 + sum_(n = 0)^oo abs(y_n)^2 + sum_(n = 0)^oo 2 abs(y_n)^2 \
    = sum_(n = 0)^oo abs(x_n)^2 + 3 sum_(n = 0)^oo abs(y_n)^2 < oo
    $
    $==> (x_n + y_n) in cal(l)^2$
    #v(1em)
],[
  $lambda dot (x_n) = (lambda dot x_n)$ mit 
  $
  sum_(n = 0)^oo abs(x_n)^2 < oo
  $
  #italic[Beweis:] 
  $
  sum_(n = 0)^oo abs(lambda x_n)^2 = sum_(n = 0)^oo abs(lambda)^2 abs(x_n)^2 = lambda^2 sum_(n = 0)^oo abs(x_n)^2 < oo 
  $
])
$==> cal(l)^2$ ist ein Untervektorraum von $calF$.
#endproof

= Teilaufgabe c

Die Skalarproduktaxiome für reelle Skalarprodukte sind
#enum[Linearität][Symmetrie][positive Definitheit]

== Linearität

Sei $lambda, mu in RR$ und $(x_n), (y_n), (z_n) in cal(l)^2$.

Es soll gelten
$
ip(lambda (x_n) + mu (y_n), (z_n)) = lambda ip((x_n), (z_n)) + mu ip((y_n), (z_n))
$

#italic[Beweis:]
$
ip(lambda (x_n) + mu (y_n), (z_n)) = ip((lambda x_n) + (mu y_n), (z_n)) \
= ip((lambda x_n + mu y_n), (z_n)) = sum_(n=0)^oo (lambda x_n + mu y_n) z_n \
= sum_(n =0)^oo lambda x_n z_n + mu y_n z_n = sum_(n=0)^oo lambda x_n z_n + sum_(n = 0)^oo mu y_n z_n \
= lambda sum_(n = 0)^oo x_n dot z_n + mu sum_(n = 0)^oo y_n dot z_n = lambda ip((x_n), (z_n)) + mu ip((y_n), (z_n))
$ 

== Symmetrie

Seien $(x_n), (y_n)$ Folgen in $cal(l)^2$.

Es soll gelten
$
ip((x_n), (y_n)) = ip((y_n), (x_n))
$

#italic[Beweis:]
$
ip((x_n), (y_n)) = sum_(n = 0)^oo x_n dot y_n = sum_(n = 0)^oo y_n dot x_n = ip((y_n), (x_n))
$

== Positive Definitheit

Sei $(x_n)$ eine Folge in $cal(l)^2$

Es soll gelten
$
ip((x_n), (x_n)) in RR_0^+ quad "und" quad ip((x_n), (x_n)) = 0 <==> (x_n) = 0
$

#italic[Beweis:]

Erste Aussage:
$
ip((x_n), (x_n)) = sum_(n = 0)^oo x_n^2 
$
Da $0 <= x_n^2$ und $sum x_n^2 < oo$
$
==> 0 <= sum_(n = 0)^oo x_n^2 < oo ==> ip((x_n), (x_n)) in RR_0^+ 
$
und zweite Aussage 
$
ip((x_n), (x_n)) = 0 <==> (x_n) = 0
$
$
sum_(n = 0)^oo x_n^2 = 0
$
Mit $x_n^2 >0$ folgt $x_n = 0$ für alle $n in NN$.
$
==> (x_n) = 0
$
#endproof