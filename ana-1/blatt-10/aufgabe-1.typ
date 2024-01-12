#import "../utils.typ": bold, italic, page_header

#set document(title: "Übung 10, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 1", "Konrad Rösler")

= Aufgabe a

$
w := ((1+i sqrt(3))/(1 - i sqrt(3)))^204
$
Definiere
$
z := (1 + i sqrt(3))/(1 - i sqrt(3)) 
$
Dann gilt 
$
z = (1 + i sqrt(3))/(1 - i sqrt(3)) = (1 + i sqrt(3))^2 / 4 = - 1/2 + sqrt(3)/2 i
$
Es gilt dann $abs(z) = sqrt(1/4 + 3/4) = 1$ und somit 
$
-1/2 + sqrt(3)/2 i = e^(i phi_0) = cos(phi_0) + i sin(phi_0)
$
#align(center, [#italic[Hier fehlt der Rechenweg]])
Es ergibt sich 
$
phi_= = 3/2 pi space -> space 270 degree 
$
Schließlich gilt 
$
(-1/2 + sqrt(3)/2 i)^204 = e^(204 i phi_0) = e^(204 i 3/2 pi) = e^(136 i pi) = cos(136 pi) + i sin(136 pi)
$
Damit ergeben sich die gesuchten Größen
$
abs(w) = abs(z)^204 = 1 wide "Re"(w) = cos(136 pi) = 1 wide "Im"(w) = sin(136 pi) = 0 wide phi = 136 pi 
$

#pagebreak()

= Aufgabe b

#align(center, [#italic[Darf man hier Potengesetze anwenden]])

$
z := (1 + i)^(2 n) + (1 - i)^(2 n)
$
Es gilt
$
z = (1 + i)^(2 n) + (1 - i)^(2 n) = ((1 + i)^2)^n + ((1 - i)^2)^n = (2 i)^n + (-2 i)^n
$
== Fall 1: $mod_2 n = 0$

Dann gilt 
$
(2 i)^n + (-2 i)^n = 2 (2 i)^n = 2^(n+1) i^n
$

==== Fall 1.1: $mod_4 n = 0$

Dann gilt 
$
z = 2^(n+1)
$
und somit folgt
$
abs(z) = 2^(n+1) = "Re"(z) wide "Im"(z) = 0 wide phi = 0
$

==== Fall 1.2: $mod_4 n = 2$

Dann gilt 
$
z = -2^(n+1)
$
und somit folgt
$
abs(z) = -2^(n+1) = "Re"(z) wide "Im"(z) = 0 wide phi = 0
$

== Fall 2: $mod_2 n = 1$

$
==> z = 0
$
Dann gilt 
$
abs(z) = 0 wide "Re"(z) = 0 wide "Im"(z) = 0 wide phi = 0
$
