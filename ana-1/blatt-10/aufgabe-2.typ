#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 2", "Konrad Rösler")

= Aufgabe a

$
A_1 = { z in CC^* | "Re"(2/z) <= 2 }
$
Es soll gelten
$
"Re"(1/z) = "Re"(1/(a + b i)) = a/(a^2 + b^2) <= 2
$
Es folgt 
$
a/(a^2 + b^2) &<= 2 \
2a^2 + 2b^2 &>= a \
a^2 - 1/2 a + b^2 &>= 0
$
Betrachte die Kreisgleichung für einen Kreis mit Radius $1/4$ und Mittelpunkt $1/4 + 0 i$.
$
abs(z - 1/4) = 1/4 \
abs(a + b i - 1/4) = 1/4 \
abs(a - 1/4 + b i) = 1/4 \
sqrt((a - 1/4)^2 + b^2) = 1/4 \
sqrt(a^2 - 1/4 a + 1/16 + b^2) = 1\4 \
a^2 - 1/2 a + 1/16 + b^2 = 1/16 \
a^2 - 1/2 a + b^2 = 0
$
Dies entspricht dem obigen Term. Mit der Relation $>=$ ergbit sich folgendes Bild:

#figure(
  image("aufgabe_2_a.png", height: 8cm)
)

= Aufgabe b

$
A_2 = { z in CC | abs(z - 1) = "Re"(z) }
$
Wähle ein $z = a + b i in CC$. Es soll gelten:
$
abs(z - 1) = abs(a - 1 + b i) = "Re"(z) = a
$
Daraus folgt
$
abs(a - 1 + b i) &= a \
sqrt((a-1+b i)(a-1-b i)) &= a \
sqrt((a-1)^2 + b^2) &= a \
a^2 - 2a + 1 +b^2 &= a^2 \
-2a + 1 + b^2 &= 0 \
==> b = plus.minus sqrt(2a -1)
$
#pagebreak()
Wähle also $z in CC$ mit $a > 1/2$ und es ergibt sich folgende Funktion:

#figure(
  image("aufgabe_2_b.png", width: 80%)
)

= Aufgabe c

$
A_3 = { z in CC | z overline(z) + z - 3 overline(z) + 1 = 0 }
$
Wähle ein $z = a + b i in CC$. Dann gilt 
$
z overline(z) + z - 3 overline(z) + 1 &= a^2 + b^2 + a + b i - 3 a + 3 b i + 1 \
&= a^2 - 2 a + 1 + b^2 + 4 b i \
&= (a  - 1)^2 + b(b + 4 i) = 0 \
$
$
==> space b = 0 \
$
$
(a - 1)^2 = a^2 - 2 a + 1 = 0
$
Es folgt
$
a_(1"/"2) = 1 plus.minus sqrt(1 - 1) = 1
$
Somit gilt 
$
A_3 = {1}
$

#pagebreak()

So entsteht folgendes Bild:

#figure(
  image("aufgabe_2_c.png", height: 6cm)
)


