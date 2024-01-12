#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 3", "Konrad Rösler")

= Aufgabe a

$
z^5 = 4 - 4 i
$
Es gilt 
$
z^5 = (r e^(i phi))^5 = r^5 (e^(i phi))^5
$
Für $z^5$ gilt
$
abs(z^5) = sqrt(16+16) = sqrt(32)
$
Es folgt 
$
abs(z^5) &= abs(z)^5 \ 
sqrt(32) &= abs(z)^5 \
==> abs(z) = sqrt(32)^(1/5) = sqrt(32^(1/5)) = sqrt(2)
$
Für das Argument gilt aufgrund von $abs("Re"(z)) = abs("Im"(z))$, dass $phi = 1/4 pi k$ gelten muss. Insbesondere gilt:

#align(center, italic[Hier fehlt eine genaue Begründung])

$
5 dot phi_k = 7/4 pi + 2 pi k
$
Daraus folgt 
$
phi_k = 7/20 pi + 2/5 pi k
$
Es ergeben sich die $5$ Lösungen der Gleichung:
$
phi_0 &= 7/20 pi "mit" z_0 = sqrt(2) e^(i 7/20 pi) \
phi_1 &= 3/4 pi "mit" z_1 = sqrt(2) e^(i 3/4 pi) \
phi_2 &= 23/20 pi "mit" z_2 = sqrt(2) e^(i 23/20 pi) \
phi_3 &= 31/20 pi "mit" z_3 = sqrt(2) e^(i 31/20 pi) \
phi_4 &= 39/20 pi "mit" z_4 = sqrt(2) e^(i 39/20 pi)
$ 

= Aufgabe b

$
cos z = (e^(i z) + e^(- i z))/2 = 2024
$
Betrachte
$
(e^(i z) + e^(- i z))/2 = 2024 \
&<==> e^(i z) + e^(- i z) = 4048 \
&<==> e^(i z) + 1/(e^(i z)) = 4048 \
&<==> e^(2 i z) - 4048 e^(i z) + 1 = 0
$
Unter Verwendung der p-q-Formel ergibt sich
$
e^(i z)_(1"/"2) = 2024 plus.minus sqrt(2024^2 - 1) \
==> space x_1 = 4047.999753 wide x_2 = 0.000247
$
Es ergibt sich
$
z_1 = ln(x_1) = 8.30598 space ==> space b = 8.30598, a = 0 \
z_2 = ln(x_2) = -8.30598 space ==> space b = -8.30598, a = 0
$
