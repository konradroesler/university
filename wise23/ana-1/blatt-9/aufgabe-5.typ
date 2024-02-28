#import "../utils.typ": bold, page_header

#set document(title: "Übung 9, Aufgabe 5", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 9, Aufgabe 5", "Konrad Rösler")

= Teilaufgabe a

Die Reihe, die die Höhe des Paketbergs beschreibt ist definiert als
$
H = sum_(n = 0)^infinity 1/3^n = sum_(n = 1)^infinity (1/3)^n
$
Berechne den Grenzwert dieser Reihe (geometrische Reihe).
$
sum_(n = 0)^infinity (1/3)^n = 1 / (1-1/3) = 3/2
$
Die Äste müssten in mindestens 1,5 Metern höhe sein.

Betrachte die Reihe 
$
sum_(n = 0)^infinity (1/2)^n
$
Dies ist auch eine geometrische Reihe mit dem Grenzwert
$
sum_(n = 0)^infinity (1/2)^n = 1 / (1 - 1/2) = 2
$
Um das erste Geschenk auszupacken, also $n = 0$, benötigt Ferdi eine Zeit von einer Minute.

Man erhält die Reihe mit der Rechnung:
$
1/(1-x) &= 2 \
1 &= 2 - 2x \
-1 &= -2x \
1 &= 2x \
x &= 1/2
$

= Teilaufgabe b

Das Volumen ist gegeben durch
$
V_n = 1 - sum_(k = 1)^n (3n^2 + 3n + 1)/(n^3 dot (n+1)^3)
$
Damit ist die Seitenlänge gegeben durch 
$
a_n = root(3, V_n) = root(3, 1 - sum_(k = 1)^n (3k^2 + 3k + 1)/(k^3 dot (k+1)^3))
$
Die Höhe des Stapels ist gegeben durch
$
H = sum_(n = 1)^infinity a_n = sum_(n = 1)^infinity sum_(k = 1)^n (3k^2 + 3k + 1)/(k^3 dot (k+1)^3)) 
$
