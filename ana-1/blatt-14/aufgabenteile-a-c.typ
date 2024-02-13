#import "../utils.typ": page_header

#set document(title: "Übung 14, Aufgabenteile a-c", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 14, Aufgabenteile a-c", "Konrad Rösler")

= Teilaufgabe a

$
integral d x sqrt(x sqrt(x sqrt(x))) = integral d x x^(7/8)
$
Mit dem allgemeinen Gesetz für Potenzfunktionen folgt
$
integral d x x^(7/8) = 8/15 x^(15/8) + C
$

= Teilaufgabe b

$
integral d x ((cosh x + sinh x)/(cosh x - sinh x)) &= integral d x ((cosh x + sinh x)^2/((cosh x - sinh x)(cosh x + sinh x))) #linebreak()
&= integral d x (cosh x + sinh x)^2 #linebreak()
&= integral d x e^(2 x) #linebreak()
&= 1/2 e^(2 x) + C 
$

= Teilaufgabe c

$
integral d phi (log x)/x
$
Sei $x = e^phi$ und es gelte
$
(d x)/(d phi) = x' = e^phi ==> d x = e^phi d phi
$
Dann gilt
$
&integral d phi e^phi (log e^phi)/(e^phi) #linebreak()
&= integral d phi space phi #linebreak()
&= 1/2 phi^2 #linebreak()
&= 1/2 (log x)^2
$
