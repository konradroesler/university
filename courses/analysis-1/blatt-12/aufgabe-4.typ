#import "../utils.typ": page_header

#set document(title: "Übung 12, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 12, Aufgabe 4", "Konrad Rösler")

= Teilaufgabe a

$sin x$ ist differenzierbar auf jedem Intervall $[x, y]$ mit $x, y in RR$. Der Mittelwertsatz der Differentialrechnung kann angewendet werden. Sei $x_0 in ]x, y[$, dann gilt 
$
abs(sin x - sin y) <= abs(x - y) \
==> abs(sin x - sin y)/abs(x - y) <= 1 \
==> abs((sin x - sin y)/(x - y)) <= 1 \
$
Es folgt
$
abs(sin'(x_0)) = abs(cos(x_0)) <= 1
$
Dies ist wahr.

= Teilaufgabe b

$arctan x$ ist differenzierbar auf jedem Intervall $[x, y]$ mit $x, y in RR$. Der Mittelwertsatz der Differentialrechnung kann angewendet werden. Sei $x_0 in ]x, y[$, dann gilt
$
abs(arctan x - arctan y) <= abs(x - y) \
==> abs(arctan x - arctan y)/abs(x-y) <= 1 \
==> abs((arctan x - arctan y)/(x-y)) <= 1
$
Mit dem Mittelwertsatz der Differentialrechnung folgt
$
abs(arctan'(x_0)) = abs(1/(1+x_0^2)) <= 1 \
==> 1/(1+x_0^2) <= 1 \
==> 1 <= 1 + x_0^2 \
==> 0 <= x_0^2
$
Dies ist wahr.

= Teilaufgabe c

Der natürliche Logarithmus ist im Intervall $[0, a]$ für $a in RR$ differenzierbar. Der Mittelwertsatz der Differentialrechnung kann angewendet werden. Sei $x_0 in ]b, a[$, dann gilt

$
(a-b)/a <= ln(a/b) <= (a-b)/b \
==> (a-b)/a <= ln a - ln b <= (a-b)/b \
==> 1/a <= (ln a - ln b)/(a-b) <= 1/b \
$
Aus dem Mittelwertsatz folgen beide Aussagen
$
ln' a <= ln' x_0 
$
denn 
$
1/a <= 1/x_0
$
und 
$
ln' x_0 <= ln' b
$
denn
$
1/x_0 <= 1/b_0
$
