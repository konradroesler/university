#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler und Conrad Chisolm],
  module-name: [Lineare Algebra und Analytische Geometrie  II\*],
  sheet-number: 5,
  problem-number: 3,
  doc
)

#set par(justify: false)

= Teilaufgabe i
Seien $h, g in W\*$.
$
f^\* (h + lambda g) = (h+ lambda g) circ f = h circ f + (lambda g) circ f = h circ f + lambda (g circ f) = f^\* (h) + lambda f^\* (g)
$

= Teilaufgabe ii

$
(g circ f)^\* (h) = h circ g circ f = f^* (g^* (h)) = (f^* circ g^*) (h) \
==> (g circ f)^* = f^* circ g^*
$
Verknüpfungen von linearen Abbildung sind linear. Also ist $f^* circ g^*$ linear.

= Teilaufgabe iii

== $f$ surjektiv $==>$ $f^*$ injektiv

$f$ surjektiv $==>$ $forall w in W: exists v in V: f(v) = w$ $==>$ Für alle $v in V:$ $(h_1 circ f) (v) = (h_2 circ f) (v)$ $<==>$ $h_1(f(v)) = h_2(f(v)) ==> h_1(w) = h_2(w)$ 

$==> h_1 = h_2$ 

$==>$ $f^*$ injektiv.

== $f$ injektiv $==>$ $f^*$ surjektiv

Sei $g: V -> K, v -> g(v)$. Es soll ein $h in W^*$ geben mit $(h circ f) = g$. Also $forall v in V: (h circ f) (v) = g(v)$. 

Sei $v != 0$. Dann ist $f(v) = w$ mit $w != 0$. Dann soll gelten $h(w) = g(v)$

#align(center, text(fill: red)[also darüber muss ich nochmal nachdenken])

#align(center, text(fill: green)[zur Not könnte ich einen netten Konstruktionsbeweis anbieten ])

== $f$ injektiv $==>$ $f^*$ surjektiv Conrad-style

Zu zeigen: $forall g(v) in V^* exists h in W^*: f^*(h)=g(v)$

Wir wählen das folgende $h in W^*$ aus:
$ h(w):=cases(k ",wenn ein" v in V "existiert, sodass" f(v)=w "und" g(v)=k "gilt",0 ",sonst") $

Wegen der Injektivität von $f$ existiert höchstens ein $v in V$, für welches $f(v)=w$ gilt. Wegen der Wohldefiniertheit von $g$ ist damit $k$ eindeutig bestimmt. Somit ist unsere gewählte Funktion $h(w) in W^*$ wohldefiniert. 

Ferner gilt per Konstruktion:
$ f^*(h)=h circ f(v)=h circ w=k=g(v) $
Folglich ist $f^*$ surjektiv, unter der Bedingung, dass $f$ injektiv ist.


= Teilaufgabe iv

Ist $f$ bijektiv, dann ist $f$ injektiv/surjektiv und mit iii ist $f^*$ surjektiv/injektiv also bijektiv.

$
(f^* circ (f^(-1))^*)(h) = f^*((f^(-1))^*(h)) = f^*(h circ f^(-1)) = h circ f^(-1) circ f = h
$
$==> f^* circ (f^(-1))^* = "Id" ==> (f^*)^(-1) = (f^(-1))^*$


= Teilaufgabe v

Für ein $k in NN$ gilt $f^k = 0$ und $f^(k-1) != 0 $
$
(f^*)^k (h) = h circ f^k = h circ 0 = 0
$
$
(f^*)^(k-1) (h) = h circ f^(k-1) = staudihaufen
$
Es gilt $f^(k-1) != 0$, also existiert ein $v in V$ mit $f^(k-1) (v) = v' in V$ und $v' != 0$. Sei $h in W^*$ mit $h(v') != 0$. Dann gilt 
$
(h circ f^(k-1)) (v') != 0
$
also
$
staudihaufen != 0
$

= Teilaufgabe vi

$M subset.eq V^*$ ist invariant unter $f^*$, d.h. $f^*(M) subset.eq M$
$
M^0 = {v in V | forall m in M: m(v) = 0}
$
zu zeigen: $f(M^0) subset.eq M^0$

$f(v) = v' in V$. Zu zeigen: $forall m in M: m(v') = 0$. 

Weil $f^*(m) in M$ und $v in M^*$ folgt:

$m(v') = m(f(v)) = (m circ f)(v) = (f^*(m))(v) = 0$

$==>$ $M^0$ ist invariant unter $f$