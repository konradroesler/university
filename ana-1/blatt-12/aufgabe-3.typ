#import "../utils.typ": page_header, italic

#set document(title: "Übung 12, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 12, Aufgabe 3", "Konrad Rösler")

= Teilaufgabe a

$
lim_(x -> 3) (x^2 + x -12)/(x^2+ 4x - 21)
$
Sowohl der Nenner als auch der Zähler sind Polynome und somit differenzierbar. Unter Anwendung von der Regel von D'Hospital ergbit sich 
$
lim_(x->3) (2x+1)/(2x+4) = 7/11
$

= Teilaufgabe b

$
lim_(x -> oo) root(x,x) = lim_(x -> oo) x^(1/x)
$

Sei o.B.d.A. $x>0$. Dann ist der Exponent immmer positiv und somit $1$ eine untere Schranke der Folge.

Wir orientieren uns an dem Beweis einer ähnlichen Aussage in Aufgabenblatt 4.

zu zeigen: 
$
root(x,x) <= 1+2/sqrt(x)
$
Dazu sei $n := floor(x)$. Dann gilt
$
x <= n+1 <= (1+2/sqrt(n+1))^n <= (1+2/sqrt(x))^n <= (1+2/sqrt(x))^x
$
Betrachte
$
n+1 <= (1+2/sqrt(n+1))^n
$
Unter Anwendung des Binomialsatzes erhalten wir
$
(1+2/sqrt(n+1))^n <= sum_(k = 0)^n binom(n, k) (2/sqrt(n+1))^k
$
k = 0: $binom(n, 0) (2/sqrt(n+1))^0 = 1$

k = 1: $binom(n, 1) (2/sqrt(n+1))^1 = (2n)/sqrt(n+1)$

k = 2: $binom(n, 2) (2/sqrt(n+1))^2 = binom(n, 2) (4/(n+1)) = 1/2 (n^2-n) dot 4/(n+1) = (2(n^2 -n))/(n+1)$

Für die Summe der ersten Glieder gilt
$
n + 1 <= 1 + (2n)/sqrt(n+1) + 2(n^2-n)/(n+1) \
==> (n+1)^2 <= n + 1 + 2n sqrt(n+1) + 2n^2 - 2n \
==> n^2 + 2n + 1 <= n + 2n sqrt(n+1) + n^2 \
==> 0 <= n^2 + 2n sqrt(n+1) - 3n
$
Dies ist für ein groß genuges $n$ und alle $n' > n$ wahr.

Somit gilt auch 
$
x <= (1 + 2/sqrt(x))^x
$
Damit ist die Folge $1+2/sqrt(x))$ ein Majorant von $root(x,x)$. Weiterhin gilt
$
lim_(x -> oo) 1+2/sqrt(x) = 1
$
Da die untere Schranke der Folge 1 ist und wir einen Majoranten der Folge gefunden haben der gegen 1 konvergiert, folgt
$
lim_(x -> oo) root(x,x) = 1
$

= Teilaufgabe c

$
lim_(x->1) (1/(x+3) - 2/(3x+5)) dot 1/(x-1) &= lim_(x->1) ((3x+5)-2(x+3))/((x+3)(3x+5)) dot 1/(x-1) \
&= lim_(x->1) (x-1)/((x+3)(3x+5)) dot 1/(x-1) \
&= lim_(x->1) 1/((x+3)(3x+5)) \
&= 1/((1+3)(3+5)) = 1/32
$

= Teilaufgabe d

$
lim_(x->0) (e^x-e^(-x)-2x)/(1-cos(x))
$
Sowohl der Nenner als auch der Zähler sind differenzierbar, da sie Linearkombinationen von differenzierbaren Funktionen sind. Unter Anwendung von L'Hospital ergibt sich
$
lim_(x->0) (e^x+e^(-x)-2)/(1 + sin x)
$
Da Nenner und Zähler mit gleicher Begründung wieder differenzierbar sind, können wir L'Hospital erneut anwenden.
$
lim_(x->0) (e^x-e^(-x))/(1+cos(x)) = 2/2 = 1
$

= Teilaufgabe e

$
lim_(x->0) cos(1/x)
$
Es exisitert kein Grenzwert. 

Beweis:

Wähle zwei Teilfolgen: $a_n = 1/(2 n pi)$ und $b_n = 1/((2n+1)pi)$.

Für die Folge $(a_n)$ gilt 
$
lim_(n->oo) cos(1/a_n) = lim_(n->oo) cos(2pi n) = 1
$
und für die Folge $(b_n)$ gilt
$
lim_(n->oo) cos(1/b_n) = lim_(n->oo) cos((2n+1)pi) = -1
$
Diese Teilfolgen konvergieren gegen verschiedene Werte. Da der Grenzwert eindeutig sein muss, existiert kein Grenzwert.
