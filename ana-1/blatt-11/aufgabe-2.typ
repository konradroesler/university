#import "../utils.typ": bold, page_header, italic

#set document(title: "Übung 11, Aufgabe 2", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 11, Aufgabe 2", "Konrad Rösler")

= Teilaufgabe a

$
lim_(z -> 0) (cosh(z) - 1)/(z^k)
$
Die Reihendarstellung von $cosh(z)$ ist 
$
cosh(z) = sum_(n = 0)^oo (z^(2n))/((2n)!) = z^0/0! + z^2/2! + z^4/4! + z^6/6! + ... \
= 1 + z^2/2! + z^4/4! + z^6/6! + ...
$ 
Es folgt 
$
cosh(z) - 1 = z^2/2! + z^4/4! + z^6/6! + ...
$
und damit 
$
(cosh(z)-1)/z^k = z^(2-k)/2! + z^(4-k)/4! + z^(6-k)/6! + ...
$
Betrachte $z^(2-k)/2!$:

Wenn:

$k = 2$, dann gilt $z^0/2! = 1/2$

$k > 2$, dann gilt $z^(2-k)/2!$ divergiert, da $2-k<0$, also $1/z^(k-2)$ mit $k-2>0$ divergiert. Weiterhin divergiert jeder Summand für den $2i-k<0$, $i in NN$ gilt. Alle weiteren Summanden sind Nullfolgen. Deswegen divergiert die gesamte Reihe für $z -> 0$

$k < 2$, dann gilt $z^(2i-k)/2!$, $i in NN, i >= 1$ ist ein Nullfolge, da $2i-k>=2i-1>0$. Da alle weiteren ebenfalls Nullfolgen sind, ist die gesamte Reihe eine Nullfolge für $z -> 0$.

$k > 2$: Sei $z_n = 1/n$. Dann gilt 
$
(cosh(1/n) - 1)/(1/n)^k = n^k sum_(i = 0)^oo ((1/n)^(2i)/(2i)!) = 1 dot n^k + ... >= n^k
$
und $n^k$ divergiert für positive $k$. 

= Teilaufgabe b

$
lim_(z -> 0) z^k dot sin(1/z)
$
Sei $z_n = 1/n$. Dann gilt 
$
lim_(n -> oo) n^(-k) dot sin(1/(1/n)) = lim_(n -> oo) n^(-k) dot sin(n)
$
Betrachte die Folge mit $sin(n) = 1$ und $sin(n) = -1$. Der tatsächliche Wert wird zwischen $1$ und $-1$ alternieren, beide jedoch immer wieder annehmen. 

=== Fall 1: k > 0

Dann gilt 
$
lim_(n -> oo) n^(-k) dot 1 -> 0
$
und 
$
lim_(n -> oo) n^(-k) dot (-1) -> 0
$

=== Fall 2: k = 0

Dann gilt 
$
lim_(n -> oo) n^(-k) dot 1 -> 1
$
und 
$
lim_(n -> oo) n^(-k) dot (-1) -> -1
$
Somit alterniert die Folge zwischen $1$ und $-1$ und divergiert somit.

=== Fall 3: k < 0

Dann gilt 
$
lim_(n -> oo) n^(-k) dot 1 -> +oo
$
und 
$
lim_(n -> oo) n^(-k) dot (-1) -> -oo
$
Die Folge divergiert also nach $plus.minus oo$.

#align(center, italic[hier ist mit Sicherheit noch etwas zu tun])
