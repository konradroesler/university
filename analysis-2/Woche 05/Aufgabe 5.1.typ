#import "/Templates/utils.typ": *
#import "/Templates/template.typ": uni-assignment-template
#import "@preview/tablex:0.0.7": tablex, gridx, hlinex, vlinex, colspanx, rowspanx
//Metadata specifications

#show: doc => uni-assignment-template(
  title: [Lösung zur Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis II\*],
  sheet-number: 5,
  problem-number: 1,
  doc
)

= Teilaufgabe a

$A^circ subset.eq B^circ$: Mit Aufgabe 1 b) von Präsenzübungsblatt 5 gilt 
$
union.big_(M subset.eq A) A = A^circ, quad M "offen"
$
Wegen $A subset.eq B$ gilt für alle $M$, dass $M subset.eq B$ und $M$ offen, also
$
A^circ = union.big_(M subset.eq A) M subset.eq union.big_(M subset.eq B) M = B^circ
$
$==>$ $A^circ subset.eq B^circ$

$macron(A) subset.eq macron(B)$: Mit Aufgabe 1 c) von Präsenzübungsblatt 5 gilt
$
//sect.big_(M supset.eq A) M = macron(A), quad

sect.big_(M supset.eq B) M = macron(B), wide M "abgeschlossen"
$
Wegen $A subset.eq B$ gilt für alle $M$, dass $M supset.eq A$ und $M$ abgeschlossen, also
$
macron(A) = sect.big_(M supset.eq A) M subset.eq sect.big_(M supset.eq B) M = macron(B)
$

= Teilaufgabe b

$A^circ sect B^circ = (A sect B)^circ$

"$supset.eq$": Es gilt $A sect B subset.eq A$ und $A sect B subset.eq B$. Aus Aufgabenteil a) folgt $(A sect B)^circ subset.eq A^circ$ und $(A sect B)^circ subset.eq A^circ$. Daraus folgt $(A sect B)^circ subset.eq A^circ sect B^circ$

"$subset.eq$": Sei $x in A^circ sect B^circ$. Dann ist $x in A and x in B and x in.not diff A and x in.not diff B.$. Also ist $x in A sect B$ und somit auch in $(A sect B)^circ$.

$macron(A) union macron(B) = overline(A union B)$

"$subset.eq$": Es gilt $A subset.eq A union B$ und $B subset.eq A union B$. Aus Aufgabenteil a) folgt $macron(A) subset.eq overline(A union B)$ und $macron(B) subset.eq overline(A union B)$. Daraus folgt $macron(A) union macron(B) subset.eq overline(A union B)$.

"$supset.eq$": Sei $x in overline(A union B)$. Dann ist $x in A union B or x in diff (A union B)$. Sei $x in A union B$, dann folgt die Aussage direkt. Sei also $x in diff(A union B)$. Dann ist $x$ RP von $A$ oder RP von $B$ und somit $x in diff A$ oder $x in diff B$. Damit folgt $x in macron(A) union macron(B)$ $==>$ "$supset.eq$"

= Teilaufgabe c

Es gilt $A subset A union B$, also gilt sowohl $A^circ subset (A union B)^circ$ also auch $B^circ subset (A union B)^circ$. Damit gilt auch $A^circ union B^circ subset (A union B)^circ$. 

Es gilt $A sect B subset A$ und $A sect B subset B$. Also gilt auch $overline(A sect B) subset macron(A)$ und $overline(A sect B) subset macron(B)$. Daraus folgt $overline(A sect B) subset macron(A) sect macron(B)$.

= Teilaufgabe d

Gegenbeispiel 1: Sei $A = [0, 1], B = [1, 2]$. Dann ist $A^circ union B^circ = ]0, 2[ without {1}$ aber $(A union B)^circ = ]0, 2[$.

Gegenbeispiel 2: Sei $A = ]0, 1[, B = ]1, 2[$. Dann ist $macron(A) sect macron(B) = {1}$ aber $overline(A sect B) = emptyset$.