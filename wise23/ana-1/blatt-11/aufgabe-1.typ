#import "../utils.typ": bold, page_header

#set document(title: "Übung 11, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 11, Aufgabe 1", "Konrad Rösler")

= Aufgabe a

zu zeigen: 
$
cot(z + w) = (cot z cot w -1) / (cot z + cot w)
$
Beweis:

$
cot(z + w) &= cos(z+w)/sin(z+w) \
&= (cos(z)cos(w) - sin(z)sin(w))/(cos(z)sin(w) + cos(w)sin(z)) \
&= (cos(z)cos(w) - sin(z)sin(w))/(cos(z)sin(w) + cos(w)sin(z)) dot ((1/(sin(z)sin(w)))/(1/(sin(z)sin(w)))) \
&= ((cos(z)cos(w))/(sin(z)sin(w)) - (sin(z)sin(w))/(sin(z)sin(w))) / ((cos(z)cos(w))/(sin(z)(sin(w))) + (cos(w)sin(z))/(sin(z)sin(w))) \
&= (cot z cot w - 1)/(cot z + cot w)
$

#pagebreak()

= Aufgabe b

Für $cot(z-w)$ gilt:
$
cot(z - w) &= cos(z-w)/sin(z-w) \
&= (cos(z)cos(w) + sin(z)sin(w))/(cos(z)sin(w) - cos(w)sin(z)) \
&= (cos(z)cos(w) + sin(z)sin(w))/(cos(z)sin(w) - cos(w)sin(z)) dot ((1/(sin(z)sin(w)))/(1/(sin(z)sin(w)))) \
&= ((cos(z)cos(w))/(sin(z)sin(w)) + (sin(z)sin(w))/(sin(z)sin(w))) / ((cos(z)cos(w))/(sin(z)(sin(w))) - (cos(w)sin(z))/(sin(z)sin(w))) \
&= (cot z cot w + 1)/(cot z - cot w)
$

= Aufgabe c

Für $tan(z plus.minus w)$ gilt:

$
tan(z plus.minus w) &= sin(z plus.minus w)/cos(z plus.minus w) \
&= (sin(z)cos(w) plus.minus cos(z)sin(w))/(cos(z)cos(w) minus.plus sin(w)sin(z)) \
&= (sin(z)cos(w) plus.minus cos(z)sin(w))/(cos(z)cos(w) minus.plus sin(w)sin(z)) dot ((1/(cos(z)cos(w)))/(1/(cos(z)cos(w)))) \
&= ((sin(z)cos(w))/(cos(z)cos(w)) plus.minus (sin(w)cos(z))/(cos(z)cos(w))) / ((cos(z)cos(w))/(cos(z)(cos(w))) minus.plus (sin(w)sin(z))/(cos(z)cos(w))) \
&= (tan z plus.minus tan w) / (1 minus.plus tan z tan w)
$

= Aufgabe d

Wir nutzen ein Additionstheorem:

$
sin(2z) = 2 cos(z) sin(z)
==> cos(z) = sin(2z)/(2sin(z))
$
Es gilt dann für $tan z$:
$
tan(z) = sin(z) / cos(z) = (2 sin^2 (z))/(sin(2z))
$

