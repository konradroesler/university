#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 7,
  problem-number: 1,
  doc
)

Betrachte
$
L_n = {B_(1/n) (p) | p in X}
$
Jedes $L_n$ ist eine offene Überdeckung von $X$. Weil  $X$ kompakt ist, existiert eine endliche Überdeckung $L'_n$ von $X$.
Sei eine Basis
$
B = union.big_(n in NN) L'_n
$
Diese Vereinigung von abzählbar vielen Mengen welche endlich viele Elemente enthalten ist wieder abzählbar.

zu zeigen: $B$ ist Basis der Topologie 

Sei $cal(O) subset X$ eine offene Menge. Sei $x in cal(O)$, diese Punkt ist $epsilon$ vom Rand entfernt. Betrachte $epsilon/2$. Es existiert ein Punkt $p$ so dass $B_(epsilon/2)$