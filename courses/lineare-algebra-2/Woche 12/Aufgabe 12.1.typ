#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 12,
  problem-number: 1,
  doc
)

= Teilaufgabe i

$
op(tilde)_V := {(v, w) in V times V | v - w in ker(smar(f))}
$

$op(tilde)_V$ ist reflexiv, da $smar(0) in smar(f)$ und somit $x - x in ker(smar(f))$ für alle $x in V$. Also $(x, x) in op(tilde)_V$.

Weiterhin gilt für $x, y in V$ und $(x, y) in op(tilde)_V$, dass $smar(f)(x-y) = 0$ und somit $smar(f)(y-x) = -smar(f)(-y+x) = -smar(f)(x-y) = 0$. Folglich ist $y-x in ker(smar(f))$, $(y, x) in op(tilde)_V$ und $op(tilde)_V$ ist symmetrisch. 

Für $x, y, z in V$ und $(x, y) in op(tilde)_V, (y, z) in op(tilde)_V$ gilt $smar(f)(x-z) = smar(f)(x-y+y-z) = smar(f)(x -y) + smar(f)(y-z) = 0$. Damit ist $(x,z) in op(tilde)_V$, $op(tilde)_V$ ist also transitiv.

$==>$ $op(tilde)_V$ ist eine Äquivalenzrelation

= Teilaufgabe ii

Sei 
$
op(+): V \/op(tilde)_V times V \/op(tilde)_V -> V \/op(tilde)_V, quad ([x]_(op(tilde)_V) , [y]_(op(tilde)_V)) arrow.long.bar [x+y]_(op(tilde)_V)
\
op(dot): K times V \/op(tilde)_V -> V \/op(tilde)_V, quad (lambda, [x]_(op(tilde)_V)) arrow.long.bar [lambda x]_(op(tilde)_V)
$

Wir zeigen, dass die angegebenen Verknüpfungen wohldefiniert sind.

== $+$ ist wohldefiniert

Sei $x, y in V$, $[x], [y] in V\/op(tilde)_V$, $x != y$ und $x' in V, x' in [x]$.

Damit $+$ wohldefiniert ist, muss $x'+y in [x+y]$ gelten.
$
f(x'+y-(x+y)) = f(x'-x)+f(y-y) = 0 quad checkmark
$

== $op(dot)$ ist wohldefiniert

Sei $x in V, lambda in K$,

Es ist zu zeigen, dass $forall y in [x]: lambda y in [lambda x]$ gilt
$
f(lambda y - lambda x) = lambda f(y-x) = 0 quad checkmark
$
Damit sind die angegebenen Verknüpfungen wohldefiniert.

= Teilaufgabe iii

Sei die Wirkung $circf$ definiert mit
$
op(circf): V\/op(tilde)_V times A(V)\/op(tilde)_A -> A(V)\/op(tilde)_A, quad ([v]_op(tilde)_V, [x]_op(tilde)_A) arrow.bar [v]_op(tilde)_V circf [x]_op(tilde)_A := [v + x]_op(tilde)_A 
$
Damit $op(circf)$ wohldefiniert ist, müssen die Eigenschaften aus Definition 4.1 erfüllt sein.

== Assoziativität

Für $[v], [w] in V\/op(tilde)_V, [P] in A(V)\/op(tilde)_A$ gilt
$
([v] + [w]) circf [P] = [v + w] circf [P] = [(v + w) + P] = [v + (w + P)] \ = [v] op(circf) [w+P] = [v] circf ([w] op(circf) [P]) quad checkmark
$

== Neutrales Element

Es gilt $e := [0] in V\/op(tilde)_V$ und somit für $[P] in A\/op(tilde)_A$
$
[0] op(circf) [P] = [0 + P]  = [P] quad checkmark
$

= Teilaufgabe iv

Sei
$
F: A(V)\/op(tilde)_A -> f(A(V)), quad [P]_op(tilde)_A arrow.bar f(P )
$

== $F$ ist bijektiv

Sei $P, Q in A(V)$
$
F([P]) = F[Q]) ==> f(P) = f(Q) ==> smar(f(P)f(Q)) = 0 ==> smar(f)(smar(P Q)) = 0 \
==> smar(P Q) in ker(smar(f)) ==> P op(tilde)_A Q ==> [P] = [Q]
$

Sei $f(P) in f(A(V))$ beliebig, dann existiert $P in A(V)$ mit $[P] in A(V)\/op(tilde)_A$ und $P in [P]$ mit 
$
F([P]) = f(P)
$

Damit ist $F$ injektiv und surjektiv und folglich bijektiv.

== $F$ ist affin

Dazu muss $smar(F)$ linear sein.
$
smar(F)(smar([P] [Q])) := smar(F([P])F([Q])) = smar(f(P) f(Q)) = smar(f)(smar(P Q))
$
Da $smar(f)$ linear ist, ist auch $smar(F)$ linear.