#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [3],
  problem-number: [3],
  doc
)
$
X subset A subset Y wide lambda^n (Y) - lambda^n (X) < epsilon
$

= Teilaufgabe a)

$frak(J)(RR^n)$ ist ein Mengenring:

#bold[nichtleer] Die leere Menge ist Jordan-messbar, da $X = emptyset, Y = emptyset$ mit $lambda^n (Y) - lambda^n (X) = 0 < epsilon$.

#bold[stabil bezüglich relativem Komplement]

#text(fill: red)[geht nicht weil umschließung mittels quadersummen muss]

Betrachte zwei Jordan-messbare Mengen $A, B$ dann gilt 
$
X without A subset B without A subset Y without A
$
Und somit 
$
&lambda^n (Y without A) - lambda^n (X without A) < epsilon \
&<==> lambda^n (Y without A) + lambda^n (A) - lambda^n (A) - lambda^n (X without A) < epsilon \
&<==> lambda^n (Y) - lambda^n (X) < epsilon
$
Also gilt $B without A$ 

#bold[stabil bezüglich endlicher Vereinigung]

Betrachte zwei Jordan-messbare Mengen $A, B$, dann gilt
$
X_A subset A subset Y_A quad "mit" quad lambda^n (Y_A) - lambda^n (X_A) < epsilon/2
$
und
$
X_B subset B subset Y_B quad "mit" quad lambda^n (Y_B) - lambda^n (X_B) < epsilon/2
$
Es folgt $X_A union X_B subset A union B subset Y_A union Y_B$ und es gilt 
$
lambda^n (Y_A) - lambda^n (X_A) + lambda^n (Y_B) - lambda^n (X_B) < epsilon/2 + epsilon/2
$
Da $lambda^n$ ein Maß ist, gilt
$
lambda^n (Y_A union Y_B) - lambda^n (X_A union X_B) < epsilon
$
Also ist $A union B$ Jordan-messbar und es gilt $A union B in frak(J)(RR^N)$

$J$ ist ein Inhalt:

#bold[leere Menge:] $J(emptyset) = 0$

#bold[endliche Additiviät:] Seien $A, B in frak(J)(RR^N)$. Dann gilt 
$
J(A) + J(B) &= sup{lambda^n (X_A) | X_A subset A, X_A in frak(Q)(RR^n)} + sup{lambda^n (X_B) | X_B subset B, X_B in frak(Q)(RR^n)} \ 
&>= sup{lambda^n (X_A) + lambda^n (X_B) | X_A subset A, X_B subset, X_A, X_B in frak(Q)(RR^n)} \ 
&= sup{lambda^n (X_A union X_B) | X_A union X_B subset A union B, frak(Q)(RR^n)} \
&= J(A union B)
$
und 
$

J(A) + J(B) &= inf{lambda^n (X_A) | X_A supset A, X_A in frak(Q)(RR^n)} + inf{lambda^n (X_B) | X_B supset B, X_B in frak(Q)(RR^n)} \ 
&<= inf{lambda^n (X_A) + lambda^n (X_B) | X_A supset A, X_B supset, X_A, X_B in frak(Q)(RR^n)} \ 
&= inf{lambda^n (X_A union X_B) | X_A union X_B supset A union B, frak(Q)(RR^n)} \
&= J(A union B)
$

Es folgt $J(A union B) = J(A) + J(B)$.

Damit ist $J$ ein Inhalt auf $frak(Q)(RR^n)$.

= Teilaufgabe b)

Wir betrachten $X subset T subset Y$. Sei $epsilon > 0$.

Angenommen $lambda^n (T without X) > epsilon$. Dann gilt 
$
epsilon > lambda^n (Y) - lambda^n (X) >= lambda^n (T) - lambda^n (X) = lambda^n (T without X) > epsilon
$
$==> epsilon > epsilon space arrow.zigzag$. Also gilt $lambda^n (T without X) <= epsilon$. Da dies für alle $epsilon > 0$ gelten muss, folgt $lambda^n (T without X) = 0$.

Da $frak(Q)(RR^n) subset macron(cal(B))^lambda (RR^n)$ gilt $X in macron(cal(B))^lambda (RR^n)$ mit $lambda^n (T without X) = 0$ folgt aus der Definition von $macron(cal(B))^lambda (RR^n)$, dass $T = X union (T without X) in macron(cal(B))^lambda (RR^n)$. Somit ist $T$ Lebesgue-messbar. 

Es gilt
$
J(A) = sup{lambda^n (X) | X subset A, X in frak(Q)(RR^n)} <= lambda^n (A) <= inf{lambda^n (X) | X supset A, X in frak(Q)(RR^n)}
$
Es folgt $J = lambda^n$.

= Teilaufgabe c) 
$
A subset RR^n "Jordan-messbar" <==> diff A "Lebesgue-Nullmenge"
$

"$<==$": Sei $diff A$ eine Lebesgue-Nullmenge. Dann sei $X = A^compose, Y = macron(A)$. Es gilt 
$
lambda^n (macron(A)) - lambda^n (A^compose) = lambda^n (A union diff A) - lambda^n (A without diff A) = 2 lambda^n (diff A) = 0 < epsilon
$
Damit ist $A$ Lebesgue-messbar.

"$==>$": #text(fill: red)[Zusatzannahme: für $X subset A subset Y$ gilt $X subset A^compose subset A subset macron(A) subset Y$]

Angenommen $diff A$ sein kein Nullmenge, dann gilt $lambda^n (diff A) = epsilon$. Weitherhin gilt 
$
lambda^n (macron(A)) - lambda^n (A^compose) < lambda^n (Y) - lambda^n (X) < epsilon
$
und damit 
$
lambda^n (A union diff A) - lambda^n (A without diff A) = lambda^n (A) + lambda^n (diff A) - lambda^n (A) + lambda^n (diff A) \
= 2 lambda^n (diff A) = 2 epsilon < epsilon arrow.zigzag
$
Dies ist ein Widerspruch dazu, dass $diff A$ keine Lebesgue-Nullmenge ist. Also ist $diff A$ eine Lebesgue-Nullmenge.

Damit sind beide Richtungen gezeigt.
