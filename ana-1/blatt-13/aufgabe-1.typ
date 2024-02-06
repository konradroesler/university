#import "../utils.typ": page_header, italic

#set document(title: "Übung 13, Aufgabe 1", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 13, Aufgabe 1", "Konrad Rösler")

= Teilaufgabe a
$
integral_0^a d x e^x
$
Sei
$
x_k = k/n dot a wide wide xi_k = f(k/n dot a) = e^(k/n dot a)
$
Die Riemann-Summe ist 
$
lim_(n -> oo) sum_(k = 1)^n (x_k - x_(k -1) ) xi_(k -1) &= lim_(n -> oo) sum_(k = 1)^n a/n e^(a/n dot (k-1)) \
&= lim_(n -> oo) sum_(k = 0)^(n-1) a/n e^(a/n dot k) \
&= lim_(n -> oo) a/n sum_(k = 0)^(n-1) (e^(a/n))^k \
&= lim_(n -> oo) a/n dot (1-(e^(a/n))^n / (1- e^(a/n))) \
&= lim_(n -> oo) a/n dot (1-e^a)/(1-e^(a/n)) \
&= lim_(n -> oo) ((a-a e^a)/n)/(1-e^(a/n)) \ 
&= lim_(n -> oo) ((a-a e^a)/n)/(1-e^(a/n)) \
&=^"L'Hospital" lim_(n -> oo) -((a-a e^a) 1/n^2)/(a/n^2 dot e^(a/n)) \
&= lim_(n -> oo) (a e^a - a)/(a e^(a/n)) \
&= (a e^a - a)/a = e^a -1
$

= Teilaufgabe b

$
integral_0^a d x e^x
$
Sei 
$
x_k = (k a)/n wide wide xi_k = f((k a)/n) = sin((k a)/n)
$
Die Riemann-Summe ist 
$
lim_(n -> oo) sum_(k = 1)^n (x_k - x_(k-1)) xi_k &= lim_(n -> 0) sum_(k = 1)^n a/n dot sin((k a)/n) \
&= lim_(n -> oo) a/n sum_(k = 1)^n (e^((k a i)/n) - e^(-(k a i)/n))/( 2i ) \
&= lim_(n -> oo) a/n (sum_(k = 1)^n (e^((k a i)/n))/(2i) - sum_(k = 1)^n (e^(-(k a i)/n))/( 2i )) \
&= lim_(n -> oo) a/(2 i n) (sum_(k = 1)^n (e^((k a i)/n)) - sum_(k = 1)^n (e^(-(k a i)/n))) \
&= lim_(n -> oo) a/(2 i n) (sum_(k = 1)^n (e^((a i)/n))^k - sum_(k = 1)^n (e^(-(a i)/n))^k) \
&= lim_(n -> oo) a/(2 i n) (sum_(k = 0)^(n-1) (e^((a i)/n))^k - 1 + e^(a i) - sum_(k = 0)^(n-1) (e^(-(a i)/n))^k + 1 - e^(a i)) \
&= lim_(n -> oo) a/(2 i n) ((1-e^(a i))/(1 - e^((a i)/n))- 1 + e^(a i) - ((1-e^(- a i))/(1 - e^(- (a i)/n))) + 1 - e^(a i)) \
$
Einige Summanden dieser Linearkombination sind Nullfolgen.
$
&= lim_(n -> oo) a/(2 i n) ((1-e^(a i))/(1 - e^((a i)/n)) - (1-e^(- a i))/(1 - e^(- (a i)/n))) \
$
Sei $x = 1/n$
$
&= lim_(x -> 0) (a x)/(2 i) ((1-e^(a i))/(1 - e^((a i x))) - (1-e^(- a i))/(1 - e^(- (a i x)))) \
&= lim_(x -> 0) ((a x-a x e^(a i))/(2 i (1 - e^((a i x)))) - (a x -a x e^(- a i))/(2 i (1 - e^(- (a i x))))) \
&="L'Hospital" lim_(x -> 0) ((a -a  e^(a i))/(2 i (- e^((a i x)) dot a i)) - (a -a e^(- a i))/(2 i ( - e^(- (a i x)) dot (- a i)))) \
&= lim_(x -> 0) (a/(2 i^2 a))((1 - e^(a i))/(- e^(a i x)) - (1 - e^(- a i))/(e^(- (a i x)))) \
&= lim_(x -> 0) 1/2 ((1 - e^(a i))/(e^(a i x)) + (1 - e^(- a i))/(e^(- (a i x)))) \
&= 1/2 (1 - e^(a i) + 1 - e^(- a i)) \
&= 1 - cos(a)
$

= Teilaufgabe c

$
integral_1^a d x ln x
$
Sei
$
x_k = root(n, a)^k wide wide xi_k = x_k
$
Die Riemann-Summe ist 
$
lim_(n -> oo) sum_(k = 1)^n (x_k - x_(k -1)) xi_k &= lim_(n -> oo) sum_(k = 1)^n (a^(k/n) - a^((k-1)/n)) ln (a^(k/n)) \
&= lim_(n -> oo) (ln a)/n sum_(k = 1)^n (a^(k/n) - a^((k-1)/n)) dot k \
$
Betrachte die ersten Glieder der Summe 
$
sum_(k =1 )^n (a^(k/n) - a^((k-1)/n)) dot k = \ 
1 dot a^(1/n) - 1 dot a^(0/n) + 2 dot a^(2/n) - 2 dot a^(1/n) + 3 dot a^(3/n) - 3 dot a^(2/n) + 4 dot a^(4/n) - 4 dot a^(3/n) + ... \
= -a^(0/n)-a^(1/n)-a^(2/n)-a^(3/n)-a^(4/n)-...
$
Daraus folgt eine alternative Summenschreibweise.
$
= lim_(n -> oo) (ln a)/n sum_(k = 1)^n -(a^((k-1)/n)) + a n &= (ln a)/n (sum_(k = 1)^n - (a^(1/n))^(k-1) + a n) \
&=^"Indexverschiebung" lim_(n -> oo) (ln a)/n (sum_(k = 0)^(n-1) - (a^(1/n))^k + a n) \
&= lim_(n -> oo) -(ln a)/n (sum_(k = 0)^(n-1) (a^(1/n))^k - a n) \
&= lim_(n -> oo) -(ln a)/n ((1-a)/(1-a^(1/n)) - a n) \
&= lim_(n -> oo) ln (a) a + ln a (1- a)((-1/n)/(1-a^(1/n))) \
$
L'Hospital
$
ln (a) a + ln (a) (1 - a) (1/(ln (a))) \
= ln (a) a + 1 - a
$
