#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [4],
  problem-number: [1],
  doc
)

$
eta(A) := lambda^n (macron(A))
$

#bold[1) leere Menge]

$
eta(emptyset) = lambda^n (emptyset) = 0
$

#bold[2) monoton]

Davor: $lambda^n$ ist monoton. Sei $A subset B$, dann gilt
$
lambda^n (A) <= lambda^n (A) + lambda^n (B without A) = lambda^n (A union (B without A)) = lambda^n (B) 
$
Also ist $lambda^n$ monoton. Dann folgt $macron(A) subset macron(B)$ und somit
$
eta(A) = lambda^n (macron(A)) <= lambda^n (macron(B)) = eta(B)
$

#bold[3) $sigma$-subadditiv]

Seien $A, B subset Omega$. Dann gilt 
$
eta(A union B) = lambda^n (overline(A union B)) = lambda^n (A union B) = lambda^n (A) + lambda^n (B) \ = lambda^n (macron(A)) + lambda^n (macron(B)) = eta(A) + eta(B)
$

Sei $(A_k)$ eine Folge mit $A_k subset RR^n$ ist borelsch. Dann gilt 
$
eta(union.big_(k in NN^*) A_k) = lambda^n (overline(union.big_(k in NN^*) A_k)) = lambda^n (union.big_(k in NN^*) A_k) = sum_(k in NN^*) A_k = sum_(k in NN^*) macron(A_k) = sum_(k in NN^*) eta(A_k)
$

Damit ist $eta$ ein äußeres Maß.
