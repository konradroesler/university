#import "../utils.typ": page_header

#set document(title: "Übung 14, Teilaufgaben g-h", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 14, Aufgabenteile g-h", "Konrad Rösler")

= Teilaufgabe g

$
integral d x 2/(cos x sin^2 x) = integral d x  2/(cos x) cot' x
$
partielle Integration 
$
&integral d x  2/(cos x) cot' x #linebreak()
&= 2/(cos x) cot x - integral d x cot x (-2 (cos x)^(-2)) dot (- sin x)) #linebreak()
&= 2/(cos x) cot x - integral d x cot x (2 sin x)/(cos x) #linebreak()
&= 2/(cos x) cot x - 2 integral d x 1/(cos x) #linebreak()
&= 2/(cos x) cot x - 2 integral d x 1/sqrt(1 - sin^2 x)
$
Sei $x = arcsin phi$, also $phi = sin x$ und es gelte
$
(d x)/(d phi) = x' = 1/sqrt(1-phi^2)
$
Dann gilt
$
&= 2/(cos x) cot x - 2 integral d phi 1/sqrt(1 - phi^2) 1/sqrt(1 - phi^2) #linebreak()
&= 2/(cos x) cot x - 2 integral d phi 1/(1 - phi^2) #linebreak()
&= 2/(cos x) cot x - 2 integral d phi 1/((1+phi)(1-phi))
$
Partialbruchzerlegung
$
&= 2/(cos x) cot x - 2 integral d phi A/(1+phi) + B/(1-phi) #linebreak()
&= 2/(cos x) cot x - 2 integral d phi (A(1-phi) + B(1+phi))/((1+phi)(1-phi)) #linebreak()
&= 2/(cos x) cot x - 2 integral d phi (A - A phi + B + B phi)/((1+phi)(1-phi))
$
Es soll gelten 
$
A + B = 1 and A - B = 0 ==> A = B ==> A = 1/2 and B = 1/2
$
Damit folgt
$
&= 2/(cos x) cot x -  integral d phi 1/(1+phi) + 1/(1-phi) #linebreak()
&= 2/(cos x) cot x -  integral d phi 1/(1+phi) - integral d phi 1/(1-phi) #linebreak()
&= 2/(cos x) cot x - ln(phi+1) + ln(-phi + 1) #linebreak()
&= 2/(cos x) cot x + ln((-phi+1)/(phi+1))
$

= Teilaufgabe h

$
integral (d x)/sqrt(9 + x^2)
$
Sei $x = 3 sinh phi$, $phi = "arsinh" x/3$ und es gelte
$
(d phi)/(d x) = phi' = 1/sqrt(1 + (x/3)^2) dot 1/3 #linebreak()
= 1/sqrt(1 + sinh^2 phi) dot 1/3
$
Dann gilt
$
&integral d phi 3 dot sqrt(1+ sinh^2 phi) dot 1/sqrt(9+9 sinh^2 phi) #linebreak()
&= integral d phi (3 sqrt(1+sinh^2 phi)/(3 sqrt(1 + sinh^2 phi))) #linebreak()
&= integral d phi space phi #linebreak()
&= phi + C #linebreak()
&= "arsinh" x/3 + C
$

