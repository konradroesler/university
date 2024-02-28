#import "../utils.typ": italic, page_header

#set document(title: "Übung 9, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 9, Aufgabe 2", "Konrad Rösler")

= Teilaufgabe a

$
abs(z+w)^2 + abs(z-w)^2 &= (z+w) overline((z+w))+(z-w)overline((z-w)) \
&= (z+w)(overline(z)+ overline(w)) + (z-w)(overline(z)-overline(w)) \
&= (z overline(z) + z overline(w) + overline(z) w + w overline(w)) + (z overline(z) - z overline(w) - overline(z) w + w overline(w)) \
&= 2 z overline(z) + 2 w overline(w) \
&= 2 abs(z)^2 + 2 abs(w)^2 \
&= 2(abs(z)^2 + abs(w)^2)
$

Geometrische Bedeutung:

Betrachtet man die komplexen Zahlen in einem kartesischen Koordinatensystem, so kann man mit den komplexen Zahlen $w, z$ ein Parrallelogram aufspannen. Dabei entspricht $z + w$ und $z - w$ den Diagonalen des Parallelogramms. Die Gleichung setzt also die Quadrate der vier Seiten des Parallelogramms gleich zu den Quadraten der beiden Diagonalen des Parallelogramms.

= Teilaufgabe b

Sei $K$ die Menge aller komplexen Zahlen, welche innerhalb des Kreises liegen, dann ist $K$ definiert als 
$
K := {z in CC | abs(z - c) < R}
$
Betrachtet man die komplexe Zahlenebene in einem kartesischen Koordinatensysetm, beschreibt die Differenz zwischen $z$ und $c$ eine komplexe Zahl, welche von $z$ zu $c$ zeigt. Ist die Länge dieser komplexen Zahl kleiner als der Radius des Kreises, zeigt $z - c$ auf einen Punkt innerhalb des Kreises.

= Teilaufabe c

Sei $z = a + i b$, $w = c + i d$. Es gilt $abs(w) = 1$ und es soll gelten $z = r w, r in RR$.

Wähle ein beliebiges $r$. Wähle dann $c = a / r$ und $d = b / r$. Um zu prüfen, ob die Bedingung gilt, setzen wir ein.
$
z &= r w \
&= r (c + i d) \
&= r (a / r + i b / r) \
&= a + i b \
&checkmark
$

#pagebreak()

= Teilaufgabe d

$
abs(abs(z) - abs(w)) &<= abs(z - w) \
abs(abs(z) - abs(w)) &<= sqrt((z-w)(overline(z-w))) \
abs(sqrt(z overline(z)) - sqrt(w overline(w))) &<= sqrt((z-w)(overline(z-w))) \
z overline(z) - 2 sqrt(z overline(z) w overline(w)) + w overline(w) &<= (z-w)(overline(z-w)) \
2 sqrt(z overline(z) w overline(w)) &<= z overline(w) + w overline(z) \
4 z overline(z) w overline(w) &<= z z overline(w) overline(w) + 2 z overline(z) w overline(w) + w w overline(z) overline(z) \
2 z overline(z) w overline(w) &<= z z overline(w) overline(w) + w w overline(z) overline(z) \
0 &<= z z overline(w) overline(w) - 2 z overline(z) w overline(w) + w w overline(z) overline(z) \
0 &<= (z overline(w) + w overline(z))^2 \
&checkmark
$


