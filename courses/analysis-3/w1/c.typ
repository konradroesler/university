#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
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

zu zeigen: $(cal(R), symdif, sect)$ ist ein Unterring von $(cal(P)(Omega), symdif, sect)$

#startproof

Mengenringe sind nicht leer.

$(cal(R), symdif)$ ist eine kommutative abelsche Gruppe.

Kommutativität, Assoziativiät, das neutrale und inverse Element folgen aus 42.3.

$(cal(R), symdif)$ ist ein ablescher Monoid.

Kommutativität, Assoziativität und das neutrale Element $e := cal(R)$ sind für $sect$ bekannt.

Die Distributivität folgt aus 42.3.

"$<==$":

$(cal(R), symdif, sect)$ ist ein Unterring von $(cal(P)(Omega), symdif, sect)$.

zu zeigen: $cal(R)$ ist ein Mengenring. Also sind die Eigenschaften aus 42.5 nachzuweisen.

a) folgt aus der Existenz des neutralen Elements. 

b) + c)
$
A without B = (A symdif B) sect A \ 
A union B = (A symdif B) symdif (A sect B)
$

Und $cal(R)$ ist stabil bezüglich $symdif$ und $sect$.

Damit ist $cal(R)$ ein Mengenring.

#endproof
