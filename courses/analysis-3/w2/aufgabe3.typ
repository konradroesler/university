#import "../../../utils/utils.typ": *
#import "../../../utils/template.typ": uni-assignment-template
#show: doc => uni-assignment-template(
  title: [Aufgabe],
  author: [Konrad Rösler],
  module-name: [Analysis III],
  sheet-number: [2],
  problem-number: [3],
  doc
)

= Teilaufgabe a)

$
liminf_(k -> oo) A_k = union.big_(k in NN^*) sect.big_(n >= k) A_n
$
Nach Definition gilt:
$
x in liminf_(k -> oo) <==> x in A_k "für alle bis auf endlich viele Indezes" k in NN^*
$
Es gibt genau dann endlich viele $A_n$ mit $x in.not A_n$, wenn es ein $k in NN^*$ gibt, so dass für alle $A_k$ mit $k >= n$ gilt, dass $x in A_k$. Für dieses $k$ gilt
$
x in sect.big_(n >= k)
$
und damit auch für alle weiteren Vereinigungen
$
x in union.big_(k in NN^*) sect.big_(n >= k) A_n
$
#line(length: 1cm, stroke: 0.5pt)
$
limsup_(k -> oo) A_k = sect.big_(k in NN^*) union.big_(n >= k) A_n
$
Nach Definition gilt:
$
x limsup_(k -> oo) A_k <==> x in A_k "für unendlich viele Indezes" k in NN^*
$
Es gibt genau dann unendlich viele $A_n$ mit $x in A_n$, wenn eine endliche, beliebige Anzahl von Mengen ausgeschlossen werden kann und trotzdem $x$ in einer weiteren Menge enthalten ist, also
$
x in union.big_(n >= k) A_n
$
Dies soll für alle $k in NN^*$ gelten, also
$
x in sect.big_(k in NN^*) union.big_(n >= k) A_n
$

= Teilaufgabe b)

#bold[i)]

Per Induktion: 

#bold[Induktionsanfang:] $n=1$: $A_1 =: B_1$, $B_1$ ist trivialerweise monoton wachsend

#bold[Schritt:] $n -> n+1$: Sei $A_k$ und $B_k$ mit 
$
union.big_(n >= k >= 1) A_k = union.big_(n >= k >= 1) B_k
$
und $B_k$ ist monoton wachsend.

Definiere
$
B_(n+1) := A_(n+1) union union.big_(n >= k >= 1) B_k
$
Offensichtlich ist $B_k$ monoton wachsend und es gilt 
$
union.big_(n+1 >= k >= 1) A_k = union.big_(n+1 >= k >= 1) B_k
$

#bold[ii)]

Per Induktion:

#bold[Induktionsanfang:] $n = 1$: $A_1 =: C_1$, $C_1$ ist trivialerweise disjunkt zu allen $C_j$ mit $j != 1$

#bold[Schritt:] $n -> n+1$: Seien $A_k$ und $C_k$ mit 
$
union.big_(n >= k >= 1) A_k = union.big_(n >= k >= 1) C_k
$
und alle $C_k$ sind paarweise disjunkt.

Definiere 
$
C_(n+1) := A_(n+1) without union.big_(n >= k >= 1) C_k
$
Offensichtlich ist $C_(n+1)$ paarweise zu allen $C_i$ mit $i != n+1$ disjunkt und es gilt 
$
union.big_(n+1 >= k >= 1) A_k = union.big_(n+1 >= k >= 1) C_k
$
