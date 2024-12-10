#import "@preview/physica:0.9.3": *
#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [8],
  problem-number: [3],
  doc
)

= Teilaufgabe a)

$f$ ist per Vorraussetzung eine postitive messbare Funktion. Dann kann sie durch eine Folge $(phi_k)_(k in NN)$ mit $phi_k = sum_(i =1 )^(m_k) c_(i k) chi_A_(i k)$ von unten approximiert werden, wobei die $A_(i k)$ wegen der Messbarkeit von $phi_k$ Borelmengen sind. Wir betrachten nun die Folge $(V_k)_(k in NN)$ mit 
$
V_k := {(x, y) in B times RR | 0 <= y <= phi_k (x)}
$
Da $phi_k$ für $k -> oo$ die Funktion $f$ von unten approximiert, gilt $V_k arrow.t V$. Da die $phi_k$ einfache Funktionen sind, können die $V_k$ außerdem durch
$
V_k = union.big_(i = 1)^(m_k) A_(i k) times [0, c_(i k)]
$
dargestellt werden. Nach 42.18 ist das Kreuzprodukt zweier Borelmengen wieder eine Borelmenge, und die Borelalgebra ist abgeschlossen bezüglich endlicher Vereinigung, also sind die $V_k$ Borelmengen. 

Wegen $V_k arrow.t V$ gilt auch 
$
V = union.big_(k in NN) V_k
$
und da die Borelalgebra abgeschlossen bezüglich abzählbarer Vereinigungen ist, ist $V$ eine Borelmenge.

= Teilaufgabe b)

"$<==$": Per Vorraussetzung gilt, insbesondere da $f$ positiv ist
$
integral_B dd(lambda^n) (x) f(x) = integral_B d lambda^n (x) abs(f(x)) < oo
$
Dann ist $f$ per Definition über $B$ integrierbar.

"$==>$": Per Vorraussetzung ist $f$ über $B$ integrierbar, d.h. es gilt 
$
integral_B dd(lambda^n) (x) abs(f(x)) = integral_B d lambda^n (x) f(x) < oo
$
und nach dem verallgemeinerten Satz von Cavalieri gilt 
$
integral_B dd(lambda^n) (x) f(x) = lambda^(n+1) (V)
$
Damit ist das Lebesguesche Maß von $V$ endlich.
