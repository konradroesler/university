#import "../utils.typ": bold, italic, page_header, endproof

#set document(title: "Übung 10, Aufgabe 6", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 10, Aufgabe 6", "Konrad Rösler")

Für $z = a + b i in CC$ gilt:
$
"Im"(z) &= 2 sin z cos z \
b &= sin(2z) \
&= sin(2a + 2 b i) \
&= sin(2a) cos(2 b i) + cos(2a) sin(2 b i) \
&= sin(2 a) cosh(2 b) + cos(2a) (-i) sinh(-2 b) \
&= sin(2 a) cosh(2 b) - cos(2a) sinh(-2 b) i \
$
$
==>  cos(2a) sinh(-2 b) = 0 ==> b = 0 or a = pi/4 + pi/2 dot k
$
Sei $a = pi/4 + pi/2 dot k$. Dann gilt 
$
b &= sin(pi/2 + pi dot k) cosh(2 b) \
&= plus.minus cosh(2 b) \
&= plus.minus cos(2 b i) \
&= plus.minus (e^(2b) + e^(-2b))/2 \
$
$
0 = e^(4b) plus.minus 2b e^(2b) + 1
$
== Fall 1: +
$
0 = e^(4b) + 2b e^(2b) + 1
$
$
e^(2b)_(1"/"2) = -1 plus.minus sqrt(1 - 1) = -1
$
$b$ hat hier keine Lösung.
== Fall 2: -

$
0 = e^(4b) - 2b e^(2b) + 1
$
$
e^(2b)_(1"/"2) = 1 plus.minus sqrt(1 - 1) = 1
$
$
==> b = 0 
$
Es folgt
$
b &= sin(2 a) cosh(2 b) \
0 &= plus.minus cosh(2b) \ 
0 &= plus.minus 1 space #[
  #set text(size: 16pt)
  $arrow.zigzag$
]
$
Damit kann $a = pi/4 + pi/2 dot k$ nicht gelten. 

Also sei $b = 0$. Dann gilt 
$
b &= sin(2 a) cosh(2 b) \
0 &= sin(2 a) cosh(0) \
0 &= sin(2 a) \
$
$
==> a = pi/2 dot k
$
#endproof
