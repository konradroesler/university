#import "../utils.typ": bold

#set document(title: "Übung 9, Aufgabe 5", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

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

= Teilaufgabe b

Die Zeit zum Auspacken pro Päckchen steht in Proportion zu der Oberfläche des Päckchens, der Zusammenhang von Volumen und Fläche lautet
$
V = a^3, A = 6 a^2
$
Es gilt für das Volumen 
$
V_n = (3 n^2 + 3 n + 1) / (n^3 dot (n + 1)^3)
$
Also gilt für die Seitenlänge des Würfels
$
a_n^3 = (3 n^2 + 3 n + 1) / (n^3 dot (n + 1)^3) \
a_n  =  root(3, 3 n^2 + 3 n + 1)/(n dot (n+1))
$
Und für die Fläche gilt schließlich 
$
A_n = 6 a_n^2 = ((3 n^2 + 3 n + 1)^(2/3)) /(6 n^2 dot 6(n+1)^2)
$
Die Auspackzeit lässt sich durch folgende Reihe beschreiben.
$
T = sum_(n = 0)^infinity c A_n, space c in RR \
= sum_(n = 0)^infinity c/6 dot 3 ((3 n^2 + 3 n + 1)^(2/3)) / (n^2 dot (n+1)^2)
$
Diese Reihe divergiert, da die harmonische Reihe ein Minorant dieser Reihe ist. Somit wird Heine auch noch zu Neujahr auspacken.

Die Höhe des Stapels von Geschenken lässt sich ausdrücken mit 
$
sum_(n = 0)^infinity root(3, 3 n^2 + 3 n + 1)/(n dot (n+1))
$ 
Auch diese Reihe divergiert, da die harmonische Reihe ein Minoratn dieser Reihe ist. Somit ist Heine nicht in der Lage, die Boxen zu stapeln.
