#import "../utils.typ": page_header

#set document(title: "Übung 13, Aufgabe 4", author: "Konrad Rösler", date: datetime.today())

#set text(size: 12pt, font: "CMU Serif")

#page_header("Übung 13, Aufgabe 4", "Konrad Rösler")

Wir definieren zwei Mengen.
$
B_1 := {f_(x_0) in cal(T)_(a b) | x_0 in [a, b] and f_(x_0) (x) := cases(1"," x = x_0, 0"," "sonst") } \
B_2 := {f_(x_1 x_2) in cal(T)_(a b) | x_1, x_2 in [a, b], x_1 != x_2 and f_(x_1 x_2) (x) := cases(1"," x_1 < x < x_2, 0"," "sonst")}
$
Dann ist die Basis aller Treppenfunktionen die Vereinigung dieser beiden Mengen
$
B_(cal(T)_(a b)) := B_1 union B_2
$
Beweis:

Sei $phi in cal(T)_(a b)$ eine Treppenfunktion auf dem Intervall $[a, b]$. Dann hat diese Treppenfunktion eine Zerlegung $a = x_0 < x_1 < ... < x_n = b$ mit $phi(x_k) = d_k, d_k in RR$ als Stützstellen, sodass $forall x in ]x_(k-1) , x_k [: phi(x) = c_k$ gilt. Wir können $phi$ als endliche Linearkombination von Basisvektoren aus $B$ erzeugen. Es gilt 
$ 
phi(x) = d_0 f_(x_0) (x) + d_1 f_(x_1) (x) + ... + d_n f_(x_n) (x) + c_1 f_(x_0 x_1) (x) + c_2 f_(x_1 x_2) + ... + c_n f_(x_(n-1) x_n) (x) 
$
Diese Darstellung ist endlich, da die Menge aller $d_k$ und $c_k$ endlich ist.

Die lineare Unabhängikeit folgt aus der linearen Unabhängikeit beider Teilmengen $B_1$ und $B_2$. 
