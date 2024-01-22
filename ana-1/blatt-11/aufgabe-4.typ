#import "../utils.typ": bold, page_header

#set document(title: "Übung 11, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 11, Aufgabe 4", "Konrad Rösler")

Mit einer Induktion wird die $n$-te Ableitung von $f$ bestimmt.
$
f^((n))(x) = (n^2-n) e^x + 2 n x e^x + x^2 e^x
$

#bold[Induktionsanfang:] $n = 1$

$
f^((1))(x) = 2x e^x + x^2 e^x \
checkmark
$

#bold[Induktionsschritt:] $n -> n+1$

Per Induktionsvorraussetzung gilt: 
$
f^((n))(x) = (n^2-n) e^x + 2 n x e^x + x^2 e^x
$
dann ist 
$
f^((n+1))(x) = ((n+1)^2 -(n+1)) e^x + 2(n+1)x e^x + x^2 e^x
$
Beweis mit Produktregel: 
$
f^((n+1))(x) &= (n^2-n)e^x + 2 n e^x + 2n x e^x + 2x e^x + x^2 e^x \
&= ((n^2 + 2n + 1)-(n+1)) e^x + 2(n+1) x e^x + x^2 e^x \
&= ((n+1)^2 - (n+1))e^x + 2(n+1)x e^x + x^2 e^x
$
Daraus folgt die 2024-te Ableitung:
$
f^((2024))(x) = 4094552 + 4048x e^x + x^2 e^x
$


