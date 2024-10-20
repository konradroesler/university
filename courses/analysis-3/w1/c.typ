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
frak(R) subset frak(P)(Omega) "Mengenring" <==> (frak(R), symdif, sect) "ist ein Unterring von" (frak(P)(Omega), symdif, sect)
$

#startproof

"$==>$":

$frak(R) subset frak(P)(Omega)$ ist ein Mengenring.

zu zeigen: $(frak(R), symdif, sect)$ ist ein Unterring von $(frak(P)(Omega), symdif, sect)$

#startproof

Mengenringe sind nicht leer.

$(frak(R), symdif)$ ist eine kommutative abelsche Gruppe.

Kommutativität, Assoziativiät, das neutrale und inverse Element folgen aus 42.3.

$(frak(R), symdif)$ ist ein abelscher Monoid.

Kommutativität, Assoziativität und das neutrale Element $e := frak(R)$ sind für $sect$ bekannt.

Die Distributivität folgt aus 42.3.

"$<==$":

$(frak(R), symdif, sect)$ ist ein Unterring von $(frak(P)(Omega), symdif, sect)$.

zu zeigen: $frak(R)$ ist ein Mengenring. Also sind die Eigenschaften aus 42.5 nachzuweisen.

a) folgt aus der Existenz des neutralen Elements. 

b) + c)
$
A without B = (A symdif B) sect A \ 
A union B = (A symdif B) symdif (A sect B)
$

Und $frak(R)$ ist stabil bezüglich $symdif$ und $sect$.

Damit ist $frak(R)$ ein Mengenring.

#endproof
