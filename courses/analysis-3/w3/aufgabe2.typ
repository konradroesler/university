#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [3],
  problem-number: [2],
  doc
)

= Teilaufgabe a)
$
Omega "nicht endlich", cal(A) = { A in cal(P)(Omega) | A "endlich oder" Omega without A "endlich" } \
mu(A) = cases(0 quad A "endlich", oo quad "sonst.")
$
#bold[1)] $mu(emptyset) = 0$, da $emptyset$ endlich ist

#bold[2)] Seien $A, B in cal(A)$ disjunkt

#bold[Fall 1:] $A$ und $B$ sind endlich: $mu(A union B) = 0 = 0 + 0 = mu(A) + mu(B)$

#bold[Fall 2:] $A$ und $Omega without B$ sind endlich: Da $Omega$ nicht endlich ist, ist auch $B$ dann nicht endlich und somit ist auch $A union B$ nicht endlich, also $mu(A union B) = oo = 0 + oo = mu(A) + mu(B)$

#bold[Fall 3:] $Omega without A$ und $B$ sind endlich:  Analog zu Fall 2.

#bold[Fall 4:] $Omega without A$ und $Omega without B$ sind endlich: $A$ und $B$ sind nicht endlich. $A union B$ ist nicht endlich, also $mu(A union B) = oo = oo + oo = mu(A) + mu(B)$

#bold[3)]

Sei $Omega = NN$ und $A_k = {k}$. Dann gilt
$
mu(union.big_(k in NN^*) A_k) = mu(NN^*) = oo
$
aber
$
sum_(k in NN^*) mu(A_k) = sum_(k in NN^*) 0 = 0
$
Insbesondere gilt $union.big_(k in NN^*) A_k = NN^* in cal(A)$, da $NN without NN^* = {0}$ endlich ist.

Damit ist $mu$ ein Inhalt, aber kein Prämaß und auch kein Maß.

= Teilaufgabe b)
$
Omega "überabzählbar", cal(A) = { A in cal(P)(Omega) | A "höchstens abzählbar oder" Omega without A "höchtens abzählbar" } \
mu(A) = cases(0 quad A "höchstens abzählbar", oo quad "sonst.")
$

Wir kürzen höchstens abzählbar fortlaufend mit ha ab.

#bold[1)] $mu(emptyset) = 0$, da $emptyset$ ha ist

#bold[2)] Seien $A, B in cal(A)$ disjunkt

#bold[Fall 1:] $A$ und $B$ sind ha: $mu(A union B) = 0 = 0 + 0 = mu(A) + mu(B)$

#bold[Fall 2:] $A$ und $Omega without B$ sind ha: Da $Omega$ überabzählbar ist, ist auch $B$ dann überabzählbar und somit ist auch $A union B$ überabzählbar, also $mu(A union B) = oo = 0 + oo = mu(A) + mu(B)$

#bold[Fall 3:] $Omega without A$ und $B$ sind ha:  Analog zu Fall 2.

#bold[Fall 4:] $Omega without A$ und $Omega without B$ sind ha: $A$ und $B$ sind überabzählbar. $A union B$ ist überabzählbar, also $mu(A union B) = oo = oo + oo = mu(A) + mu(B)$

#bold[3)]

Seien $A_k in cal(A)$ für $k in NN^*$.

#bold[Fall 1:] $A_k$ ist ha für alle $k in NN^*$. Dann ist auch $union.big_(k in NN^*) A_k$ auch abzählbar. Also gilt
$
mu(union.big_(k in NN^*) A_k) = 0 = sum_(k in NN^*) 0 = sum_(k in NN^*) mu(A_k)
$

#bold[Fall 2:] Es gibt ein $n in NN^*$, so dass $A_n$ überabzählbar ist. Dann gilt 
$
mu(union.big_(k in NN^*) A_k) = mu(union.big_(k in NN^* without {n}) A_k) + mu(A_n) = mu(union.big_(k in NN^* without {n}) A_k) + oo = oo
$
und 
$
sum_(k in NN^*) mu(A_k) = sum_(k in NN^* without {n}) mu(A_k) + mu(A_n) = sum_(k in NN^* without {n}) mu(A_k) + oo = oo
$
Damit ist $mu$ ein Prämaß. Da $cal(A)$ aber im Allgemeinen keine $sigma$-Algebra ist, ist $mu$ im Allgemeinen kein Maß.

= Teilaufgabe c)
$
Omega = [0, oo[, cal(A) = cal(P)(Omega) \
mu(A) = inf{n in NN | a <= n "für alle" a in A}
$

#bold[1)] $mu(emptyset) = 0$ per Def.

#bold[2)] Sei $A = [0, 1[$ und $B = [1, 2[$. $A$ und $B$ sind disjunkt und es gilt 
$
mu(A union B) = mu(\[0, 2\[) = 2
$
aber 
$
mu(A) + mu(B) = 1 + 2 = 3
$
Damit ist $mu$ kein Inhalt und folglich auch kein Prämaß oder Maß.

= Teilaufgabe d)
$
Omega "beliebig", cal(A) subset cal(P)(Omega) "eine" sigma"-Algebra"  \
mu(A) = cases(abs(A) quad A "endlich oder leer", oo quad "sonst.")
$

#bold[1)] $mu(emptyset) = abs(emptyset) = 0$

#bold[2)] Seien $A, B in cal(A)$ disjunkt.

#bold[Fall 1:] $A$ und $B$ sind endlich oder leer: $mu(A union B) = abs(A union B) = abs(A) + abs(B) = mu(A) + mu(B)$

#bold[Fall 2:] $A$ oder $B$ ist nicht endlich: $mu(A) + mu(B) = abs(A) + abs(B) = oo + abs(B) or abs(A) + oo or oo + oo = oo$ und $mu(A union B) = oo$.

#bold[3)] 

Sei $A_k in cal(A)$ für alle $k in NN^*$.

#bold[Fall 1:] $union.big_(k in NN^*) A_k$ ist endlich. Dann gibt es endlich viele $A_k$, so dass $A_k$ nicht leer ist. Wähle $n := max{k in NN^* | A_k != emptyset}$. Dann gilt 
$
mu(union.big_(k in NN^*) A_k) = mu(union.big_(k = 1)^n A_k) = abs(union.big_(k = 1)^n A_k) = triangle
$
und 
$
sum_(k in NN^*) mu(A_k) = sum_(k = 1)^n mu(A_k) = square
$
Die Gleichheit 
$
triangle = square
$
zeigt man durch iterative Anwendung von #bold[2)].

#bold[Fall 2:] $union.big_(k in NN^*) A_k$ ist nicht endlich. Dann gibt es für jedes $n in NN^*$ unendlich viele $m in NN^*$ mit $m > n$ und $A_m != emptyset$. Für diese $A_m$ gilt $mu(A_m) >= abs(A_m) >= 1$. Dann gilt
$
mu(union.big_(k in NN^*) A_k) = oo = sum_(k in NN^*) mu(A_k)
$

Da $cal(A)$ eine $sigma$-Algebra ist, ist $mu$ ein Maß.
