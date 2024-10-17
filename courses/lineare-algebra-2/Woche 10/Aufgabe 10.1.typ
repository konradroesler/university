#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 10,
  problem-number: 1,
  doc
)
$
op(tilde) := {(m, m') in M times M | m' in G circf m} \
G_m := {g in G | g circf m = m}
$

= Teilaufgabe i

Eine Äquivalenzrelation ist relflexiv, symmetrisch und transitiv.

== Reflexivität

Für alle $m in M$ gilt $m = e circf m$. Es folgt $m in G circf m$ und somit $(m,m) in op(tilde)$.

== Symmetrie

Seien $m, n in M$ beliebig mit $(m,n) in op(tilde)$. Also gilt $ n in G circf m$ und es existiert ein $g in G$ mit 
$
n = g circf m 
$
Nach Gruppeneigenschaften existiert dann auch ein $g^(-1) in G$ mit 
$
g^(-1) circf n = g^(-1) circf (g circf m ) = (g^(-1) circ g) circf m = e circf m = m
$
Also gilt 
$
(m, n) in op(tilde) ==> (n, m) in op(tilde)
$

== Transitivität

Sei $m, n, k in M$. Es gelte $(m, n) in op(tilde)$ und $(n, k) in op(tilde)$. Also existieren $g_1, g_2 in G$ mit 
$
n = g_1 circf m wide k = g_2 circf n
$
Daraus folgt
$
k = g_2 circf (g_1 circf m) = (g_2 circ g_1) circf m
$
Nach der Abgeschlossenheit von $G$ ist $g_2 circ g_1 in G$. Also gilt
$
k in G circf m ==> (m, k) in op(tilde)
$
Damit sind die drei Eigenschaften erfüllt. $op(tilde)$ ist folglich eine Äquivalenzrelation.

= Teilaufgabe ii

$G_m$ ist nicht leer, da $e circf m=m$ gilt und hieraus $e in G_m$ folgt. Somit ist das neutrale Element von $G$ auch das neutrale Element von $G_m$.

Es ist zu zeigen, dass für alle $g_1, g_2 in G_m$ auch $g_1 circ g_2 in G_m$ gilt. Wir wissen
$
g_1 circf m = m quad "und" quad g_2 circf m = m
$ 
es folgt direkt
$
g_1 circf (g_2 circf m) = (g_1 circ g_2) circf m = m
$
Also gilt $g_1 circ g_2 in G_m$. Damit ist $G_m$ eine Untergruppe von $G$.

#sect_delim

= 
$
G := "SO"_2 (RR) := {A in O_2 (RR) | det(A) = 1} \
M := {x in RR^2 | norm(x)_2 <= 1}, quad circf(A, x) := A x
$

== Berechnung der Bahn

Bahn von $x = mat(0, 0)^T$
$
G circf x = {circf(A, x) | A in G} = { A x | A in G} = {mat(0,0)^T}
$

Bahn von $x = mat(1, 0)^T$
$
G circf x = {A mat(1,0)^T | A in G} = {mat(c, s)^T | c, s in [-1, 1]}
$
Die Bahn von $x = mat(1,0)^T$ folgt aus Aufgabe 3 von Blatt 8.

== Berechnung des Stabilisators

Stabilisator von $x = mat(0,0)^T$
$
G_x = {A in G | A circf x = x} = { A in G | A mat(0,0)^T = mat(0,0)^T} = G
$
Dies ist mit dem Ergebnis für die Bahn vereinbar.

Stabilisator von $x = mat(1,0)^T$
$
G_x = {A in G | A mat(1,0)^T = mat(1,0)^T} = {A  in G | mat(1 dot a  + 0 dot b;1 dot c + 0 dot d) = mat(1,0)^T} = {mat(1,0;0,1)}
$
Man sieht direkt, dass $a = 1$ gelten muss, dann folgt aus Aufgabe 3 Blatt 8, dass $d = 1$ gilt. Weitherhin folgt, da $1 dot c+0 dot d=0$ gelten soll, dass $c = 0$ gilt und wieder mit Aufgabe 3 Blatt 9 folgt dann auch $b = 0$  .