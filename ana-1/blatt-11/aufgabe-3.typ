#import "../utils.typ": bold, page_header, arcosh, artanh, arcoth

#set document(title: "Übung 11, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 11, Aufgabe 2", "Konrad Rösler")

= Aufgabe a

zu zeigen:
$
arcosh x = log(x + sqrt(x^2 -1)), space x in RR, x >= 1 
$

Dann muss auch gelten:
$
x = cosh(log(x + sqrt(x^2 - 1)))
$
Beweis:
$
cosh x = (e^x + e^(-x)) / 2
==> 
$

$
&(e^(log(x+sqrt(x^2 - 1))) + e^(- log(x+sqrt(x^2-1))))/2 \
&= (x+sqrt(x^2-1) + 1/(x + sqrt(x^2-1)))/2 \
&= x/2 + sqrt(x^2-1)/2 + 1/(2 (x + sqrt(x^2 -1 ))) \
&= (x(x+sqrt(x^2-1)) + sqrt(x^-1)(x + sqrt(x^2 -1))+1)/(2(x+sqrt(x^2-1))) \
&= (x^2 + x sqrt(x^2-1) + x sqrt(x^2-1) + x^2 -1 + 1)/2 \
&= (2x^2 + 2x sqrt(x^2-1))/(2(x+sqrt(x^2-1))) \
&= (2x(x+sqrt(x^2-1)))/(2(x+sqrt(x^2-1))) \
&= x
&checkmark
$

#pagebreak()

= Aufgabe b

zu zeigen: 
$
artanh x =  1/2 log((1+x)/(1-x)), space x in RR, abs(x) < 1
$

Beweis:
$
x &= tanh(1/2 log((1+x)/(1-x))) \
&= sinh(1/2 log((1+x)/(1-x)))/cosh(1/2 log((1+x)/(1-x))) \
&= (-i sinh(i 1/2 log((1+x)/(1-x))))/cos(i 1/2 log((1+x)/(1-x))) \
&= ((-i e^(-1/2 log((1+x)/(1-x))) + i e^(1/2 log((1+x)/(1-x))))/(2 i)) / ((e^(-1/2 log((1+x)/(1-x)))+e^(1/2 log((1+x)/(1-x))))/2) \
&= (-(1/sqrt((1+x)/(1-x))) + sqrt((1+x)/(1-x)))/(1/sqrt((1+x)/(1-x)) + sqrt((1+x)/(1-x))) \
&= (sqrt((1+x)/(1-x))-1/sqrt((1+x)/(1-x))) / (1/sqrt((1+x)/(1-x)) + sqrt((1+x)/(1-x))) dot (sqrt((1+x)/(1-x))/(sqrt((1+x)/(1-x)))) \
&= ((1+x)/(1-x) -1)/((1+x)/(1-x) +1) \
&= ((1+x)/(1-x) -(1-x)/(1-x))/((1+x)/(1-x) +(1-x)/(1-x)) \
&= (2x/(1-x))/(2/(1-x)) = x
$

#pagebreak()

= Aufgabe c

zu zeigen: 
$
arcoth x = 1/2 log((x+1)/(x-1))
$

Beweis:
$
x &= coth(1/2 log((x+1)/(x-1))) \
&= cosh(1/2 log((x+1)/(x-1)))/sinh(1/2 log((x+1)/(x-1))) \
&= (cos(i 1/2 log((x+1)/(x-1))))/(-i sin(i 1/2 log((x+1)/(x-1)))) \
&= ((e^(-1/2 log((x+1)/(x-1))) + e^(1/2 log((x+1)/(x-1))))/(2)) / ((-i e^(-1/2 log((x+1)/(x-1)))+i e^(1/2 log((x+1)/(x-1))))/(2 i)) \
&= ((1/sqrt((x+1)/(x-1))) + sqrt((x+1)/(x-1)))/(sqrt((x+1)/(x-1)) - 1/(sqrt((x+1)/(x-1)))) \
&= (sqrt((x+1)/(x-1))+1/sqrt((x+1)/(x-1))) / (sqrt((x+1)/(x-1)) + 1/sqrt((x+1)/(x-1))) dot (sqrt((x+1)/(x-1))/(sqrt((x+1)/(x-1)))) \
&= ((x+1)/(x-1) +1)/((x+1)/(x-1) -1) \
&= ((x+1)/(x-1) +(x-1)/(x-1))/((x+1)/(1-x) - (x-1)/(x-1)) \
&= (2x/(x-1))/(2/(x-1)) = x
$


