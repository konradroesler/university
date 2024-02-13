#import "../utils.typ": page_header

#set document(title: "Übung 14, Aufgabenteile d-f", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 14, Aufgabenteile d-f", "Konrad Rösler")

= Teilaufgabe d

$
integral (d x)/((1-x^2) sqrt(1-x^2))
$

Sei $x = sin phi$ und es gelte
$
(d x)/(d phi) = x' = cos phi ==> d x = cos phi d phi
$
Damit gilt
$
==> &integral d phi cos phi (1/(1- sin^2 phi)) 1/(sqrt(1-sin^2 phi)) #linebreak()
&= integral d phi cos phi (1/(cos^2 phi)) 1/sqrt(cos^2 phi) #linebreak()
&= integral d phi 1/(cos^2 phi) #linebreak()
&= tan phi + C #linebreak()
&= tan(arcsin x) + C
$

= Teilaufgabe e

$
integral d x (arctan x)/(1 + x^2)
$
Sei $x = tan phi$ und es gelte
$
(d x)/(d phi) = x' = 1/(cos^2 phi) ==> d x = 1/(cos^2 phi) d phi
$ 
Damit gilt
$
= integral d phi 1/(cos^2 phi) phi/(1+tan^2 phi )
$
Es gilt
$
1/(cos^2 phi) = tan' x = 1 + tan^2 phi
$
Also
$
&= integral d phi tan' x phi/(tan' x) #linebreak()
&= integral d phi space phi #linebreak()
&= 1/2 phi^2 #linebreak()
&= 1/2 arctan^2 x + C
$

= Teilaufgabe f

$
integral d x (x^3)/(x^8+1)
$
Sei $phi = x^4$ und es gelte
$
(d phi)/(d x) = phi' = 4 x^3 ==> d x = (d phi)/(phi')
$
Dann gilt
$
&= integral (d phi)/(phi') (x^3)/(x^8+1) #linebreak()
&= integral (d phi)/(4x^3) (x^3)/(x^8+1) #linebreak()
&= 1/4 integral d phi 1/(phi^2 + 1) #linebreak()
&= 1/4 arctan phi + C #linebreak()
&= 1/4 arctan x^4 + C
$

