#import "../utils.typ": page_header, italic

#set document(title: "Übung 12, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 12, Aufgabe 1", "Konrad Rösler")

= Teilaufgabe a

$
f(x) = ln(root(5, x))
$
Die Ableitungsfunktion ist
$
f'(x) &= 1/root(5, x) dot x^(-4/5)/5 \
&= 1/5 dot 1/(root(5, x) root(5, x^4)) \
&= 1/(5 root(5, x^5)) \
&= 1/(5x)
$

= Teilaufgabe b

$
f(x) = ln(root(3, (x-1)/(x+3)))
$
Die Ableitungsfunktion ist
$
f'(x) &= 1/root(3, (x-1)/(x+3))  dot 1/3 ((x-1)/(x+3))^(-2/3) dot (x+3 - x + 1)/(x +3)^2 \
&= 1/3 dot 1/root(3, (x-1)/(x+3)) dot 1/root(3, ((x-1)/(x+3))^2) dot 2/(x+3)^2 \
&= 1/3 dot 1/root(3, ((x-1)/(x+3))^3) dot 2/(x+3)^2 \
&= 1/3 dot 1/((x-1)/(x+3)) dot 2/(x+3)^2 \
&= 2/3 dot 1/((x-1)(x+3))
$

= Teilaufgabe c 

$
f(x) = sqrt(x sqrt(x sqrt(x))) 
$
Mit den Potenzgesetzen kann die Funktion umgeschrieben werden
$
f(x) = x^(7/8)
$
Die Ableitungsfunktion ist
$
f'(x) = 7/8 dot x^(-1/8)
$

= Teilaufgabe d

$
f(x) = (1 + x^2) ln x 
$
Die Ableitungsfunktion ist
$
f'(x) &= 2 x ln x + (1 + x^2) dot 1/x \
&= 2 x ln x + 1/x + x
$
 
= Teilaufgabe e

$
f(x) = root(5, x^3 - 1)
$
Die Ableitungsfunktion ist
$
f'(x) &= 1/5 dot (x^3 -1)^(-4/5) dot 3x^2 \
&= 3/5 dot x^2 dot 1/root(5, (x^3 -1)^4)
$

= Teilaufgabe f

$
f(x) = - cos(x)/(2 sin^2 (x)) + 1/2 ln(tan(x/2))
$
Die Ableitungsfunktion ist
$
f'(x) &= - (-2sin(x)sin^2 (x) - 4 cos^2 (x) sin(x))/(4 sin^4 (x)) + 1/(2 tan(x/2)) dot 1/(cos^2 (x/2)) dot 1/2 \
&= (2 sin^3 (x) + 4 cos^2 (x) sin(x))/(4 sin^4 (x)) + 1/(4 sin(x/2) cos(x/2)) \
&= (2 sin^3 (x) + 4 cos^2 (x) sin(x))/(4 sin^4 (x)) + 1/(2 sin(x)) \
&= (2 sin^3 (x) + 4 cos^2 (x) sin(x))/(4 sin^4 (x)) + (2 sin^3 (x))/(4 sin^4 (x)) \
&= (4 sin^3 (x) + 4 cos^2 (x) sin(x))/(4 sin^4 (x)) \
&= (sin^3 (x) + cos^2 (x) sin(x))/(sin^4 (x)) \
&= (sin^2 (x) + cos^2 (x))/(sin^3 (x)) \
&= 1/(sin^3 (x)) \
&= csc^3 (x)
$
