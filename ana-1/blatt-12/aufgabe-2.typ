#import "../utils.typ": page_header, circ

#set document(title: "Übung 12, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 12, Aufgabe 2", "Konrad Rösler")

$
f(x) &= ln(abs(x-(a+i b))) + i arctan((x-a)/b) \
&= ln(sqrt(x-a+i b)(x-a-i b)) + i arctan((x-a)/b) \
&= ln(sqrt((x-a)^2 + b^2)) + i arctan((x-a)/b)
$
== Zwischenbeweis:

Es gilt 
$
f'(x) = ("Re" circ f)'(x) + i ("Im" circ f)'(x)
$

==== Beweis

$
f'(x) &= lim_(x -> x_0) (f(x)-f(x_0))/(x - x_0) \
&= lim_(x -> x_0) ("Re"(f(x)) - "Re"(f(x_0)) + "Im"(f(x)) - "Im"(f(x_0)))/(x - x_0) \
&= lim_(x -> x_0) (("Re" circ f)(x) - ("Re" circ f)(x_0))/(x-x_0) + lim_(x -> x_0) (("Im" circ f)(x) - ("Im" circ f)(x_0))/(x-x_0) \
&= ("Re" circ f)'(x) + ("Im" circ f)'(x) \
$
$
checkmark
$

==== Ableitung des Realteils

$
("Re" circ f)'(x) &= 1/(sqrt((x-a)^2 + b^2)) dot 1/2 dot 1/sqrt((x-a)^2 + b^2) dot 2(x-a) \
&= (x-a)/(x-a^2 + b^2)
$

=== Ableitung des Imaginärteils

$
("Im" circ f)'(x) &= 1/(1+((x-a)/b)^2) dot 1/b \
&= 1/(b+(x-a)^2/b)
$

Damit ergibt sich für die Ableitung von $f$
$
f'(x) &= (x-a)/((x-a)^2+b^2) + i/(b + ((x-a)^2/b)) \
&= (x-a)/((x-a)^2 + b^2) + (b i )/((x-a)^2 + b^2) \
&= (x-a+b i)/((x-a^2 + b^2)) \
&= (x-a+b i)/((x-a + b i)(x-a - b i)) \
&= 1/(x-a - b i) \
&= 1/(x-(a+ b i))
$
