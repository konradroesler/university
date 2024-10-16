#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 5", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 5", "Konrad Rösler")

= Aufgabe a

Eine komplexe Zahl $z = a + b i in CC$ wird auf eine komplexe Zahl $w = 1/z in CC$ abgebildet. 

Es gilt 
$
1/z = 1/(a + b i) = (a - b i)/(a^2 + b^2) = a/(a^2 + b^2) - b/(a^2 + b^2) i 
$
Der Betrag von $z$ ist
$
abs(z) = sqrt(z overline(z)) = sqrt((a + b i)(a - b i)) = sqrt(a^2 + b^2)
$
und der Betrag von $1/z$ ist
$
abs(1/z) = sqrt(1/z overline(1/z)) = sqrt(1/z 1/overline(z)) \ = sqrt((a/(a^2 + b^2) - b/(a^2 + b^2) i)(a/(a^2 + b^2) + b/(a^2 + b^2) i)) \ = sqrt(a^2/(a^2 + b^2)^2 + b^2/(a^2 + b^2)^2) \ = sqrt((a^2 + b^2)/(a^2 + b^2)^2) \ = sqrt(1/(a^2 + b^2)) \ = 1/sqrt(a^2 + b^2) \ = 1/abs(z)
$
Betrachten wir $z$ auf der komplexen Ebene, so streckt die Abbildung die Zahl um den Wert $1/(a^2 + b^2)$ und spiegelt sie an der $x$-Achse.

= Aufgabe b

Eine komplexe Zahl $z = a + b i in CC$ wird auf eine komplexe Zahl $w = 1/overline(z) in CC$ abgebildet.

Es gilt 
$
w = 1/overline(z) = 1/(a - b i) = (a + b i)/(a^2 + b^2) = a/(a^2 + b^2) + b/(a^2 + b^2) i
$
Der Betrag von $w$ ist 
$
abs(w) = 1/abs(overline(z)) = 1/(a^2 + b^2)
$
Geometrisch wird eine komplexe Zahl um den Faktor $1/(a^2 + b^2)$ gestreckt. Die Fixpunkte sind alle Punkte auf dem Einheitskreis. Denn es gilt für $z in CC, z$ liegt auf dem Einheitskreis:
$
abs(z) = 1 
$
und somit auch 
$
abs(w) = 1/abs(z) = 1
$
D.h. alle Punkte auf Einheitskreis werden auf sich selbst projeziert.
