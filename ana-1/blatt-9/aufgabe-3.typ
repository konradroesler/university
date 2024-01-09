#import "../utils.typ": italic, page_header
#set document(title: "Übung 9, Aufgabe 3", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 9, Aufgabe 3", "Konrad Rösler")

= Teilaufgabe a

Aus der Bedingung, dass $(a_n)$ und $(b_n)$ Cauchy-Folgen sind, folgt, dass wir $epsilon/2>0$ wählen können, sodass gilt:
$
exists N_a in NN: forall m,n >= N_a: abs(a_n - a_m) < epsilon/2 \
exists N_b in NN: forall m,n >= N_b: abs(b_n - b_m) < epsilon/2 
$
Wähle $N = max(N_a, N_b)$. Dann gilt auch: 
$
abs((a_n + b_n) - (a_m + b_m)) &= abs((a_n - a_m) + (b_n - b_m)) \
&<= (a_n - a_m) + (b_n - b_m) \
&< epsilon/2 + epsilon/2 \
&= epsilon
$

= Teilaufgabe c

Jede Cauchy-Folge in $QQ$ ist auch eine Cauchy-Folge $RR$. Diese sind beschränkt in $RR$. Definiere die Schranke der Cauchy-Folge in $RR$ als $K$. Da $QQ$ archimedisch angeordnet ist, können wir ein $q in QQ$ wählen, so dass $q >= K$ gilt. Dann ist die Cauchy-Folge auch in $QQ$ beschränkt.

= Teilaufgabe b

Wie in Teilaufgabe a gilt, dass $(a_n)$ und $(b_n)$ Cauchy-Folgen in $QQ$ sind. 

Beide Folgen sind beschränkt. Definiere $K$ als das Maximum der Schranken von $(a_n)$ und $(b_n)$. Es gilt
$
exists space.thin N_1 in NN space.thin n >= N_1: abs(a_n - a_m) < epsilon/(2K) \
exists space.thin N_2 in NN space.thin n >= N_2: abs(b_n - b_m) < epsilon/(2K)
$
Wähle nun $N := max(N_1, N_2)$. Dann gilt 
$
abs(a_n b_n - a_m b_m) &= abs(a_n b_n - a_n b_m + a_n b_m - a_m b_m) \
&= abs(a_n(b_n - b_m) + (a_n - a_m)b_m) \
&= abs(a_n) abs(b_n - b_m) + abs(a_n - a_m) abs(b_m) \
&< K dot epsilon/(2K) + epsilon/(2K) dot K \
&= epsilon 
$

= Teilaufgabe d

Wegen $a_n != 0$ existiert $(a^(-1)_n)$.
$
abs(1/a_n - 1/a_m) &= abs((a_m - a_n)/(a_n a_m)) \
&< abs((a_m - a_n)/c^2) \
==> abs(a_m - a_n) < epsilon c^2
$
Betrachte $epsilon c^2 "als" epsilon'$. Für $epsilon' > 0$ gilt 
$
abs(a_m - a_n) < epsilon'
$
Dies entspricht der Definition einer Cauchy-Folge. Somit ist $(a^(-1)_n)$ eine Cauchy-Folge.
