#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 5,
  problem-number: 2,
  doc
)

= Teilaufgabe i

== $Phi_V$ linear

Sei $v, w in V$, $lambda in K$, $f in V^*$

$
Phi_V (v + lambda w) = Phi_(v+ lambda w) (f) = f(v + lambda w) = f(v) + lambda f(w) \
= Phi_v (f) + lambda Phi_w (f) = Phi_V (v) + lambda Phi_V (w)
$
$==>$ $Phi_V$ linear

== $Phi_V$ injektiv

Sei $v in ker(Phi_V)$. Dann gilt $Phi_V = 0$.

$
Phi_V (v) = 0 \
<==> forall f in V: Phi_v (f) = 0 \ 
<==> forall f in V: f(v) = 0 \
==> f = 0 \
==> ker(Phi_V) = {0}
$

$==> Phi_V$ injektiv

= Teilaufgabe ii

Nach Satt 2.11 existiert eine duale Basis $B^*$ zu $B$. Dann existiert auch eine biduale Basis $B^(**)$ zu $B^*$. Dann gilt 
$
dim V = dim V^* = dim V^(**)
$
$==> V isomorph V^(**)$


= Teilaufgabe iii

$
f = Phi_W^(-1) circ f^(**) circ Phi_V <==> f^(**) circ Phi_V = Phi_W (f) <==> Phi_v circ f^(*) = Phi_W (f)
$

$
Phi_W (f(v)) = Phi_(f(v)) (h) = h(f(v)) = (h circ f)(v) = f^(*)(h)(v) \
(Phi_v circ f^(*))(h)(v) = f^*(h)(v)
$