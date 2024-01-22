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
lim_(z -> 0) z^k sin(1/z)
$

Damit die Folge konvergiert, muss auch jede Teilfolge konvergieren. Sei $z_n = i/n$, dann suchen wir den Grenzwert für 
$
lim_(n -> oo) (i/n)^k sin(n/i)
$
Es gilt weiterhin
$
lim_(n -> oo) (i/n)^k sin(n/i) &= lim_(n -> oo) (i/n)^k sin(-i n) \
&= lim_(n -> oo) (-i)(i/n)^k sinh(n) \
&= lim_(n -> oo) (-i)^(k+1) dot (1/n)^k dot sinh(n) \
$
Da $sinh(n)$ eine Exponentialfunktion ist und gegen $+oo$ divergiert und schneller wächst gilt
$
lim_(n -> oo) (-i)^(k+1) dot (1/n)^k dot sinh(n) = oo
$
Die Exponentialfunktion wächst schneller als jede Potenz $1/n^k$ gegen $0$ konvergiert. Somit existiert kein Grenzwert.
