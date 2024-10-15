#import "../utils/utils.typ": *
#import "../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Teilaufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [1],
  problem-number: [c],
  doc
)

$
cal(R) subset cal(P)(Omega) "Mengenring" <==> (cal(R), symdif, sect) "ist ein Unterring von" (cal(P)(Omega), symdif, sect)
$

#startproof

"$==>$":

$cal(R) subset cal(P)(Omega)$ ist ein Mengenring.

Dazu prüfen wir die Unterringaxiome:

zu zeigen: $(cal(R), symdif)$ ist eine Untergruppe von $(cal(P)(Omega), symdif)$.

#startproof

Abgeschlossenheit bezüglich $symdif$ folgt aus 42.5.

Für jeden Mengenring gilt $emptyset in cal(R)$, also ist das neutrale Element bezüglich $symdif$ enthalten.



Die Abgeschlossenheit bezüglich $sect$ folgt aus 42.5.

#endproof
