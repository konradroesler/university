#import "../utils.typ": *

#set text(size: 12pt, font: "CMU Serif")

== Rechenregeln mit Matrizen

$
(A B)^top = B^top A^top "für" A in K^(m times n), B in K^(n times l)
$
Sei 
$
A = (a_(i j))_(i = 1, ..., m space j = 1, ..., n) --> A^top = (a_(i j))_(j = 1, ..., n space i = 1, ..., m) \
B = (b_(j k))_(j = 1, ..., n space k= 1, ..., l) --> B^top = (b_(j k))_(k = 1, ..., l space j = 1, ..., n)
$

Es gilt
$
-> A B = (c_(i k))_(i = 1, ..., m space k = 1, ..., l) "mit" c_(i k) = sum_(j = 1)^n a_(i j) b_(j k) \
-> (A B)^top = (c_(i k))_(k = 1, ..., l space i = 1, ..., m) \
-> B^top A^top = (d_(k i))_(k = 1, ..., l space i = 1, ... m) "mit" d_(k i) = sum_(j = 1)^n b_(j k) a_(i j) \
==> (A B)^top = B^top A^top
$

#bolditalic[ACHTUNG!!!] Die Einträge $c_(i k)$ können in $A B$ oder $(A B)^top$ sein. Es ist aus den Indezes nicht erkennbar welche Matrix gemeint ist.

== zu linearen Abbildungen

Sei $V, W$ mit $dim V, dim W < infinity$, ($n := dim V, m := dim W$). Dann gibt es fogende natürliche Bijektion zwischen $L(V, W) "und" K^(m times n)$, und zwar 
$
K^(m times n) -> L(K^n, K^m), 

A = (a_(i j))_(i = 1, ..., m space j = 1, ..., n) arrow.bar (v = vec(v_1, dots.v, v_n) arrow.bar A v) \
A := mat(a_(1 1) v_1 + a_(1 2) v_2 + ... + a_(1 n) v_n; dots.v; a_(m 1) v_1 + a_(m 2) v_2 + ...+ a_(m n) v_n)
$
Dann gilt 
$
A = (a_(i j))_(i = 1, ..., m space j = 1, ..., n), space v = (v_(i j))_(j = 1, ..., n space k = 1, .., 1) \
-> A v = (c_(i k))_(i = 1, ..., m space k = 1, ..., l) "mit" c_(i k) = sum_(j = 1)^n a_(i j) v_j
$
Ende Definition der Bijektion
$
K^n := "Abb"({1, ..., n}, K), "alternative Schreibweise:" [n] \
K^(n times 1) := "Abb"([n] times {1}, K)
$
Die natürliche Bijektion nimmt $v in K^n$ und vernküpft die $"Abb"$ mit $[n] times {1} -> [n], (i, 1) arrow.bar i$.

Beispiel: 
$
vec(6, -3) in RR^2 "ist die Abb"{1, 2} arrow RR, space 1 arrow.bar 6, space 2 arrow.bar -3 \
vec(6, -3) in RR^(2 times 1) "ist die Abb"{(1, 1), (2, 1)} arrow RR, space (1, 1) arrow.bar 6, space (2, 1) arrow.bar -3
$

umgekehrt: Sei $f in L(K^n, K^m)$ gegeben. 

Ziel: Matrix $A^(m times n)$ definieren.

#align(center, "Das kommt noch in der Vorlesung.")

Lösung: Die $j$-te Stelle der Matrix (für $j in {1, ..., n}$) sei $f(e_j)$. $checkmark$

== Polynome

Sei $R$ ein Ring mit $1$. Wir definieren jetzt den Polynomring über $R$, d.h. $R[t]$. Die Grundmenge ist (Wikipedia Notation) 
$
R^((NN)) := { p in underbrace(R^NN, := space.thin "Abb"(NN, R)) | p_i = 0 "für fast alle" i in NN }
$
$R^NN$ sind grundsätzlich die Folgen im Ring.

Wir schreiben ein Polynom $p$ auch als $(p_i)_(i in NN_0)$.

#bolditalic[Addition:] 
$
(p_i)_(i in NN_0) + (q_i)_(i in NN_0) := (p_i + q_i)_(i in NN_0)
$
#bolditalic[Multiplikation:] 
$
(p_i)_(i in NN_0) dot (q_j)_(j in NN_0) := (r_k)_(k in NN_0) "mit" r_k := sum_(i + j = k) p_i q_j
$
Es gibt eine Einbettung (injektiver Ringhomomorphismus) 
$
R -> R[t], space arrow.bar (a, 0, 0, ...) 
$
Sauber als Folge:
$
(p_i)_(i in NN_0) "mit" p_i = cases(a"," i = 0, 0"," i != 0) \
= a dot delta_(i 0)
$
Mit #bolditalic["Kronecker-Delta"]:
$
delta_(i j) = cases(1"," i = j, 0"," i != j)
$
Für $t$.
$
t := (0, 1, 0, 0, ...) "also" p "mit" p_i = delta_(i 1) = (delta_(i 1))_(i in NN_0)
$
#bold[Resultat:] Man kann zeigen: Falls $p in R[t]$ und $n in NN_0$ sodass $p_i = 0$ für $i > n$, dann ist
$
p = sum_(i = 0)^n a_i t^i
$

#bolditalic[Bemerkung:] Für eine Menge $X$ und einen Ring $R$ ist $"Abb"(X, R)$ mit punktweiser Verknüpfung ein Ring, d.h. für $f, g in "Abb"(X, R)$ und $x in X$ gilt 
$
(f + g)(x) := f(x) + g(x) \ 
(f dot g)(x) := f(x) g(x)
$
Also ist auch $R^R = "Abb"(R, R)$ ein Ring.

#bold[Fakt:] Die Abbildung 
$
phi: R[t] -> R^R, space p arrow.bar underbrace((x arrow.bar p(x) := sum_(i = 0)^n a_i x^i), =: space.thin p)
$
ist ein Ringhomomorphismus.
$p:$ die zum Polynom gehörende Polynomfunktion

#bold[Fakt:] Das Bild eines Homomorphismus ist ein Unterring des Wertebereichs. In dem Beispiel nennt man $im(phi)$ den #bold[Ring der Polynomfunktionen]. Also ist $phi: R[t] -> im(phi)$ ein surjektiver Ringhomomorphismus. Es fehlt also nur noch Injektivität, damit man einen Isomorphismus hat und die Ringe somit gerechtfertigterweise als "gleich" bezeichnen kann.

Das stimmt für die reellen Zahlen.
